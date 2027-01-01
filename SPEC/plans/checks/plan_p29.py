"""問題集 第29巻・読み物 第29巻の目次案（/tmp/plans/p29.md、r29.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。
式は SymPy で、値は「できごとの座標を直接変換する」「光を追いかけて着く時刻を解く」など、解説とは別の道で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

pi = math.pi
c = 3.0e8
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def eq(a, b, tol=1e-9):
    return abs(a - b) <= tol


def zero(x):
    return sp.simplify(x) == 0


def g(b):
    return 1 / math.sqrt(1 - b * b)


def L(b, ct, x):
    """S → S′（S′ は +x へ β）。(ct, x) を返す。"""
    return g(b) * (ct - b * x), g(b) * (x - b * ct)


def add(up, V):
    """S′ での速度 up=(ux,uy) を S の速度に（c = 1）。"""
    d = 1 + V * up[0]
    return ((up[0] + V) / d, up[1] / (g(V) * d))


def k(b):
    return math.sqrt((1 + b) / (1 - b))


deg = math.degrees

# ───────── 基本1：2つの往復の時間から、風を知る
Lk, tp, tv = 19.6, 0.125, 0.120
r = tv / tp
w_c = math.sqrt(1 - r * r)
cs = 2 * Lk / (tp * (1 - w_c**2))
check("基本1 比 0.96 から w = 0.28 c_s", eq(r, 0.96) and eq(w_c, 0.28))
check("基本1 音の速さ 340 m/s、風 95 m/s", rel(cs, 340, 0.002) and rel(w_c * cs, 95, 0.005))
check("基本1 往復の時間を足し算で作り直すと 0.125 s と 0.120 s", eq(Lk / (cs - w_c * cs) + Lk / (cs + w_c * cs), 0.125) and eq(2 * Lk / math.sqrt(cs**2 - (w_c * cs) ** 2), 0.120))
check("基本1 縞のずれは v² に比例：20分の1 → 30/√20 = 6.7 km/s", rel(30 / math.sqrt(20), 6.7, 0.005))
check("基本1 半年で速度は 60 km/s 変わる：両方の時期に 6.7 km/s 以下ではありえない（6.7×2 < 60。どの u でも max(|u|,|u−60|) ≥ 30）", 2 * 6.7 < 60 and min(max(abs(u), abs(u - 60)) for u in np.linspace(-100, 160, 26001)) >= 30 - 1e-6)
check("基本1 よくある誤り：平行の往復を 2L/c_s とすると 0.115 s（風があると必ず長くなる）", rel(2 * Lk / cs, 0.115, 0.003) and 2 * Lk / cs < 0.120)

# ───────── 基本2：光の速さに、星の速さが足されるとしたら
D, v, day = 9.0e17, 3.0e4, 86400.0
P = 10 * day
check("基本2 差 2Dv/c² = 6.0×10⁵ s = 6.9日（1/(c∓v) の正確な差とも一致）", rel(2 * D * v / c**2, 6.0e5, 1e-6) and rel(2 * D * v / c**2 / day, 6.9, 0.01) and rel(D / (c - v) - D / (c + v), 2 * D * v / c**2, 1e-6))
check("基本2 届く時刻のずれの振れ幅 Dv/c² = 3.5日", rel(D * v / c**2 / day, 3.5, 0.01))
check("基本2 半周期 5日 − 6.9日 = −1.9日（あとから出た光が先に着く）", rel((P / 2 - 2 * D * v / c**2) / day, -1.9, 0.03))
a = D * v * (2 * pi / P) / c**2
check("基本2 追いこしが起きる条件 Dvω/c² = 2.2 > 1", rel(a, 2.2, 0.02) and a > 1)
ph = np.linspace(-6 * pi, 6 * pi, 200001)
arr = ph - a * np.cos(ph)
n_img = [int(np.sum(np.diff(np.sign(arr - s)) != 0)) for s in np.linspace(-pi, pi, 61) + 1e-4]
check("基本2 同じ時刻に見える像の数は1つか3つで、3つの時間帯がある", set(n_img) <= {1, 3} and 3 in n_img)
check("基本2 κ·6.9日 < 0.10日 → κ < 0.014", rel(0.10 / (2 * D * v / c**2 / day), 0.0144, 0.01))
check("基本2 D は約95光年", rel(D / (c * 3.156e7), 95, 0.01))

# ───────── 基本3：時計を運ぶか、光でそろえるか
D = 3.0e6


def lag(u):
    b = u / c
    x = b * b
    return D / u * (x / (1 + math.sqrt(1 - x)))


check("基本3 遅れ ≈ Du/(2c²)：300 m/s で 5.0×10⁻⁹ s、30 m/s で 5.0×10⁻¹⁰ s", rel(lag(300), 5.0e-9, 1e-6) and rel(lag(30), 5.0e-10, 1e-6))
check("基本3 かかる時間は 1.0×10⁴ s と 1.0×10⁵ s", eq(D / 300, 1.0e4) and eq(D / 30, 1.0e5))
check("基本3 0.60c では 16.7 ms かかり、時計は 13.3 ms、遅れ 3.3 ms（近似式は 3.0 ms で合わない）", rel(D / (0.6 * c), 16.7e-3) and rel(D / (0.6 * c) * 0.8, 13.3e-3) and rel(lag(0.6 * c), 3.3e-3, 0.02) and rel(D * 0.6 / (2 * c), 3.0e-3))

# ───────── 基本4：同時の2点は、いちばん近い
for s in (1, -1):
    ctp, xp = L(0.6 * s, 0, 4.0)
    check(f"基本4 β = {0.6*s:+.1f}：Δx′ = 5.0 m、c|Δt′| = 3.0 m、Δs² = 16 m²", eq(xp, 5.0) and eq(abs(ctp), 3.0) and eq(xp**2 - ctp**2, 16))
check("基本4 β = +0.60 では、前（x の大きいほう）のできごとが先（cΔt′ = −3.0 m）", eq(L(0.6, 0, 4.0)[0], -3.0))
check("基本4 どの β でも Δx′ ≥ 4.0 m（等号は β = 0）", all(L(b, 0, 4.0)[1] >= 4.0 for b in np.linspace(-0.99, 0.99, 199)))
check("基本4 S に止まった 4.0 m の棒を S′ で測ると 3.2 m（5.0 m とは別のできごとの組）", eq(4.0 / g(0.6), 3.2))

# ───────── 基本5：5年で12光年
b = 12 / 13
check("基本5 T = 13年、β = 12/13、γ = 13/5", eq(math.hypot(12, 5), 13) and eq(g(b), 2.6) and eq(13 / g(b), 5))
check("基本5 船から見た距離 60/13 = 4.6光年を 12c/13 で割ると5年", eq(12 / g(b), 60 / 13) and rel(60 / 13, 4.6, 0.005) and eq(60 / 13 / b, 5))
check("基本5 12/5 = 2.4 = γβ（単位は c）", eq(g(b) * b, 2.4))
gb = 1.0e5 / 20
G = math.sqrt(1 + gb**2)
check("基本5 10万光年を20年：γ ≈ 5.0×10³、1 − β ≈ 1/(2γ²) = 2.0×10⁻⁸、地球では約10万年", rel(G, 5.0e3, 1e-4) and rel(1 / (2 * G**2), 2.0e-8, 1e-4) and rel(1 / (G * G * (1 + gb / G)), 2.0e-8, 1e-4) and rel(1e5 / (gb / G), 1e5, 1e-6))

# ───────── 基本6：いっせいに落ちる棒は、走る人には傾いている
V, up, L0 = 0.60, 0.40, 3.0


def y_in_S(t, xp):  # S′ の棒の点 x′ の、S の時刻 t での (x, y)。t = γ(t′ + V x′) を t′ について解く
    tp_ = t / g(V) - V * xp
    x = g(V) * (xp + V * tp_)
    return x, -up * tp_


(xa, ya), (xb, yb) = y_in_S(5.0, 0.0), y_in_S(5.0, L0)
check("基本6 傾き γu′V/c² = 0.30、横 2.4 m、高さの差 0.72 m（前の端が高い）", eq((yb - ya) / (xb - xa), 0.30) and eq(xb - xa, 2.4) and eq(yb - ya, 0.72) and eq(g(V) * up * V, 0.30))
check("基本6 S では後ろの端が 2.25 m/c = 7.5×10⁻⁹ s 先に着き、落ちる速さは 0.32c、差は 0.72 m", eq(g(V) * V * L0, 2.25) and eq(2.25 / c, 7.5e-9, 1e-15) and eq(add((0, -up), V)[1], -0.32) and eq(0.32 * 2.25, 0.72))
check("基本6 V = u′ = 30 m/s では傾き 1.0×10⁻¹⁴", rel((30 / c) ** 2, 1.0e-14, 1e-9))

# ───────── 基本7：どちらも相手の物差しが短いと言う
b = 0.6
check("基本7 S で ct = 0 のとき、S′ の棒の右端は x = 0.80 m（S′ で x′ = 1）", eq(L(b, 0, 0.8)[1], 1.0))
check("基本7 S′ で ct′ = 0 のとき、S の棒の右端は x′ = 0.80 m（S のできごと (0.60, 1.0)）", eq(L(b, 0.6, 1.0)[0], 0) and eq(L(b, 0.6, 1.0)[1], 0.8))
ctm = (1 - 0.8) / 0.6
check("基本7 右端どうしが重なるのは S で ct = +1/3 m、S′ で ct′ = −1/3 m", eq(ctm, 1 / 3) and eq(L(b, ctm, 1.0)[0], -1 / 3) and eq(L(b, ctm, 1.0)[1], 1.0))

# ───────── 基本8：レーダーの2つの時刻
t1, t2 = 1.0, 4.0
t, x = (t1 + t2) / 2, (t2 - t1) / 2
check("基本8 t = 2.5 s、x = 1.5 光秒、β = 0.60、物体の時計は √(t₁t₂) = 2.0 s", eq(t, 2.5) and eq(x, 1.5) and eq(x / t, 0.6) and eq(math.sqrt(t * t - x * x), 2.0) and eq(t / g(0.6), math.sqrt(t1 * t2)))
T1, T2 = sp.symbols("t1 t2", positive=True)
check("基本8 距離は 4.5×10⁸ m", eq(x * c, 4.5e8, 1e-3))
check("基本8 (ct)² − x² = c²t₁t₂（式）", zero(((T1 + T2) / 2) ** 2 - ((T2 - T1) / 2) ** 2 - T1 * T2))
check("基本8 2.0 s に出すと 8.0 s にもどる（比は 4 のまま。S 5.0 s、物体 4.0 s）", eq(2 / (1 - 0.6), 5.0) and eq(5.0 + 3.0, 8.0) and eq(math.sqrt(2 * 8), 4.0) and eq((1 + .6) / (1 - .6), 4))

# ───────── 基本9：真横の手前で、色がもとにもどる


def dop(b, th):
    return 1 / (g(b) * (1 - b * math.cos(th)))


check("基本9 β = 0.80：θ = 0, 60, 90, 180° で 3, 1, 0.60, 1/3 倍", all(eq(dop(0.8, math.radians(d)), f) for d, f in ((0, 3), (60, 1), (90, 0.6), (180, 1 / 3))))
check("基本9 色が変わらない向き cosθ = (1 − 1/γ)/β", all(eq(dop(q, math.acos((1 - 1 / g(q)) / q)), 1) for q in (0.1, 0.5, 0.8, 0.95)))
q = 1.0e-4
check("基本9 遅いとき cosθ ≈ β/2：30 km/s で 90° から 5.0×10⁻⁵ rad（約10秒角）", rel(pi / 2 - math.acos((1 - math.sqrt(1 - q * q)) / q), 5.0e-5, 1e-3) and rel(5.0e-5 * 2.06e5, 10.3, 0.01))
check("基本9 音 f₀/(1 − (v/c_s)cosθ) なら、もとの高さになるのはちょうど 90°", eq(1 / (1 - 0.3 * math.cos(pi / 2)), 1))

# ───────── 標準1：運んだ時計の遅れが、前の時計の遅れになる
V_, w_, l_, c_ = sp.symbols("V w l c", positive=True)
gV = 1 / sp.sqrt(1 - V_**2 / c_**2)
u_ = (V_ + w_) / (1 + V_ * w_ / c_**2)
dt = sp.simplify((l_ / gV) / (u_ - V_))
check("標準1 S での所要時間 (L₀/γ)/(u−V) = γ(L₀/w)(1 + Vw/c²)", zero(dt - gV * l_ / w_ * (1 + V_ * w_ / c_**2)))
num = {V_: 0.6, l_: 300 / c, c_: 1}


def dif(w):
    dtS = g(0.6) * (300 / c) / w * (1 + 0.6 * w)
    u = (0.6 + w) / (1 + 0.6 * w)
    return dtS / g(0.6) - dtS * math.sqrt(1 - u * u)


check("標準1 後ろの時計 Δt/γ = L₀/w + VL₀/c²", zero(dt / gV - l_ / w_ - V_ * l_ / c_**2))
check("標準1 運んだ時計は L₀/w·√(1 − w²/c²)（S で計算しても S′ と同じ）", zero(sp.simplify((dt**2 * (1 - u_**2 / c_**2)) - (l_ / w_) ** 2 * (1 - w_**2 / c_**2))))
check("標準1 w → 0 で差は VL₀/c² = 0.60 μs（w = 10⁻³c, 10⁻⁵c で近づく）", rel(dif(1e-3), 0.60e-6, 2e-3) and rel(dif(1e-5), 0.60e-6, 2e-5))
check("標準1 S′ での遅れ L₀w/(2c²) → 0：w = 10⁻³c で 5.0×10⁻¹⁰ s", rel((300 / c) / 1e-3 * (1 - math.sqrt(1 - 1e-6)), 5.0e-10, 1e-4))
check("標準1 ローレンツ変換の同時のずれと一致：S で同じ時刻に、前の時計は VL₀/c² だけ遅れて指す", eq(L(0.6, 0, 300 / g(0.6))[0], -180.0) and rel(180 / c, 0.60e-6, 1e-9))

# ───────── 標準2：同じ動きをする2台と、あいだの糸
b, D = 0.8, 300.0
check("標準2 S′ では前が γVD/c² = 1.33 μs 先に動き出す", rel(-L(b, 0, D)[0] / c, 1.33e-6, 0.003))
check("標準2 S′ での間隔は γD = 500 m、300 m の糸は S で 180 m", eq(g(b) * D, 500) and eq(D / g(b), 180))
dT = (D - 180) / 0.8
check("標準2 S では後ろが 150 m/c = 0.50 μs 先（(D/V)(1 − 1/γ)）", eq(dT, 150) and rel(dT / c, 0.50e-6, 1e-9))
check("標準2 そのとき S′ では前が 0.50 μs 先で、間隔は 300 m", eq(L(b, dT, D)[0], -150) and eq(L(b, dT, D)[1] - L(b, dT, 0.8 * dT)[1], 300))
bb, dd = sp.symbols("beta D", positive=True)
gg = 1 / sp.sqrt(1 - bb**2)
Tt = dd / bb * (1 - 1 / gg)
check("標準2 一般に S の差と S′ の差は、大きさが等しく符号が逆", all(abs(sp.N((gg * (Tt - bb * dd) + Tt).subs({bb: q, dd: 1}))) < 1e-12 for q in (0.1, 0.35, 0.8, 0.97)))

# ───────── 標準3：光の向きにそった座標
B = sp.symbols("beta", positive=True)
ct, X = sp.symbols("ct x", real=True)
gB = 1 / sp.sqrt(1 - B**2)
Lam = sp.Matrix([[gB, -gB * B], [-gB * B, gB]])
kk = sp.sqrt((1 + B) / (1 - B))
nz = lambda ex: all(abs(sp.N(ex.subs({B: q, ct: 1.3, X: -0.7}))) < 1e-12 for q in (0.1, 0.6, 0.93))
pr = Lam * sp.Matrix([ct, X])
check("標準3 p′ = kp、q′ = q/k", nz((pr[0] - pr[1]) - kk * (ct - X)) and nz((pr[0] + pr[1]) - (ct + X) / kk))
check("標準3 固有ベクトル (1,1) の固有値 1/k、(1,−1) の固有値 k、積は det = 1", nz((Lam * sp.Matrix([1, 1]))[0] - 1 / kk) and nz((Lam * sp.Matrix([1, -1]))[0] - kk) and zero(Lam.det() - 1))
check("標準3 β = 0.60 で k = 2：1 m × 1 m の長方形は 2.0 m × 0.50 m", eq(k(0.6), 2.0))
F = sp.Function("F")
p_, q_ = sp.symbols("p q")
f_ex = sp.exp(p_) * sp.sin(2 * q_) + p_**2 * q_**3
f_tx = f_ex.subs({p_: ct - X, q_: ct + X})
check("標準3 ∂²f/∂x² − ∂²f/∂(ct)² = −4 ∂²f/∂p∂q", zero(sp.diff(f_tx, X, 2) - sp.diff(f_tx, ct, 2) + 4 * sp.diff(f_ex, p_, q_).subs({p_: ct - X, q_: ct + X})))
check("標準3 右へ進む光は S′ で f/k（0.50倍）、左へ進む光は kf（2.0倍）：遠ざかる・近づく光源の式と同じ", eq(1 / k(0.6), dop(0.6, pi)) and eq(k(0.6), dop(0.6, 0)))
M = np.array([[g(.6), .6 * g(.6)], [.6 * g(.6), g(.6)]])
check("標準3 S′ の1目盛りのます目は、S の時空図でも面積1", eq(abs(np.linalg.det(M)), 1))

# ───────── 標準4：残った数から、粒の時計を読む
b, h, tau0 = 0.995, 1800.0, 2.2
tS = h / (b * c) * 1e6
check("標準4 地上の時間 6.03 μs、γ = 10.0", rel(tS, 6.03, 0.002) and rel(g(b), 10.0, 0.002))
check("標準4 時間の遅れがなければ 1000 → 65個", rel(1000 * math.exp(-tS / tau0), 65, 0.01))
tm = tau0 * math.log(1000 / 760)
check("標準4 760個 → 粒の時計で 0.60 μs（ln(1000/760) = 0.274）→ 10倍", rel(math.log(1000 / 760), 0.274, 0.002) and rel(tm, 0.60, 0.01) and rel(tS / tm, 10.0, 0.005))
check("標準4 粒から見た山の高さ 180 m、通りすぎる時間 0.60 μs", rel(h / g(b), 180, 0.002) and rel(h / g(b) / (b * c) * 1e6, 0.60, 0.01))
n1, n2 = (1000 * math.exp(-h / (q * c) * 1e6 / g(q) / tau0) for q in (0.994, 0.996))
check("標準4 β = 0.994, 0.996 で γ = 9.1, 11.2、残りは 741個と783個", rel(g(0.994), 9.1, 0.006) and rel(g(0.996), 11.2, 0.002) and rel(n1, 741, 0.002) and rel(n2, 783, 0.002))
check("標準4 Δγ/γ ≈ γ²βΔβ = 0.10（β が 0.1% ずれると γ は約10% ずれる）", rel(g(b) ** 2 * b * 0.001, 0.10, 0.01))

# ───────── 標準5：真横から撮った、走る箱の写真
b = 0.6
# 箱の角（S′ で a = 1）：手前の後ろ (0,0)、手前の前 (1,0)、奥の後ろ (0,1)。y が奥行き。カメラは y → −∞、写る時刻は t − … = 0（t = −y）


def photo(xp, y, b):
    tS_ = -y  # 奥の点の光は y/c だけ早く出る
    return xp / g(b) + b * tS_


check("標準5 手前の面の幅 0.80a、後ろの面の幅 0.60a、合わせて 1.40a", eq(photo(1, 0, b) - photo(0, 0, b), 0.8) and eq(photo(0, 0, b) - photo(0, 1, b), 0.6))
al = math.asin(b)
check("標準5 止まった箱を α = 36.9°（sinα = β）回した写真と同じ幅", eq(math.cos(al), 0.8) and eq(math.sin(al), 0.6) and rel(deg(al), 36.9, 0.001))
ux, uy = (0 - b) / (1 - 0), -1 / g(b)
check("標準5 S で真横へ出た光は、箱の系では後ろへ傾く：cosθ′ = −β、速さ c", eq(ux, -0.6) and eq(math.hypot(ux, uy), 1.0))
check("標準5 よくある誤り：縮みだけなら写真の幅は 0.80a（実際は 1.40a）", eq(1 / g(b), 0.8))

# ───────── 標準6：光の当たる場所は、光より速く走る
s = 0.6
check("標準6 当たる場所の速さ c/sinθ = 1.67c", rel(1 / s, 1.67, 0.002))
dct, dx = 10 * s, 10.0
check("標準6 10 m 離れた2点：cΔt = 6.0 m、Δs² = 64 m²（空間的）、同時になる系で 8.0 m", eq(dct, 6.0) and eq(dx**2 - dct**2, 64) and eq(L(0.6, dct, dx)[0], 0) and eq(L(0.6, dct, dx)[1], 8.0))
ux = (0.6 - 0.6) / (1 - 0.36)
uy = -0.8 / (g(0.6) * (1 - 0.36))
check("標準6 β = sinθ の系では光は真上から（u′ = (0, −c)）", eq(ux, 0) and eq(uy, -1))
check("標準6 振動数は f cosθ = 0.80f（数え方：γ(1 − β sinθ)f）", eq(g(0.6) * (1 - 0.36), 0.8))
S_ = sp.symbols("s", positive=True)
check("標準6 一般に γ(1 − sin²θ) = cosθ", zero((1 - S_**2) / sp.sqrt(1 - S_**2) - sp.sqrt(1 - S_**2)))

# ───────── 標準7：加速が時計を遅らせるのか
bet = lambda s: 2 * s / (1 + s * s)
I = quad(lambda t: math.sqrt(1 - bet(t / 2) ** 2), 0, 1)[0]
check("標準7 √(1−β²) = (1−s²)/(1+s²)、s = 1/2 で β = 0.80", zero(1 - (2 * S_ / (1 + S_**2)) ** 2 - ((1 - S_**2) / (1 + S_**2)) ** 2) and eq(bet(0.5), 0.8))
check("標準7 1年の速めるあいだに船は 4arctan(1/2) − 1 = 0.855年", rel(I, 4 * math.atan(0.5) - 1, 1e-9) and rel(I, 0.855, 0.001) and rel(math.atan(0.5), 0.4636, 1e-3))
Bt, Ct = 4 * I + 6 * 0.6, 4 * I + 16 * 0.6
check("標準7 4年分の加速・向き変え・減速で 3.42年", rel(4 * I, 3.42, 0.002))
check("標準7 B は 7.02年（地球10年）、C は 13.02年（地球20年）、差は 2.98年と 6.98年", rel(Bt, 7.02, 0.002) and rel(Ct, 13.02, 0.002) and rel(10 - Bt, 2.98, 0.003) and rel(20 - Ct, 6.98, 0.002))
check("標準7 差の差 4.0年 = 等速の10年 × 0.40", eq((20 - Ct) - (10 - Bt), 4.0))
check("標準7 1年あたりの遅れは、加速中 0.15年、等速中 0.40年", rel(1 - I, 0.145, 0.01) and eq(1 - 0.6, 0.4))

# ───────── 標準8：動く斜めの筒の中を進む光
b = 0.6
check("標準8 筒の傾き tanθ = γ·(4/3) = 5/3（59.0°）、止まった系では 53.1°", eq(g(b) * 4 / 3, 5 / 3) and rel(deg(math.atan(5 / 3)), 59.0, 0.001) and rel(deg(math.acos(0.6)), 53.1, 0.001))
u = add((0.6, 0.8), b)
check("標準8 光の向き (15/17, 8/17)、28.1°、速さ c", eq(u[0], 15 / 17) and eq(u[1], 8 / 17) and rel(deg(math.atan2(8, 15)), 28.1, 0.002))
L0 = 5.0
ctS = g(b) * (L0 + b * 0.6 * L0)
check("標準8 5.0 m の筒を抜ける時間は S で 8.5 m/c、光は (7.5 m, 4.0 m) 進む", eq(ctS, 8.5) and eq(u[0] * ctS, 7.5) and eq(u[1] * ctS, 4.0))
check("標準8 筒の出口も (2.4 + 5.1, 4.0) = (7.5, 4.0) にいる", eq(0.6 * L0 / g(b), 2.4) and eq(b * ctS, 5.1) and eq(2.4 + 5.1, 7.5))
rx, ry = u[0] - b, u[1]
check("標準8 筒から見た光のずれの向き（引き算）は 24/85 : 40/85 = 筒の傾き 5/3", eq(ry / rx, 5 / 3) and eq(rx, 24 / 85))
q, th0 = 1e-4, 1.0
uu = add((math.cos(th0), math.sin(th0)), q)
check("標準8 遅いとき、筒と光の向きの差は約 β sinθ₀（筒の傾きの変化は β² の大きさ）", rel(math.atan(g(q) * math.tan(th0)) - math.atan2(uu[1], uu[0]), q * math.sin(th0), 1e-3) and abs(math.atan(g(q) * math.tan(th0)) - th0) < q * q)

# ───────── 標準9：動くガラス板は、光をどれだけ遅らせるか
n_, d_ = sp.symbols("n d", positive=True)
ctS = gB * (n_ * d_ + B * d_)
xS = gB * (d_ + B * n_ * d_)
nz2 = lambda ex: all(abs(sp.N(ex.subs({B: q, n_: 1.5, d_: 0.7}))) < 1e-12 for q in (0.1, 0.6, 0.9))
check("標準9 遅れ c·T = (n−1)d√((1−β)/(1+β))", nz2(ctS - xS - (n_ - 1) * d_ / kk))
un = (1 / n_ + B) / (1 + B / n_)
check("標準9 別の道：縮んだ厚さ d/γ を、速さの差 u − V で割っても同じ通過時間", nz2((d_ / gB) / (un - B) - ctS))
check("標準9 縞の数 (n−1)d/λ = 1.0×10⁴、300 m/s で遠ざけると 0.010本減る", rel(0.5 * 1.2e-2 / 6.0e-7, 1.0e4, 1e-9) and rel(1.0e4 * (1 - 1 / k(1e-6)), 0.010, 1e-3))
check("標準9 太陽の系で：地球と一緒に +x へ動く光源の振動数は k 倍、板の遅れは 1/k 倍で、積は変わらない", eq(dop(0.3, 0) * (1 / k(0.3)), 1.0))
check("標準9 地球の速さ 30 km/s でガラスだけが動くなら1.0本。光源も一緒に動けば f が k 倍、遅れが 1/k 倍で0本", rel(1.0e4 * (1 - 1 / k(1e-4)), 1.0, 1e-3) and eq(k(1e-4) / k(1e-4), 1))

# ───────── 標準10：回る円板の上の送り手と受け手
b, R = 0.5, 1.0


def rim(t, a0):
    return np.array([R * math.cos(b * t + a0), R * math.sin(b * t + a0)])


def arrive(t0, src, a1):
    return brentq(lambda t: np.linalg.norm(rim(t, a1) - src) - (t - t0), t0, t0 + 5 * R)


e_ = 1e-4
to = 0.3
dT_c = (arrive(to + e_, np.zeros(2), 0.7) - arrive(to, np.zeros(2), 0.7)) / e_
check("標準10 中心 → 縁：受け手の時計で γ f₀", rel(g(b) / dT_c, g(b), 1e-5))
for a1 in (0.9, 2.3, 4.0):
    dT_r = (arrive(to + e_, rim(to + e_, 0.0), a1) - arrive(to, rim(to, 0.0), a1)) / e_
    check(f"標準10 縁 → 縁（角の差 {a1} rad）：S の間隔は出すときも受けるときも同じで、f = f₀", eq(dT_r, 1.0, 1e-6))
check("標準10 縁の速さ 300 m/s で γ − 1 = 5.0×10⁻¹³、半径 0.10 m なら1秒に約480回転", rel(0.5 * (300 / c) ** 2, 5.0e-13, 1e-6) and rel(300 / 0.10 / (2 * pi), 480, 0.01))

# ───────── 発展1：1周すると、時計が合わない
R, V = 1.0, 0.3
N = 20000
dx_ = 2 * pi * R / N
tt = 0.0
for _ in range(N):  # となりの時計と光でそろえる：S′ で同時 ⇔ S で Δt = VΔx（Δx = dx + VΔt）
    tt += V * dx_ / (1 - V * V)
check("発展1 1周の時計の合わなさ δ = γ·2πRV/c²（S の時間では γ² 2πRV/c²）", rel(tt / g(V), g(V) * 2 * pi * R * V, 1e-9))
dTl = 2 * pi * R / (1 - V) - 2 * pi * R / (1 + V)
check("発展1 逆向きの2つの光の差は、出発点の時計で γ·4πRV/c² = 2δ（近似なしで）", eq(dTl / g(V), 2 * g(V) * 2 * pi * R * V))
check("発展1 輪の上の人の説明：周の長さ γ2πR を c で割り、±δ を足すと、2つの光の時間になる", eq(2 * pi * R / (1 - V) / g(V), g(V) * 2 * pi * R * (1 + V)) and eq(2 * pi * R / (1 + V) / g(V), g(V) * 2 * pi * R * (1 - V)))
Re, day = 6.4e6, 86400.0
Ve = 2 * pi * Re / day
check("発展1 赤道の速さ 465 m/s", rel(Ve, 465, 0.002))
w = 250.0
T = 2 * pi * Re / w


def rate(v_):  # √(1−v²/c²) − 1
    x = (v_ / c) ** 2
    return -x / (1 + math.sqrt(1 - x))


E, W = T * (rate(465 + w) - rate(465)), T * (rate(465 - w) - rate(465))
check("発展1 東回り −2.64×10⁻⁷ s、西回り +1.52×10⁻⁷ s（地上の時計と比べて）", rel(E, -2.64e-7, 0.003) and rel(W, 1.52e-7, 0.003))
check("発展1 1周の時間 1.6×10⁵ s（約45時間）", rel(T, 1.6e5, 0.01) and rel(T / 3600, 45, 0.01))
check("発展1 式 −πR(2V+w)/c²、+πR(2V−w)/c²", rel(E, -pi * Re * (930 + w) / c**2, 1e-4) and rel(W, pi * Re * (930 - w) / c**2, 1e-4))
check("発展1 差 4πRV/c² = 4.16×10⁻⁷ s は w によらない（w = 100, 250, 400 m/s）", all(rel(2 * pi * Re / q * (rate(465 - q) - rate(465 + q)), 4.16e-7, 0.002) for q in (100, 250, 400)))
check("発展1 δ = 2πRV/c² = 2.1×10⁻⁷ s（光の速さで 62 m）", rel(2 * pi * Re * 465 / c**2, 2.1e-7, 0.015) and rel(2 * pi * Re * 465 / c, 62, 0.01))
check("発展1 よくある誤り：地上に対する速さだけで計算すると、東も西も −πRw/c² = −5.6×10⁻⁸ s", rel(pi * Re * w / c**2, 5.6e-8, 0.01))

# ───────── 発展2：直角な2つの速さ
b1, b2 = 0.6, 0.8


def Bx(b):
    return np.array([[g(b), -g(b) * b, 0], [-g(b) * b, g(b), 0], [0, 0, 1.0]])


def By(b):
    return np.array([[g(b), 0, -g(b) * b], [0, 1.0, 0], [-g(b) * b, 0, g(b)]])


A1, A2 = By(b2) @ Bx(b1), Bx(b1) @ By(b2)


def vel(A):  # 新しい系の原点の、S での速度
    v = np.linalg.inv(A) @ np.array([1, 0, 0])
    return v[1] / v[0], v[2] / v[0]


u1, u2 = vel(A1), vel(A2)
check("発展2 x が先：(0.60, 0.64)c、y が先：(0.36, 0.80)c", np.allclose(u1, (0.60, 0.64)) and np.allclose(u2, (0.36, 0.80)))
check("発展2 速さはどちらも √0.7696 c = 0.877c、γ = γ₁γ₂ = 25/12", eq(math.hypot(*u1), math.hypot(*u2)) and rel(math.hypot(*u1), 0.877, 0.001) and eq(A1[0, 0], 25 / 12) and eq(A2[0, 0], 25 / 12))
eta = np.diag([-1.0, 1, 1])
check("発展2 どちらの積も ΛᵀηΛ = η を満たし、たがいに転置で、対称ではない", np.allclose(A1.T @ eta @ A1, eta) and np.allclose(A1.T, A2) and not np.allclose(A1, A1.T))
back = A1 @ np.array([1, 0, 0])
bk = (back[1] / back[0], back[2] / back[0])
check("発展2 S″ から見た S の速度は (−0.36, −0.80)c（軸が平行なら −(0.60, 0.64)c のはず）", np.allclose(bk, (-0.36, -0.80)))
cosw = (u1[0] * 0.36 + u1[1] * 0.80) / (u1[0] ** 2 + u1[1] ** 2)
check("発展2 回った角 cosε = 35/37、sinε = 12/37、18.9°", eq(cosw, 35 / 37) and rel(deg(math.acos(cosw)), 18.9, 0.002) and eq(35**2 + 12**2, 37**2))


def boost(u):
    b_ = math.hypot(*u)
    G_ = g(b_)
    nn = np.array(u) / b_
    M_ = np.eye(3)
    M_[0, 0] = G_
    M_[0, 1:] = M_[1:, 0] = -G_ * b_ * nn
    M_[1:, 1:] += (G_ - 1) * np.outer(nn, nn)
    return M_


Rm = A1 @ np.linalg.inv(boost(u1))
check("発展2 S″ への変換 ＝（回転）×（軸を平行に保つ変換）。S″ の軸は時計回りに 18.9° 回っている", eq(Rm[0, 0], 1) and np.allclose(Rm[1:, 1:] @ Rm[1:, 1:].T, np.eye(2)) and eq(Rm[1, 1], 35 / 37) and eq(Rm[1, 2], -12 / 37))
check("発展2 軸を平行に保つ変換の行列は対称", np.allclose(boost(u1), boost(u1).T))
y1, y2 = sp.symbols("g1 g2", positive=True)
bb1, bb2 = sp.sqrt(1 - 1 / y1**2), sp.sqrt(1 - 1 / y2**2)
ce = (bb1**2 / y2 + bb2**2 / y1) / (1 - 1 / (y1 * y2) ** 2)
check("発展2 一般に cosε = (γ₁+γ₂)/(1+γ₁γ₂)", zero(ce - (y1 + y2) / (1 + y1 * y2)))
q1, q2 = 1e-2, 2e-2
check("発展2 遅いとき ε ≈ β₁β₂/2", rel(math.acos((g(q1) + g(q2)) / (1 + g(q1) * g(q2))), q1 * q2 / 2, 1e-3))

# ───────── 発展3：光より速い便りがあったら
w, V, T = 3.0, 0.8, 121.0
tB = w * T / (w - V)
xB = V * tB
check("発展3 B が受けるのは S で 165 s、132 光秒。B の時計は 99 s", eq(tB, 165) and eq(xB, 132) and eq(tB / g(V), 99) and eq(w * T / (g(V) * (w - V)), 99))
ur = (-w + V) / (1 - w * V)
tA = tB + (0 - xB) / ur
check("発展3 返事の S での速度は +1.57c、A に届くのは 81 s（121 s に出す前）", rel(ur, 1.571, 0.001) and eq(tA, 81) and eq(T * (w / (g(V) * (w - V))) ** 2, 81))
ctp, xp = L(V, tB, xB)
ctq, xq = L(V, tA, 0)
check("発展3 S′ では返事は後ろへ 3.0c で進み、送ったあとに届く（99 s → 135 s）", eq(xp, 0) and eq(ctp, 99) and eq(ctq, 135) and eq(xq / (ctq - ctp), -3.0))
check("発展3 境目 V = 2w/(1+w²/c²)：w = 3c で 0.60c", eq(2 * w / (1 + w * w), 0.6) and eq(w / (g(0.6) * (w - 0.6)), 1.0))
WW, VV = sp.symbols("w V", positive=True)
check("発展3 T_A < T の条件：w²(1−V²) − (w−V)² = V(2w − V(1+w²))", zero(WW**2 * (1 - VV**2) - (WW - VV) ** 2 - VV * (2 * WW - VV * (1 + WW**2))))
check("発展3 w = c では係数はドップラー効果の k（2回で k²）", eq(1 / (g(V) * (1 - V)), k(V)))
grid = [(w_, v_) for w_ in np.linspace(0.05, 1, 60) for v_ in np.linspace(0.01, 0.99, 99) if v_ < w_]
check("発展3 w ≤ c なら、どの V（< w）でも返事は送る前に届かない", all(w_ / (g(v_) * (w_ - v_)) >= 1 for w_, v_ in grid))

# ───────── 発展4：動く鏡


def mirror(b, ci):
    """鏡は光に向かって（法線の向きに）速さ b で近づく（b < 0 なら遠ざかる）。ci = cosθ_i。
    返り：(cosθ_r（入ってきた側へもどる向きを正）, f_r/f)"""
    cp = (ci + b) / (1 + b * ci)
    cr = (cp + b) / (1 + b * cp)
    return cr, g(b) ** 2 * (1 + b * ci) * (1 + b * cp)


cr, fr = mirror(1 / 3, 0.6)
check("発展4 近づく鏡 β = 1/3、cosθ = 3/5：cosθ_r = 15/17（28.1°）、f_r = 1.7f", eq(cr, 15 / 17) and rel(deg(math.acos(cr)), 28.1, 0.002) and eq(fr, 1.7))
cp = (0.6 + 1 / 3) / (1 + 0.2)
check("発展4 鏡の系では cosθ′ = 7/9、振動数は 9√2/10·f = 1.27f", eq(cp, 7 / 9) and rel(g(1 / 3) * 1.2, 1.27, 0.003) and eq(g(1 / 3) * 1.2, 0.9 * math.sqrt(2)))
check("発展4 別の道（S だけで）：面にそって f sinθ が等しい、面に当たる山と離れる山の数が等しい", eq(0.8, fr * math.sqrt(1 - cr * cr)) and eq(1 + 0.6 / 3, fr * (1 - cr / 3)))
check("発展4 tan(θ_r/2) = (1−β)/(1+β) tan(θ/2)：1/2 → 1/4", eq(math.tan(math.acos(0.6) / 2), 0.5) and eq(math.tan(math.acos(cr) / 2), 0.25))
ci_, be_ = sp.symbols("C b", positive=True)
cps = (ci_ + be_) / (1 + be_ * ci_)
crs = (cps + be_) / (1 + be_ * cps)
frs = (1 + be_ * ci_) * (1 + be_ * cps) / (1 - be_**2)
check("発展4 一般式 cosθ_r = ((1+β²)cosθ + 2β)/(1 + β² + 2β cosθ)、f_r/f = (1 + 2β cosθ + β²)/(1 − β²)", zero(crs - ((1 + be_**2) * ci_ + 2 * be_) / (1 + be_**2 + 2 * be_ * ci_)) and zero(frs - (1 + 2 * be_ * ci_ + be_**2) / (1 - be_**2)))
cr2, fr2 = mirror(-0.5, 0.6)
check("発展4 遠ざかる鏡 β = 1/2、cosθ = 3/5：はね返った光は前へ（cos = 5/13 の向き、67.4°）、f_r = 13f/15 = 0.87f", eq(cr2, -5 / 13) and eq(fr2, 13 / 15) and rel(deg(math.acos(5 / 13)), 67.4, 0.001) and rel(fr2, 0.87, 0.005))
check("発展4 前へ 5c/13 = 0.38c は鏡の 0.50c より遅いので、鏡から離れていく", 5 / 13 < 0.5)
check("発展4 当たる条件 cosθ > β = 1/2、前へ進む条件 cosθ < 2β/(1+β²) = 4/5（37° から 60° のあいだ）", eq(mirror(-0.5, 0.8)[0], 0) and mirror(-0.5, 0.79)[0] < 0 < mirror(-0.5, 0.81)[0] and rel(deg(math.acos(0.8)), 36.9, 0.001) and rel(deg(math.acos(0.5)), 60, 1e-9))
check("発展4 正面（θ = 0）では (1+β)/(1−β) = 2.0倍（β = 1/3）で、反射の式に戻る", eq(mirror(1 / 3, 1.0)[1], 2.0) and eq(mirror(1 / 3, 1.0)[0], 1.0))

# ───────── 発展5：流れる物質の中の光
om, be = sp.symbols("omega beta", positive=True)
n = sp.Function("n")
# ω′ を ω の1次で：ω′ = ω(1 − nβ)
n0, n1 = sp.symbols("n0 n1")  # n(ω)、ω dn/dω
nprime = n0 - n0 * be * n1
u_lab = (1 + nprime * be) / (nprime + be)
check("発展5 位相速度 u = c/n + V(1 − 1/n² + (ω/n)dn/dω)（V の1次まで）", zero(sp.series(u_lab, be, 0, 2).removeO() - (1 / n0 + be * (1 - 1 / n0**2 + n1 / n0))))
# 数値で：n(ω) = 1.3 + 0.02 ω²、β = 1e-4、実験室の ω = 1 を与えて厳密に解く
nf = lambda o: 1.3 + 0.02 * o * o
bq = 1e-4
op = brentq(lambda o: g(bq) * (o + bq * nf(o) * o) - 1.0, 0.5, 1.5)
kq = g(bq) * (nf(op) * op + bq * op)
check("発展5 厳密な変換（ω = γ(ω′+Vk′)、k = γ(k′+Vω′/c²)）で解いた値とも合う", rel((1 / kq - 1 / nf(1.0)) / bq, 1 - 1 / 1.32**2 + 0.04 / 1.32, 1e-3))
kpr, vgp = sp.symbols("kp vg")
check("発展5 群速度は速度の合成の式に正確に従う：dω/dk = (v_g′+V)/(1+Vv_g′/c²)", zero((vgp + be) / (1 + be * vgp) - (gB.subs(B, be) * (vgp + be)) / (gB.subs(B, be) * (1 + be * vgp))))
h_ = 1e-5
wk = lambda o: (g(0.4) * (o + 0.4 * nf(o) * o), g(0.4) * (nf(o) * o + 0.4 * o))
vg_num = (wk(1 + h_)[0] - wk(1 - h_)[0]) / (wk(1 + h_)[1] - wk(1 - h_)[1])
vgp_ = 1 / (1.32 + 0.04)
check("発展5 V = 0.40c でも、数値の dω/dk が合成の式と一致", rel(vg_num, (vgp_ + 0.4) / (1 + 0.4 * vgp_), 1e-8))
check("発展5 山の速さも、流れの系の c/n(ω′) を合成した値", rel(wk(1.0)[0] / wk(1.0)[1], (1 / 1.32 + 0.4) / (1 + 0.4 / 1.32), 1e-12))
fa, fb = 1 - 1 / 1.333**2, 1 - 1 / 1.333**2 + 0.020 / 1.333
check("発展5 水：0.437 → 0.452（λ dn/dλ = −0.020）、3.4% 大きい", rel(fa, 0.437, 0.002) and rel(fb, 0.452, 0.002) and rel(fb / fa - 1, 0.034, 0.02))
check("発展5 分散の項を ω′ の分だけ落とすと、合成の式の 1 − 1/n² だけが残る", zero(sp.series((1 / n0 + be) / (1 + be / n0), be, 0, 2).removeO() - (1 / n0 + be * (1 - 1 / n0**2))))

# ───────── 総合1：追いかける船
t = brentq(lambda t: 0.6 * t - 0.8 * (t - 5), 5, 100)
check("総合1 追いつくのは 20年、12光年", eq(t, 20, 1e-6) and eq(0.6 * t, 12, 1e-6))
check("総合1 船1の時計 16年、船2の時計 9年、地球で5年待つ道は 14年 < 16年", eq(20 / g(0.6), 16) and eq(15 / g(0.8), 9) and 5 + 9 < 16)
rel_v = (0.8 - 0.6) / (1 - 0.48)
check("総合1 相対の速さ 5c/13、γ = 13/12", eq(rel_v, 5 / 13) and eq(g(rel_v), 13 / 12))
ctD, xD = L(0.6, 5, 0)
check("総合1 船1の系で、船2の出発は 6.25年、−3.75光年。追いつくまで 9.75年で合計16年、船2の時計で9年", eq(ctD, 6.25) and eq(xD, -3.75) and eq(3.75 / rel_v, 9.75) and eq(6.25 + 9.75, 16) and eq(9.75 / g(rel_v), 9))
check("総合1 間隔はどちらの系でも −81（光年²）", eq(12**2 - 15**2, -81) and eq(3.75**2 - 9.75**2, -81))
tl = 5 / 0.4
check("総合1 出発の光が船1に届くのは 地球の系で 12.5年（7.5年かけて差3光年を 0.4c で縮める）、船1の時計で10年", eq(tl, 12.5) and eq((tl - 5) * 0.4, 3.0) and eq(tl / g(0.6), 10) and eq(0.6 * 5, 3.0))
check("総合1 船1の系ではその光は 3.75光年を 3.75年で進む（速さ c）", eq(10 - 6.25, 3.75))
check("総合1 船1が見る船2の旅：6年のあいだに9年分、1.5倍 = √((1+β)/(1−β))、β = 5/13", eq((16 - 10), 6) and eq(9 / 6, 1.5) and eq(k(5 / 13), 1.5) and eq(k(0.8) / k(0.6), 1.5))
ctE, xE = 5 * g(0.6), 0.6 * 5 * g(0.6)
check("総合1 船1の時計が5年を指すできごとは、地球の系で 6.25年（船2の出発5年よりあと）、船1の系では5年（出発6.25年より前）", eq(ctE, 6.25) and eq(L(0.6, ctE, xE)[0], 5) and ctD > 5)
check("総合1 その2つが同時になる系は β = 1/3、間隔は空間的で √12.5 = 3.5光年", eq((ctE - 5) / xE, 1 / 3) and eq(xE**2 - (ctE - 5) ** 2, 12.5) and rel(math.sqrt(12.5), 3.5, 0.02) and eq(L(1 / 3, ctE - 5, xE)[0], 0))
check("総合1 どんなに速い船2でも、船1に追いつくのは地球の時計で 12.5年よりあと", all(brentq(lambda t: 0.6 * t - q * (t - 5), 5, 1e6) > 12.5 for q in (0.61, 0.8, 0.99, 0.999999)))
check("総合1 よくある誤り：引き算の 0.2c を使うと、船1の系で 3.75/0.2 = 18.75年になり、16年と合わない", eq(3.75 / (0.8 - 0.6), 18.75))

# ───────── 目安の合計
kihon = [20, 20, 15, 15, 15, 20, 20, 20, 15]
hyojun = [35, 35, 40, 30, 30, 30, 35, 30, 35, 30]
hatten = [80, 75, 65, 75, 75]
sogo = [120]
S = [sum(z) for z in (kihon, hyojun, hatten, sogo)]
cnt = len(kihon + hyojun + hatten + sogo)
check(f"目安の合計 {S} 計 {sum(S)} 分、{cnt} 問", S == [160, 330, 370, 120] and sum(S) == 980 and cnt == 25)
michi = [kihon[0], kihon[3], kihon[6], kihon[8], hyojun[0], hyojun[1], hatten[3], sogo[0]]
check(f"時間がないときの道すじ {sum(michi)} 分", sum(michi) == 335)

# ───────── 読み物 r29
check("読み物 第2章 列車 L = 8 m（地面で）、β = 0.60：後ろに 2.5 m/c、前に 10 m/c", eq(4 / 1.6, 2.5) and eq(4 / 0.4, 10) and eq(8 * 0.6 / (1 - 0.36), 7.5))
check("読み物 第2章 長さ 400 m・80 m/s の列車のずれ 3.6×10⁻¹³ s", rel(400 * 80 / c**2, 3.6e-13, 0.02))
check("読み物 第3章 光時計 3・4・5：β = 0.60、γ = 5/4", eq(math.hypot(3, 4), 5) and eq(3 / 5, 0.6) and eq(5 / 4, g(0.6)))
check("読み物 第3章 β = 0.10, 0.50, 0.60, 0.80, 0.99 で γ = 1.005, 1.15, 1.25, 1.67, 7.1", all(rel(g(q), G_, 0.005) for q, G_ in ((0.1, 1.005), (0.5, 1.15), (0.6, 1.25), (0.8, 1.67), (0.99, 7.1))))
check("読み物 第3章 ミュー粒子 0.998c：γ = 15.8、0.66 km → 10.4 km", rel(g(0.998), 15.8, 0.002) and rel(0.998 * c * 2.2e-6 / 1e3, 0.66, 0.005) and rel(0.998 * c * 2.2e-6 * g(0.998) / 1e3, 10.4, 0.003))
check("読み物 第4章 たがいさま：5 → 4 → 3.2（β = 0.60）", eq(5 / g(0.6), 4) and eq(4 / g(0.6), 3.2))
check("読み物 第4章 A の5と同時なのは B の4（S で ct = 5, x = 3）、B の4と同時なのは A の3.2", eq(L(0.6, 5, 3)[0], 4) and eq(L(0.6, 5, 3)[1], 0) and eq(L(0.6, 3.2, 0)[0], 4))
check("読み物 第5章 双子：片道 5年・4光年 → 3年、往復で10年と6年", eq(math.sqrt(5**2 - 4**2), 3))
check("読み物 第5章 回転では 3² + 4² = 5² + 0²、時空では 5² − 3² = 4² − 0²", 3**2 + 4**2 == 25 and 5**2 - 3**2 == 16)
check("読み物 第6章 半分と半分で 0.80c", eq(add((0.5, 0), 0.5)[0], 0.8))
check("読み物 第6章 β = 0.60 で近づくと2倍、遠ざかると1/2倍、真横で0.80倍", eq(k(0.6), 2) and eq(dop(0.6, pi), 0.5) and eq(dop(0.6, pi / 2), 0.8))
check("読み物 第6章 山の間隔：γT₀ = 1.25、近づく分 0.75 を引いて 0.50", eq(1.25 - 0.6 * 1.25, 0.5))
check("読み物 第1章 予想のずれ 0.37本", rel(2 * 11 * (3.0e4) ** 2 / (5.9e-7 * c**2), 0.37, 0.01))

check("読み物 第6章 光の半分の速さで近づく光源の振動数は √3 = 1.7倍、光の速さは c のまま", eq(k(0.5), math.sqrt(3)) and rel(math.sqrt(3), 1.7, 0.02) and eq(add((1.0, 0), 0.5)[0], 1.0))
pts, uu_ = [], 0.5
for i in range(4):
    pts.append(uu_)
    uu_ = add((0.5, 0), uu_)[0]
check("読み物 図6.1 0.50, 0.80, 0.93, 0.98（(3^(n+1)−1)/(3^(n+1)+1)）", all(rel(p, q_, 0.005) and eq(p, (3 ** (i + 1) - 1) / (3 ** (i + 1) + 1)) for i, (p, q_) in enumerate(zip(pts, (0.50, 0.80, 0.93, 0.98)))))
check("読み物 第3章 前の巻の縮んだ形の割合 √(1−V²/c²) は 1/γ（0.60c で 0.80）", eq(math.sqrt(1 - 0.36), 1 / g(0.6)))

print(f"---- NG {ng} 件")
sys.exit(1 if ng else 0)
