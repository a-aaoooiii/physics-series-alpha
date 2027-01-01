# 問題集 第2巻・読み物 第2巻の目次案（p02.md、r02.md）に書いた式と数値の検算
# 使い方：python3 -I /tmp/plans/checks/plan_p02.py   （全部で1分以内）
# 各行は OK か NG で始まる。NG が1つでもあれば終了コード1。
import cmath
import math
import sys

import mpmath as mp
import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ng = 0


def ck(name, cond, note=""):
    global ng
    good = bool(cond)
    if not good:
        ng += 1
    print(("OK " if good else "NG ") + name + ("　" + note if note else ""))


def near(a, b, tol):
    """相対のずれが tol 以下か（b が 0 なら絶対のずれ）"""
    return abs(a - b) <= tol * (abs(b) if b != 0 else 1)


def zero(e):
    return sp.simplify(e) == 0


x, y, s, t, u = sp.symbols("x y s t u", real=True)
pos = lambda n: sp.symbols(n, positive=True)

# ───────────── 基本 ─────────────
# 基本1 ロープのゆるみ
a_, d_ = 50.0, 0.01
h = math.sqrt(a_ * d_)
ck("基本1 h=√(aδ)≈0.71 m", near(h, 0.7071, 1e-3), f"{h:.4f}")
h_ex = math.sqrt((a_ + d_ / 2) ** 2 - a_ ** 2)
ck("基本1 三平方の定理の値と一致（ずれ0.01%以下）", near(h, h_ex, 1e-4), f"{h_ex:.6f}")
ck("基本1 ゆるみ2倍で高さ√2倍、1.0 m", near(math.sqrt(a_ * 2 * d_), 1.0, 1e-9))
ck("基本1 真ん中を10 cm引くのに要る伸び h²/a=0.2 mm", near(0.1 ** 2 / a_, 0.2e-3, 1e-9))
ck("基本1 そのときの正確な伸び", near(2 * (math.sqrt(a_ ** 2 + 0.01) - a_), 0.2e-3, 1e-4))
xx = (h / a_) ** 2
ck("基本1 √(1+x) の1次の近似のずれ x²/8 以下（x=2×10⁻⁴、x/2 の 5×10⁻⁵ 倍）",
   0 < (xx / 2 - (math.sqrt(1 + xx) - 1)) <= xx ** 2 / 8 * (1 + 1e-6) and near((xx ** 2 / 8) / (xx / 2), 5e-5, 1e-6) and near(xx, 2e-4, 1e-9))

# 基本2 減り方を見分ける
A = [80 * 0.6 ** k for k in range(5)]
B = [80 / (1 + k) for k in range(5)]
ck("基本2 A の表 80, 48, 28.8, 17.3, 10.4", all(round(a, 1) == b for a, b in zip(A, [80, 48, 28.8, 17.3, 10.4])))
ck("基本2 B の表 80, 40, 26.7, 20, 16", all(round(a, 1) == b for a, b in zip(B, [80, 40, 26.7, 20, 16])))
ck("基本2 ln A = 4.38, 3.87, 3.36, 2.85, 2.34", all(round(math.log(a), 2) == b for a, b in zip([80, 48, 28.8, 17.3, 10.4], [4.38, 3.87, 3.36, 2.85, 2.34])))
ck("基本2 ln B = 4.38, 3.69, 3.28, 3.00, 2.77", all(round(math.log(a), 2) == b for a, b in zip([80, 40, 26.7, 20, 16], [4.38, 3.69, 3.28, 3.00, 2.77])))
k2 = -math.log(0.6) / 10
ck("基本2 表の ln から読む k=(4.38−2.34)/40=0.051 /s、半分になる時間 13.6 s", round((4.38 - 2.34) / 40, 3) == 0.051 and round(math.log(2) / 0.051, 1) == 13.6 and round(math.log(2) / k2, 1) == 13.6)
Bt = 80 / (1 + t / 10)
ck("基本2 B は dB/dt=−B²/800、1/B は t の1次式、(ln B)'=−B/800", zero(sp.diff(Bt, t) + Bt ** 2 / 800) and zero(sp.diff(1 / Bt, t, 2)) and zero(sp.diff(sp.log(Bt), t) + Bt / 800))
ck("基本2 60 s 後の予想 A=3.7、B=11.4", round(80 * 0.6 ** 6, 1) == 3.7 and round(80 / 7, 1) == 11.4)

# 基本3 すすぎ
den = {n: (1 + sp.Rational(12, n)) ** n for n in (1, 2, 3, 4, 6, 12)}
ck("基本3 残りの割合 1/13, 1/49, 1/125, 1/256, 1/729, 1/4096", [den[n] for n in (1, 2, 3, 4, 6, 12)] == [13, 49, 125, 256, 729, 4096])
ck("基本3 極限 e^(−12)≈1/(1.6×10⁵)", near(math.exp(12), 1.6e5, 0.02), f"e^12={math.exp(12):.0f}")
ck("基本3 e³≈20.1 から 20.1⁴≈1.6×10⁵", near(20.1 ** 4, 1.6e5, 0.03))
aa, mm = sp.symbols("a m", positive=True)
ck("基本3 (1+a/2m)²−(1+a/m)=a²/4m²>0（2つに分けると必ず減る）", zero((1 + aa / (2 * mm)) ** 2 - (1 + aa / mm) - aa ** 2 / (4 * mm ** 2)))
ck("基本3 n ln(1+a/n) ≤ a", all(n * math.log(1 + 12 / n) < 12 for n in range(1, 2000)))

# 基本4 カメラ
vv, aa4 = pos("v a")
phi = sp.atan(vv * t / aa4)
ck("基本4 φ'=(v/a)/(1+(vt/a)²)=va/(a²+v²t²)", zero(sp.diff(phi, t) - vv * aa4 / (aa4 ** 2 + vv ** 2 * t ** 2)))
f4 = lambda T: 24 * 12 / (12 ** 2 + (24 * T) ** 2)
ck("基本4 a=12 m, v=24 m/s：最大 2 rad/s、±0.5 s で半分（φ=45°）、合計の角 π",
   near(f4(0), 2, 1e-12) and near(f4(0.5), 1, 1e-12) and near(math.atan(24 * 0.5 / 12), math.pi / 4, 1e-12) and near(quad(f4, -np.inf, np.inf)[0], math.pi, 1e-8))
ck("基本4 近づく向きの成分ではなく直角の成分 v·(a/L) を L で割ったもの", zero(vv * aa4 / (aa4 ** 2 + vv ** 2 * t ** 2) - (vv * aa4 / sp.sqrt(aa4 ** 2 + vv ** 2 * t ** 2)) / sp.sqrt(aa4 ** 2 + vv ** 2 * t ** 2)))

# 基本5 近い側と遠い側
e_ = sp.symbols("e")
ck("基本5 (1−ε)^(−2)=1+2ε+3ε²+…、(1+ε)^(−2)=1−2ε+3ε²−…",
   sp.series((1 - e_) ** -2, e_, 0, 3).removeO() == 1 + 2 * e_ + 3 * e_ ** 2 and sp.expand(sp.series((1 + e_) ** -2, e_, 0, 3).removeO() - (1 - 2 * e_ + 3 * e_ ** 2)) == 0)
ep = 1 / 60
ck("基本5 ε=1/60：1.0342 と 0.9675（正確な値 (60/59)²、(60/61)² と4けた一致）",
   round(1 + 2 * ep + 3 * ep ** 2, 4) == 1.0342 == round((60 / 59) ** 2, 4) and round(1 - 2 * ep + 3 * ep ** 2, 4) == 0.9675 == round((60 / 61) ** 2, 4))
ck("基本5 中心とのずれは +3.4% と −3.3%（−3.25%）、大きさの比は 1+3ε=1.05",
   round(100 * (2 * ep + 3 * ep ** 2), 1) == 3.4 and near(100 * (2 * ep - 3 * ep ** 2), 3.25, 1e-9) and near((2 * ep + 3 * ep ** 2) / (2 * ep - 3 * ep ** 2), 1 + 3 * ep, 0.002))
ck("基本5 差は奇数次だけ 4ε+8ε³、和は偶数次だけ 2+6ε²",
   sp.expand(sp.series((1 - e_) ** -2 - (1 + e_) ** -2, e_, 0, 5).removeO() - (4 * e_ + 8 * e_ ** 3)) == 0 and sp.expand(sp.series((1 - e_) ** -2 + (1 + e_) ** -2, e_, 0, 4).removeO() - (2 + 6 * e_ ** 2)) == 0)

# 基本6 くり返し足される量
r = 0.5
P = [sum(r ** j for j in range(n)) for n in range(1, 60)]
ck("基本6 8時間ごとに D：足した直後 2D、直前 D に近づく", near(P[-1], 2, 1e-12) and near(P[-1] * r, 1, 1e-12))
ck("基本6 直後の量が落ち着く先の90%をこえるのは4回目", [i + 1 for i, p in enumerate(P) if p >= 0.9 * 2][0] == 4 and near(P[3] / 2, 15 / 16, 1e-12))
r4 = 2 ** -0.5
pk = 0.5 / (1 - r4)
ck("基本6 4時間ごとに D/2：1.71D と 1.21D", round(pk, 2) == 1.71 and round(pk * r4, 2) == 1.21)
ck("基本6 細かく分けた極限 D/ln2=1.44D", round(1 / math.log(2), 2) == 1.44 and near((1 / 4000) / (1 - 2 ** (-1 / 4000)), 1 / math.log(2), 1e-3))
ck("基本6 落ち着いた先では、間に減る量＝1回に足す量", near(2 - 1, 1, 1e-12) and near(pk - pk * r4, 0.5, 1e-12))

# 基本7 回転のくり返し
z = sp.symbols("z")
I = sp.I
rot = lambda w, c, zz: sp.expand(c + w * (zz - c))
ck("基本7 0 のまわり90°→2 のまわり90°：−z+2−2i＝1−i のまわりの180°", zero(rot(I, 2, rot(I, 0, z)) - (-z + 2 - 2 * I)) and zero(rot(-1, 1 - I, z) - (-z + 2 - 2 * I)))
ck("基本7 順番を入れかえると 1+i のまわりの180°", zero(rot(I, 0, rot(I, 2, z)) - rot(-1, 1 + I, z)))
ck("基本7 2つ目を−90°にすると z+2+2i（平行移動）", zero(rot(-I, 2, rot(I, 0, z)) - (z + 2 + 2 * I)))

# 基本8 部分積分2回か、割り算1回か
a8, b8 = pos("a b")
ck("基本8 1/(a−ib)=(a+ib)/(a²+b²)", zero(1 / (a8 - I * b8) - (a8 + I * b8) / (a8 ** 2 + b8 ** 2)))
q1 = quad(lambda T: math.exp(-0.7 * T) * math.cos(2 * T), 0, 60, limit=400)[0]
q2 = quad(lambda T: math.exp(-0.7 * T) * math.sin(2 * T), 0, 60, limit=400)[0]
ck("基本8 ∫e^(−at)cos bt=a/(a²+b²)、sin なら b/(a²+b²)", near(q1, 0.7 / (0.49 + 4), 1e-7) and near(q2, 2 / (0.49 + 4), 1e-7))
F8 = sp.exp(-a8 * t) * (-a8 * sp.cos(b8 * t) + b8 * sp.sin(b8 * t)) / (a8 ** 2 + b8 ** 2)
ck("基本8 原始関数（部分積分2回の道）", zero(sp.diff(F8, t) - sp.exp(-a8 * t) * sp.cos(b8 * t)))

# 基本9 模型
ck("基本9 1/25 の模型：時間 1/5、速さ 1/5、コマ数 5倍", math.sqrt(25) == 5 and near(math.sqrt(2 * 20 / 9.8), 2.02, 1e-3) and near(math.sqrt(2 * 0.8 / 9.8), 0.404, 1e-3))
ck("基本9 着く速さ 19.8 m/s と 3.96 m/s", near(math.sqrt(2 * 9.8 * 20), 19.8, 1e-3) and near(math.sqrt(2 * 9.8 * 0.8), 3.96, 1e-3))
ck("基本9 月（重力の加速度 1/6）では √6=2.45倍の時間", round(math.sqrt(6), 2) == 2.45)

sol9 = sp.solve([sp.Symbol("p") + sp.Symbol("q") - 1, -2 * sp.Symbol("p") + 1], [sp.Symbol("p"), sp.Symbol("q")])
ck("基本9 速さの次元解析 C'√(gL)", sol9 == {sp.Symbol("p"): sp.Rational(1, 2), sp.Symbol("q"): sp.Rational(1, 2)})
ck("基本9 映像の中の速さ：縮尺25倍×時間1/5＝速さ5倍で本物と合う", near(3.96 * 25 / 5, 19.8, 1e-9))

# ───────────── 標準 ─────────────
# 標準1 大気
R_, H_, hh = pos("R H h")
G1 = hh * R_ / (H_ * (R_ + hh))
ck("標準1 G(h)=(h/H)/(1+h/R) を微分すると (1/H)(1+h/R)^(−2)", zero(sp.diff(G1, hh) - (1 + hh / R_) ** -2 / H_) and G1.subs(hh, 0) == 0)
ck("標準1 G≈h/H−h²/(HR)", zero(sp.series(G1, hh, 0, 3).removeO() - (hh / H_ - hh ** 2 / (H_ * R_))))
g1 = lambda q: (q / 8e3) / (1 + q / 6.4e6)
ck("標準1 10 km で g 一定の式より 0.2% 大きい、80 km で 13% 大きい", near(100 * (math.exp(10e3 / 8e3 - g1(10e3)) - 1), 0.2, 0.05) and round(100 * (math.exp(80e3 / 8e3 - g1(80e3)) - 1)) == 13)
ck("標準1 1次の近似の指数 h²/(HR)=0.125（80 km）", near(80e3 ** 2 / (8e3 * 6.4e6), 0.125, 1e-12))
ck("標準1 遠くでの行き先 e^(−R/H)=e^(−800)=10^(−347)", 6.4e6 / 8e3 == 800 and round(800 * math.log10(math.e)) == 347 and near(800 * 0.434, 347.2, 1e-6))
ck("標準1 1 m³ あたり 10²⁵ 個の分子が 10^(−322) 個", 25 - 347 == -322)

# 標準2 左右の傾きが違う谷
D, al, E = pos("D alpha E")
U2 = D * (1 - sp.exp(-al * y)) ** 2
ck("標準2 U≈Dα²y²−Dα³y³、k=2Dα²", zero(sp.series(U2, y, 0, 4).removeO() - (D * al ** 2 * y ** 2 - D * al ** 3 * y ** 3)) and zero(sp.diff(U2, y, 2).subs(y, 0) - 2 * D * al ** 2))
yp = lambda q: -math.log(1 - math.sqrt(q))
ym = lambda q: -math.log(1 + math.sqrt(q))
ck("標準2 折り返し点で U=E", all(near((1 - math.exp(-f(q))) ** 2, q, 1e-9) for q in (0.01, 0.36) for f in (yp, ym)))
ck("標準2 中点=−ln(1−E/D)/(2α)≈E/(2αD)", all(near((yp(q) + ym(q)) / 2, -math.log(1 - q) / 2, 1e-9) for q in (0.01, 0.36)))
ck("標準2 E=0.36D：y₊=0.92/α、y₋=−0.47/α、中点 0.22/α（1次の式では0.18/α）", round(yp(.36), 2) == 0.92 and round(ym(.36), 2) == -0.47 and round((yp(.36) + ym(.36)) / 2, 2) == 0.22 and near(.36 / 2, .18, 1e-12))
ck("標準2 E=0.01D：中点 0.00503/α（1次の式では0.005/α）", round((yp(.01) + ym(.01)) / 2, 5) == 0.00503)
# 時間の平均は中点の 3/2 倍（小さい E）：注意に書いた値
q = 1e-4
yy = lambda th: 0.5 * (yp(q) + ym(q)) + 0.5 * (yp(q) - ym(q)) * math.sin(th)
wt = lambda th: 0.5 * (yp(q) - ym(q)) * math.cos(th) / math.sqrt(max(q - (1 - math.exp(-yy(th))) ** 2, 1e-300))
num = quad(lambda th: yy(th) * wt(th), -math.pi / 2 + 1e-6, math.pi / 2 - 1e-6)[0]
dn = quad(wt, -math.pi / 2 + 1e-6, math.pi / 2 - 1e-6)[0]
ck("標準2 注意：時間で平均した位置は約 3E/(4αD)（中点の1.5倍）", near(num / dn, 0.75 * q, 0.01), f"{num/dn/q:.4f}")

# 標準3 地球に巻いたひも
R3 = 6.4e6
ck("標準3 一様に浮かすと δ/(2π)=0.16 m（R によらない）", round(1 / (2 * math.pi), 2) == 0.16)
ck("標準3 tanθ−θ≈θ³/3、1/cosθ−1≈θ²/2", sp.series(sp.tan(x) - x, x, 0, 5).removeO() == x ** 3 / 3 and sp.series(1 / sp.cos(x) - 1, x, 0, 4).removeO() == x ** 2 / 2)
h3 = 0.5 * (9 * R3 / 4) ** (1 / 3)
th3 = brentq(lambda q: float(mp.tan(q) - q) - 1 / (2 * R3), 1e-4, 1e-1, xtol=1e-14)
ck("標準3 h=(1/2)(9Rδ²/4)^(1/3)≈1.2×10² m、正確に解いた値と一致", near(h3, 121.6, 1e-3) and near(R3 * (1 / math.cos(th3) - 1), h3, 1e-3), f"{h3:.2f}")
ck("標準3 243³≈1.43×10⁷、9R/4=1.44×10⁷", near(243 ** 3, 1.43e7, 5e-3) and near(9 * R3 / 4, 1.44e7, 1e-9))
ck("標準3 θ=6.2×10⁻³、地面を離れる長さは片側 Rθ≈40 km", near(th3, 6.2e-3, 0.01) and near(R3 * th3 / 1e3, 40, 0.02), f"{R3*th3/1e3:.1f} km")
ck("標準3 δ を8倍にすると h は4倍", near((8 ** 2) ** (1 / 3), 4, 1e-12))

# 標準4 球面の鏡
th = sp.symbols("theta")
ck("標準4 OQ=R/(2cosθ)、鏡からの距離 R/2−Rθ²/4、θ≈y/R で R/2−y²/(4R)",
   zero(sp.series(R_ - R_ / (2 * sp.cos(th)), th, 0, 4).removeO() - (R_ / 2 - R_ * th ** 2 / 4)) and zero(sp.series(R_ - R_ / (2 * sp.sqrt(1 - (y / R_) ** 2)), y, 0, 4).removeO() - (R_ / 2 - y ** 2 / (4 * R_))))


def mirror(y0, R0):
    """反射を矢印の計算でたどり、軸との交点（鏡の頂点からの距離）と、x=R/2 の面での軸からのずれを返す。中心を原点、鏡は x>0 側"""
    P0 = np.array([math.sqrt(R0 ** 2 - y0 ** 2), y0])
    n = P0 / R0
    d = np.array([1.0, 0.0])
    d2 = d - 2 * d.dot(n) * n
    s0 = -P0[1] / d2[1]
    sf = (R0 / 2 - P0[0]) / d2[0]
    return R0 - (P0 + s0 * d2)[0], abs((P0 + sf * d2)[1])


f0, bl = mirror(0.10, 2.0)
ck("標準4 R=2.0 m, y=0.10 m：焦点から 1.25 mm 鏡寄り、焦点の面でのぼけ y³/(2R²)=0.125 mm（光をたどって確認）", near((1.0 - f0) * 1e3, 1.25, 0.01) and near(bl * 1e3, 0.125, 0.02), f"{(1-f0)*1e3:.4f} mm, {bl*1e3:.4f} mm")
ck("標準4 ぼけを 8 μm にするには y=0.040 m、y を半分でぼけは1/8", near((2 * 4 * 8e-6) ** (1 / 3), 0.04, 1e-9) and near(mirror(0.05, 2.0)[1] / bl, 1 / 8, 0.02))

# 標準5 転がる車輪
ph = sp.symbols("phi", positive=True)
z5 = ph + I - I * sp.exp(-I * ph)
ck("標準5 z=R(φ+i−ie^(−iφ))：実部 φ−sinφ、虚部 1−cosφ", zero(sp.expand_complex(z5) - ((ph - sp.sin(ph)) + I * (1 - sp.cos(ph)))))
ck("標準5 dz/dφ=1−e^(−iφ)=2sin(φ/2)e^(i(π/2−φ/2))", zero(sp.expand_complex(sp.diff(z5, ph) - 2 * sp.sin(ph / 2) * sp.exp(I * (sp.pi / 2 - ph / 2))).rewrite(sp.exp)))
ck("標準5 1回転の道のり 8R、中心の 2πR の 4/π≈1.27 倍", sp.integrate(2 * sp.sin(ph / 2), (ph, 0, 2 * sp.pi)) == 8 and round(4 / math.pi, 2) == 1.27)
ck("標準5 地面の近く：横 Rφ³/6、高さ Rφ²/2（R=0.30 m、φ=0.1 で 0.05 mm と 1.5 mm）", near(0.3 * 0.1 ** 3 / 6, 0.05e-3, 1e-9) and near(0.3 * 0.01 / 2, 1.5e-3, 1e-9) and near(0.3 * (0.1 - math.sin(0.1)), 0.05e-3, 0.01) and near(0.3 * (1 - math.cos(0.1)), 1.5e-3, 0.01))
ck("標準5 触れる瞬間の加速度は iRω²（上向き）", sp.diff(z5, ph, 2).subs(ph, 0) == I)

# 標準6 重ねたガラス
r6 = sp.symbols("r", positive=True)
ck("標準6 1枚 (1−r)²/(1−r²)=(1−r)/(1+r)", zero((1 - r6) ** 2 / (1 - r6 ** 2) - (1 - r6) / (1 + r6)))
a6, b6 = pos("A B")
C6 = a6 * b6 / (1 - (1 - a6) * (1 - b6))
ck("標準6 1/C−1=(1/A−1)+(1/B−1)", zero(1 / C6 - 1 - (1 / a6 - 1) - (1 / b6 - 1)))
TN = lambda N, r0=0.04: (1 - r0) / (1 + (2 * N - 1) * r0)
T_ = TN(1)
seq = [T_]
for _ in range(99):
    T_ = T_ * TN(1) / (1 - (1 - T_) * (1 - TN(1)))
    seq.append(T_)
ck("標準6 N枚 (1−r)/(1+(2N−1)r)：1, 2, 10, 100枚で 0.923, 0.857, 0.545, 0.107（1枚ずつ足した計算と一致）",
   [round(seq[n - 1], 3) for n in (1, 2, 10, 100)] == [0.923, 0.857, 0.545, 0.107] and all(near(seq[n - 1], TN(n), 1e-9) for n in (1, 2, 10, 100)))
ck("標準6 1枚ごとに0.923倍なら100枚で e^(−8.0)=3.3×10⁻⁴", near(-100 * math.log(TN(1)), 8.0, 0.01) and near(math.exp(-8.0), 3.3e-4, 0.03) and near(TN(1) ** 100, 3.3e-4, 0.03))
ck("標準6 はね返った光を捨てた (1−r)²=0.922 との差", round(0.96 ** 2, 3) == 0.922)

# 標準7 直角に少しずつ
z4 = [(1 + 0.5j) ** k for k in range(5)]
ck("標準7 θ=2, n=4：1, 1+0.5i, 0.75+i, 0.25+1.375i, −0.4375+1.5i", np.allclose(z4, [1, 1 + .5j, .75 + 1j, .25 + 1.375j, -.4375 + 1.5j]))
ck("標準7 |z₄|=1.5625、偏角 4arctan0.5=1.85（e^(2i) は1と2）", near(abs(z4[4]), 1.5625, 1e-12) and round(4 * math.atan(.5), 2) == 1.85 and near(cmath.phase(z4[4]), 4 * math.atan(.5), 1e-12))
T7 = 2 * math.pi
zn = (1 + 1j * T7 / 100) ** 100
ck("標準7 θ=2π, n=100：|z|=1.22（e^(θ²/2n)=e^(0.197)）、偏角の不足 θ³/(3n²)=0.0083 rad", round(abs(zn), 2) == 1.22 == round(math.exp(T7 ** 2 / 200), 2) and near(T7 ** 2 / 200, 0.197, 0.005) and near(-cmath.phase(zn), T7 ** 3 / 3e4, 0.01) and round(T7 ** 3 / 3e4, 4) == 0.0083)
ck("標準7 半径のずれを1%にするには n≈2000", near(T7 ** 2 / (2 * 0.01), 1974, 1e-3) and near((1 + (T7 / 2000) ** 2) ** 1000, 1.01, 1e-3))
ck("標準7 極限 (1+iθ/n)^n→e^(iθ)", abs((1 + 1j * 2 / 10 ** 6) ** (10 ** 6) - cmath.exp(2j)) < 1e-5)

# 標準8 ピストン
def harm(n, j, th0=0.37):
    return sum(cmath.exp(1j * j * (th0 + 2 * math.pi * k / n)) for k in range(n))


ck("標準8 Σe^(ij(θ+2πk/n)) は n が j を割り切るときだけ残る", all((abs(harm(n, j) - n * cmath.exp(1j * j * .37)) < 1e-9) if j % n == 0 else abs(harm(n, j)) < 1e-9 for n in range(2, 8) for j in range(1, 12)))
def force(n, th0, Ap=1.0, Bp=0.25):  # Σ x''/ω²
    return sum(-Ap * math.cos(th0 + 2 * math.pi * k / n) - 4 * Bp * math.cos(2 * (th0 + 2 * math.pi * k / n)) for k in range(n))
def ke(n, th0):  # Σ (1/2)MA²ω² sin² ÷ (MA²ω²)
    return sum(0.5 * math.sin(th0 + 2 * math.pi * k / n) ** 2 for k in range(n))
ths = np.linspace(0, 6.2, 17)
ck("標準8 2本では −8MBω²cos2θ が残り、3本では0", all(near(force(2, q), -8 * .25 * math.cos(2 * q), 1e-9) or abs(force(2, q) + 2 * math.cos(2 * q)) < 1e-9 for q in ths) and all(abs(force(3, q)) < 1e-9 for q in ths))
ck("標準8 運動エネルギーの和：3本以上で nMA²ω²/4（3本は3/4）、2本では MA²ω²sin²θ", all(near(ke(n, q), n / 4, 1e-9) for n in (3, 4, 5) for q in ths) and all(abs(ke(2, q) - math.sin(q) ** 2) < 1e-9 for q in ths))

# 標準9 すべり落ちるロープ
x0, kp, LL = pos("x_0 kappa L")
X9 = x0 * sp.cosh(kp * t)
ck("標準9 x₀cosh κt は x''=κ²x、x(0)=x₀、x'(0)=0、x'²=κ²(x²−x₀²)", zero(sp.diff(X9, t, 2) - kp ** 2 * X9) and X9.subs(t, 0) == x0 and sp.diff(X9, t).subs(t, 0) == 0 and zero((sp.diff(X9, t) ** 2 - kp ** 2 * (X9 ** 2 - x0 ** 2)).rewrite(sp.exp)))
T9 = lambda q: 0.5 * math.log(1 / q + math.sqrt(1 / q ** 2 - 1))
ck("標準9 L=2.45 m：κ=2.0 /s、x₀=L/10 で 1.5 s、x₀=L/10⁴ で 5.0 s、10分の1ごとに +1.15 s", near(math.sqrt(9.8 / 2.45), 2, 1e-12) and round(T9(.1), 1) == 1.5 and round(T9(1e-4), 1) == 5.0 and round(math.log(10) / 2, 2) == 1.15)
ck("標準9 近似 (1/κ)ln(2L/x₀)", near(0.5 * math.log(20), T9(.1), 1e-3) and near(quad(lambda v: 0.5 / math.sqrt((0.1 + v * v) ** 2 - 0.01) * 2 * v, 0, math.sqrt(0.9))[0], T9(.1), 1e-7))
ck("標準9 端が離れる速さ 4.9 m/s、はじめは x₀+(1/2)(gx₀/L)t²", round(2 * math.sqrt(2.45 ** 2 - .245 ** 2), 1) == 4.9 and zero(sp.series(X9, t, 0, 3).removeO() - (x0 + x0 * kp ** 2 * t ** 2 / 2)))

# 標準10 火花と星の爆発
a, b, c = sp.symbols("a b c")
sol = sp.solve([a + b, 2 * a - 3 * b - 1, -2 * a + c], [a, b, c])
ck("標準10 次元解析：指数 1/5, −1/5, 2/5", sol == {a: sp.Rational(1, 5), b: -sp.Rational(1, 5), c: sp.Rational(2, 5)})
Rmm = [3.9, 5.1, 6.8, 9.0]
ck("標準10 ln R=1.36, 1.63, 1.92, 2.20、傾き 0.40", [round(math.log(q), 2) for q in Rmm] == [1.36, 1.63, 1.92, 2.20] and round((2.20 - 1.36) / (3 * 0.693), 2) == 0.40)
ck("標準10 表は R=C(Et²/ρ)^(1/5)（E≈1 J、C≈1）で作った値と3%以内", all(near(q, 1e3 * 1.02 * (1.0 * (tt * 1e-6) ** 2 / 1.2) ** .2, 0.03) for q, tt in zip(Rmm, (1, 2, 4, 8))))
E10 = 1.2 * (6.8e-3) ** 5 / (4e-6) ** 2
ck("標準10 t=4.0 μs の値から E≈1.1 J、R の3%の誤差は E の15%", round(E10, 1) == 1.1 and 5 * 3 == 15, f"{E10:.3f}")
ts = 3.2e10
Rs = (1e44 * ts ** 2 / 2e-21) ** 0.2
ck("標準10 星：1.4×10¹⁷ m、約15光年、広がる速さ 1.7×10⁶ m/s", near(Rs, 1.4e17, 0.02) and near(Rs / 9.5e15, 15, 0.03) and near(0.4 * Rs / ts, 1.7e6, 0.03), f"{Rs:.3g} m, {Rs/9.5e15:.1f} 光年, {0.4*Rs/ts:.3g} m/s")
ck("標準10 はき集めた物質 2×10³¹ kg（条件の確かめ）", near(4 / 3 * math.pi * Rs ** 3 * 2e-21, 2.2e31, 0.05))
ck("標準10 1000年≈3.2×10¹⁰ s", near(1000 * 365.25 * 86400, 3.2e10, 0.02))

# ───────────── 発展 ─────────────
# 発展1 アリ
V, w, L0, kk = pos("V w L_0 kappa")
u1 = w / V * sp.log(1 + V * t / L0)
u2 = w / (kk * L0) * (1 - sp.exp(-kk * t))
ck("発展1 u'=w/L（一定の速さで引く）", zero(sp.diff(u1, t) - w / (L0 + V * t)) and u1.subs(t, 0) == 0)
ck("発展1 位置の式 x=uL は x'=w+(x/L)L' を満たす", zero(sp.diff(u1 * (L0 + V * t), t) - (w + u1 * V)))
ck("発展1 T=(L₀/V)(e^(V/w)−1)≈(L₀/w)(1+V/(2w))", zero(u1.subs(t, L0 / V * (sp.exp(V / w) - 1)) - 1) and zero(sp.series(L0 / V * (sp.exp(V / w) - 1), V, 0, 2).removeO() - L0 / w * (1 + V / (2 * w))))
ck("発展1 L₀=1 m, V=1 m/s, w=1 cm/s：e^100≈10^43 s、宇宙の年齢4×10¹⁷ s の 10²⁶ 倍くらい", int(100 * math.log10(math.e)) == 43 and round(100 * math.log10(math.e) - math.log10(4e17)) == 26)
ck("発展1 L=L₀e^(κt)：u=(w/κL₀)(1−e^(−κt))、着く条件 w>κL₀、T=−ln(1−κL₀/w)/κ、w=2κL₀ なら ln2/κ",
   zero(sp.diff(u2, t) - w / (L0 * sp.exp(kk * t))) and zero(sp.simplify(u2.subs(t, -sp.log(1 - kk * L0 / w) / kk) - 1)) and sp.limit(u2, t, sp.oo) == w / (kk * L0) and zero(sp.simplify((-sp.log(1 - kk * L0 / w) / kk).subs(w, 2 * kk * L0) - sp.log(2) / kk)))
def firstn(a0):
    H, n = 0.0, 0
    while H < a0:
        n += 1
        H += 1 / n
    return n
ck("発展1 とびとびのとき e^(a−1)≤n≤e^a（a=L₀/d。小さい a=5, 8, 12 で数えて確認）", all(math.exp(a0 - 1) <= firstn(a0) <= math.exp(a0) for a0 in (5, 8, 12)))
ck("発展1 1歩ごとに2倍にのびるなら割合の和は 2d/L₀", near(sum(0.5 ** j for j in range(60)), 2, 1e-12))

# 発展2 ばねにならない谷
k_, a2, l0, m_ = pos("k a l_0 m")
U = k_ * (sp.sqrt(a2 ** 2 + y ** 2) - l0) ** 2
ck("発展2 a>ℓ₀：U≈k(a−ℓ₀)²+k(1−ℓ₀/a)y²、ばね定数 2k(1−ℓ₀/a)", zero(sp.series(U, y, 0, 4).removeO() - (k_ * (a2 - l0) ** 2 + k_ * (1 - l0 / a2) * y ** 2)))
ck("発展2 a=ℓ₀：U≈k y⁴/(4a²)、次の項はその −y²/(2a²) 倍", zero(sp.series(U.subs(l0, a2), y, 0, 8).removeO() - k_ * y ** 4 / (4 * a2 ** 2) * (1 - y ** 2 / (2 * a2 ** 2))))
ck("発展2 a<ℓ₀：谷は y=±√(ℓ₀²−a²)、山の高さ k(ℓ₀−a)²", zero(U.subs(y, sp.sqrt(l0 ** 2 - a2 ** 2))) and zero(U.subs(y, 0) - k_ * (l0 - a2) ** 2))
sol = sp.solve([a + b, -2 * b - 1, -2 * b + c], [a, b, c])
ck("発展2 次元解析 T=C m^(1/2) c^(−1/2) A^(−1)", sol == {a: sp.Rational(1, 2), b: -sp.Rational(1, 2), c: -1})
I4 = quad(lambda q: 1 / math.sqrt(1 + math.sin(q) ** 2), 0, math.pi / 2)[0]
Capp = 2 * math.sqrt(2) * math.sqrt(2 / 3) * math.pi / 2 * (1 + 1 / 48)
ck("発展2 C=2√2∫ds/√(1−s⁴)=3.71、π<C<√2π=4.44、1+s²=3/2 のまわりの展開で 3.70", math.pi < 2 * math.sqrt(2) * I4 < math.sqrt(2) * math.pi and round(2 * math.sqrt(2) * I4, 2) == 3.71 and round(Capp, 2) == 3.70 and round(math.sqrt(2) * math.pi, 2) == 4.44)
ck("発展2 (1−q)^(−1/2)=1+q/2+3q²/8、q=cos2φ/3 の平均 1+1/48", zero(sp.series((1 - x) ** sp.Rational(-1, 2), x, 0, 3).removeO() - (1 + x / 2 + 3 * x ** 2 / 8)) and near(quad(lambda q: 3 / 8 * (math.cos(2 * q) / 3) ** 2, 0, math.pi / 2)[0] / (math.pi / 2), 1 / 48, 1e-9))
# 正確な U で運動を追って周期を測る
kv, mv, av, Av = 40.0, 0.10, 0.20, 0.020
def rhs(T, Y):
    L = math.sqrt(av ** 2 + Y[0] ** 2)
    return [Y[1], -2 * kv * (L - av) * Y[0] / L / mv]
ev = lambda T, Y: Y[0]
ev.terminal = True
ev.direction = -1
r_ = solve_ivp(rhs, (0, 5), [Av, 0], events=ev, rtol=1e-10, atol=1e-13)
Tsim = 4 * r_.t_events[0][0]
Tfor = 2 * Capp * (av / Av) * math.sqrt(mv / kv)
ck("発展2 m=0.10 kg, k=40 N/m, a=0.20 m, A=2.0 cm：T=3.7 s（運動を追った値と1%以内）、ばねの向きなら 0.22 s", round(Tfor, 1) == 3.7 and near(Tsim, Tfor, 0.01) and round(2 * math.pi * math.sqrt(mv / (2 * kv)), 2) == 0.22, f"式 {Tfor:.3f} s、追跡 {Tsim:.3f} s")

# 発展3 円周率
ck("発展3 (2+i)(3+i)=5+5i、(5+i)⁴=476+480i、÷(1+i)=478+2i=2(239+i)", (2 + 1j) * (3 + 1j) == 5 + 5j and sp.expand((5 + I) ** 4) == 476 + 480 * I and sp.simplify((476 + 480 * I) / (1 + I) - (478 + 2 * I)) == 0)
ck("発展3 π/4=4arctan(1/5)−arctan(1/239)=arctan(1/2)+arctan(1/3)", near(4 * math.atan(.2) - math.atan(1 / 239), math.pi / 4, 1e-15) and near(math.atan(.5) + math.atan(1 / 3), math.pi / 4, 1e-15))
ck("発展3 x=1 の級数で誤差10⁻⁵を保証するには n≈2×10⁵", near((4e5 - 3) / 2, 2e5, 1e-4) and abs(4 * sum((-1) ** j / (2 * j + 1) for j in range(1000)) - math.pi) <= 4 / (2 * 999 + 3))
tm = [16 / 5, 16 / (3 * 5 ** 3), 16 / (5 * 5 ** 5), 16 / (7 * 5 ** 7)]
val = round(tm[0], 7) - round(tm[1], 7) + round(tm[2], 7) - round(tm[3], 7) - round(4 / 239, 7)
bd = 16 / (9 * 5 ** 9) + 4 / (3 * 239 ** 3)
tot3 = bd + 5 * 0.5e-7
ck("発展3 5つの項 3.2−0.0426667+0.0010240−0.0000293−0.0167364=3.1415916、剰余 1.01×10⁻⁶ と丸めの分を合わせて誤差 1.3×10⁻⁶ 以下、3.14159 が決まる", round(val, 7) == 3.1415916 and round(bd * 1e6, 2) == 1.01 and tot3 < 1.3e-6 and abs(math.pi - val) < tot3 and round(val - tot3, 5) == round(val + tot3, 5) == 3.14159, f"誤差 {math.pi-val:.2e}、上限 {tot3:.2e}")
n_ = 3
ck("発展3 剰余は |x|^(2n+3)/(2n+3) 以下", all(abs(math.atan(q) - sum((-1) ** j * q ** (2 * j + 1) / (2 * j + 1) for j in range(n_ + 1))) <= q ** (2 * n_ + 3) / (2 * n_ + 3) for q in (.2, .5, 1.0)))

# 発展4 追いかけっこ
def bugs(n, r0=1.0, v=1.0, frac=0.9):
    W = cmath.exp(2j * math.pi / n)
    T = r0 / (v * math.sin(math.pi / n))
    def f(T_, Y):
        zz = [complex(Y[2 * j], Y[2 * j + 1]) for j in range(n)]
        out = []
        for j in range(n):
            dd = zz[(j + 1) % n] - zz[j]
            dd *= v / abs(dd)
            out += [dd.real, dd.imag]
        return out
    Y0 = []
    for j in range(n):
        q = r0 * W ** j
        Y0 += [q.real, q.imag]
    s_ = solve_ivp(f, (0, frac * T), Y0, rtol=1e-9, atol=1e-11, dense_output=False, t_eval=np.linspace(0, frac * T, 40))
    zz = s_.y[0] + 1j * s_.y[1]
    return T, abs(zz[-1]), np.unwrap(np.angle(zz))[-1]
for n in (3, 4, 6):
    T, rr, ang = bugs(n)
    ck(f"発展4 n={n}：半径 r₀−vt sin(π/n)、r=r₀e^(−θtan(π/n))（虫を実際に追って確認）", near(rr, 0.1, 1e-5) and near(math.exp(-ang * math.tan(math.pi / n)), 0.1, 1e-5))
ck("発展4 4匹：T=√2r₀/v=辺/v、1周で e^(−2π)=0.0019 倍", near(1 / math.sin(math.pi / 4), math.sqrt(2), 1e-12) and round(math.exp(-2 * math.pi), 4) == 0.0019 and round(math.exp(-math.pi / 2), 2) == 0.21)
ck("発展4 1辺1 m から原子の大きさ10⁻¹⁰ m までは 3.6 周", round(math.log(1 / math.sqrt(2) / 1e-10) / (2 * math.pi), 1) == 3.6)
ck("発展4 w−1=2i sin(π/n)e^(iπ/n)", all(abs(cmath.exp(2j * math.pi / n) - 1 - 2j * math.sin(math.pi / n) * cmath.exp(1j * math.pi / n)) < 1e-12 for n in range(2, 12)))
ck("発展4 n が大きいとき T≈nr₀/(πv)、1周で 1−2π²/n 倍", near(1 / math.sin(math.pi / 200), 200 / math.pi, 1e-4) and near(math.exp(-2 * math.pi * math.tan(math.pi / 2000)), 1 - 2 * math.pi ** 2 / 2000, 1e-4))

# 発展5 太陽に落ちるまで
ck("発展5 t=√(mx₀³/2α)(u+sin u cos u)：dt/du=2cos²u と一致", zero(sp.diff(u + sp.sin(u) * sp.cos(u), u) - 2 * sp.cos(u) ** 2))
def fall(T, Y):  # ω=1, x₀=1 の単位：x''=−1/x²
    return [Y[1], -1 / Y[0] ** 2]
Tf = math.pi / (2 * math.sqrt(2))
r_ = solve_ivp(fall, (0, 0.999 * Tf), [1, 0], rtol=1e-11, atol=1e-13, t_eval=[Tf / 2, 0.999 * Tf])
xh = r_.y[0][0]
uend = brentq(lambda q: (q + math.sin(q) * math.cos(q)) / math.sqrt(2) - 0.999 * Tf, 0, math.pi / 2)
ck("発展5 運動方程式を追った値が x=x₀cos²u と一致", near(r_.y[0][1], math.cos(uend) ** 2, 1e-4))
ck("発展5 T_f=P/(4√2)、365日なら 65日", near(Tf / (2 * math.pi), 1 / (4 * math.sqrt(2)), 1e-12) and round(365 / (4 * math.sqrt(2))) == 65)
uh = brentq(lambda q: q + math.sin(q) * math.cos(q) - math.pi / 4, 0, 1)
ta = Tf / 2
ck("発展5 半分の時間では16%しか進まない（1つ目の項で15%、次の項まで16%）", round(100 * (1 - xh)) == 16 and near(1 - xh, math.sin(uh) ** 2, 1e-5) and round(100 * ta ** 2 / 2) == 15 and round(100 * (ta ** 2 / 2 + ta ** 4 / 12)) == 16, f"正確 {1-xh:.4f}、2項 {ta**2/2+ta**4/12:.4f}")
S = sp.symbols("S")
sfun = t ** 2 / 2 + t ** 4 / 12
ck("発展5 落ちた割合 s≈τ²/2+τ⁴/12（τ=ωt）は s''=(1−s)^(−2)≈1+2s を4次まで満たす", zero(sp.series(sp.diff(sfun, t, 2) - (1 - sfun) ** -2, t, 0, 4).removeO()))
ck("発展5 遠くから落ちてきた場合（問題集 第1巻 発展2）は27日、その 3π/4 倍が65日", round(365 * (2 / 3) / (2 * math.pi * math.sqrt(2))) == 27 and near(Tf / ((2 / 3) / math.sqrt(2)), 3 * math.pi / 4, 1e-12))

# ───────────── 総合 ─────────────
# 総合1 振り子時計
day = 86400
ck("総合1 (1) 10 K で 6.0×10⁻⁵、1日 5.2 s／高さ1000 m で 1.6×10⁻⁴、1日 13.5 s", near(0.5 * 1.2e-5 * 10, 6.0e-5, 1e-9) and round(6.0e-5 * day, 1) == 5.2 and near(1000 / 6.4e6, 1.6e-4, 0.03) and round(1000 / 6.4e6 * day, 1) == 13.5)
t0, w0 = pos("theta_0 omega_0")
lhs = 2 * w0 ** 2 * ((t0 ** 2 - th ** 2) / 2 - (t0 ** 4 - th ** 4) / 24)
ck("総合1 (2) θ'²≈ω₀²(θ₀²−θ²)(1−(θ₀²+θ²)/12)", zero(lhs - w0 ** 2 * (t0 ** 2 - th ** 2) * (1 - (t0 ** 2 + th ** 2) / 12)))
corr = sp.integrate(1 + t0 ** 2 / 24 * (1 + sp.sin(ph) ** 2), (ph, 0, sp.pi / 2)) / (sp.pi / 2)
ck("総合1 (3) T≈T₀(1+θ₀²/16)", zero(corr - 1 - t0 ** 2 / 16))
Tex = lambda q: 2 / math.pi * float(mp.ellipk(mp.sin(q / 2) ** 2))
ck("総合1 (3) 正確な周期との一致（θ₀=0.10 で 10⁻⁶ 以下、0.5 rad で 0.1% 以下）", abs(Tex(.1) - 1 - .01 / 16) < 1e-6 and abs(Tex(.5) - 1 - .25 / 16) < 1e-3)
ck("総合1 (3) θ₀=0.10 で 6.25×10⁻⁴、1日 54 s", near(.01 / 16, 6.25e-4, 1e-12) and round(6.25e-4 * day) == 54)
beta = 2 ** (-1 / 300)
ck("総合1 (4) 300往復で半分：1往復で 0.23% 小さくなる", round(100 * (1 - beta), 2) == 0.23 and near(math.log(2) / 300, 0.00231, 1e-3))
tot = sum(2.0 * (0.1 * beta ** n) ** 2 / 16 for n in range(20000))
ck("総合1 (5) 止まるまでの遅れの合計 T₀θ₀²/(16(1−β²))≈0.27 s", near(tot, 2 * .01 / (16 * (1 - beta ** 2)), 1e-9) and round(tot, 2) == 0.27 and round(0.02 / (16 * 2 * 0.00231), 2) == 0.27, f"{tot:.4f}")
tau, om = pos("tau omega")
lam = -1 / tau + I * om
ck("総合1 (6) λ²+(2/τ)λ+ω₀²=0 ⇔ ω²=ω₀²−1/τ²", zero(sp.expand(lam ** 2 + 2 / tau * lam + om ** 2 + 1 / tau ** 2)))
tv = 2.0 / (math.log(2) / 300)
ck("総合1 (6) τ≈870 s、ω≈ω₀(1−1/(2ω₀²τ²))、ずれ 7×10⁻⁸、1日 0.006 s", near(tv, 870, 0.01) and near(1 / (2 * math.pi ** 2 * tv ** 2), 7e-8, 0.05) and round(day / (2 * math.pi ** 2 * tv ** 2), 3) == 0.006, f"τ={tv:.0f} s")
ck("総合1 (7) 振れ角が1%ゆらぐと 1.25×10⁻⁵、1日 1.1 s", near(0.1 * 0.001 / 8, 1.25e-5, 1e-9) and round(1.25e-5 * day, 1) == 1.1)
ck("総合1 (7) 54 s の遅れを長さで直すには ℓ を 0.125% 短く（1.2 mm）", near(2 * 6.25e-4, 1.25e-3, 1e-12) and round(1.25e-3 * 9.8 / math.pi ** 2 * 1e3, 1) == 1.2)

# 総合2 曲がりながら進むロボット
def walk(alp, n, bet=1.0):
    zz, out = 0j, [0j]
    for j in range(n):
        zz += (bet * cmath.exp(1j * alp)) ** j
        out.append(zz)
    return out
al2 = 0.7
W = walk(al2, 30)
ck("総合2 (1) z_n=ℓ sin(nα/2)/sin(α/2)·e^(i(n−1)α/2)", all(abs(W[n] - math.sin(n * al2 / 2) / math.sin(al2 / 2) * cmath.exp(1j * (n - 1) * al2 / 2)) < 1e-10 for n in range(31)))
ctr = 1 / (1 - cmath.exp(1j * al2))
ck("総合2 (2) すべて中心 ℓ/(1−e^(iα))、半径 ℓ/(2sin(α/2)) の円の上", all(near(abs(q - ctr), 1 / (2 * math.sin(al2 / 2)), 1e-10) for q in W))
S5 = walk(math.radians(144), 5)
ck("総合2 (2) α=144°：5歩でもどる（星形）、円の半径 0.53ℓ", abs(S5[5]) < 1e-12 and all(abs(S5[j]) > 0.1 for j in range(1, 5)) and round(1 / (2 * math.sin(math.radians(72))), 2) == 0.53)
ck("総合2 (3) 半径≈(ℓ/α)(1+α²/24)、1周の道のりは円周より α²/24 だけ短い（α=0.1 で0.04%）", zero(sp.series(x / (2 * sp.sin(x / 2)), x, 0, 4).removeO() - (1 + x ** 2 / 24)) and zero(sp.series(2 * sp.sin(x / 2) / x, x, 0, 4).removeO() - (1 - x ** 2 / 24)) and round(100 * .01 / 24, 2) == 0.04)
Z = walk(math.pi / 2, 80, .5)[-1]
ck("総合2 (4) β=1/2, α=90°：止まる場所 (0.8+0.4i)ℓ、道のり 2ℓ、出発点から 0.89ℓ", abs(Z - (.8 + .4j)) < 1e-12 and round(abs(Z), 2) == .89 and near(sum(.5 ** j for j in range(80)), 2, 1e-12))
v0, ta_, Om = 2.0, 3.0, 1 / 3
zi = complex(quad(lambda T: v0 * math.exp(-T / ta_) * math.cos(Om * T), 0, 200, limit=500)[0], quad(lambda T: v0 * math.exp(-T / ta_) * math.sin(Om * T), 0, 200, limit=500)[0])
ck("総合2 (5) z(∞)=v₀τ/(1−iΩτ)：v₀=2.0 m/s, τ=3.0 s, Ωτ=1 で 3+3i（m）、出発点から 4.2 m", abs(zi - (3 + 3j)) < 1e-6 and abs(v0 * ta_ / (1 - 1j * Om * ta_) - (3 + 3j)) < 1e-12 and round(abs(3 + 3j), 1) == 4.2)
dt = 1e-4
ck("総合2 (6) きざみを細かくすると z_∞ が (5) に近づく", abs(v0 * dt / (1 - cmath.exp((-1 / ta_ + 1j * Om) * dt)) - (3 + 3j)) < 1e-3)
ck("総合2 (7) |z(∞)−v₀τ/2|=v₀τ/2、横のずれは Ωτ=1 で最大 v₀τ/2", all(near(abs(6 / (1 - 1j * q) - 3), 3, 1e-12) for q in np.linspace(0, 50, 200)) and max((6 / (1 - 1j * q)).imag for q in np.linspace(0, 5, 5001)) <= 3 + 1e-12 and near((6 / (1 - 1j)).imag, 3, 1e-12))
ck("総合2 (7) 1/(1−ix)=1/2+(1/2)e^(2i arctan x)", all(abs(1 / (1 - 1j * q) - .5 - .5 * cmath.exp(2j * math.atan(q))) < 1e-12 for q in (0, .3, 1, 4)))

# 与える値・注意に書いた値
ck("注意 標準10 5^(1/5)=1.38、標準7 arctan0.5=0.464", round(5 ** .2, 2) == 1.38 and round(math.atan(.5), 3) == 0.464)
ck("注意 発展2 C の正確な値 3.708、展開の4次の項は0.13%、U のずれは A=a/10 で0.5%、追跡した周期 3.72 s", round(2 * math.sqrt(2) * I4, 3) == 3.708 and round(100 * 35 / 128 / 81 * 3 / 8, 2) == 0.13 and near((.1 ** 2) / 2, .005, 1e-9) and round(Tsim, 2) == 3.72)
ck("注意 基本2 ln の差は 0.51 でそろう", all(round(4.38 - 0.51 * j, 2) == q for j, q in enumerate([4.38, 3.87, 3.36, 2.85, 2.34])))
ck("注意 標準10 机の上と星で19けた違う", round(math.log10(1.4e17 / 6.8e-3)) == 19)

# ───────────── 読み物 第2巻の数値 ─────────────
ck("読み物 第1章 √4.1≈2.025（本当は 2.0248）", near(2 + 0.1 / 4, 2.025, 1e-12) and round(math.sqrt(4.1), 4) == 2.0248)
ck("読み物 第1章 立方体の1辺1%で体積 3.03%", near(1.01 ** 3, 1.0303, 1e-4))
ck("読み物 第1章 高さ10 km で重力の加速度は 0.3% 小さい", near(2 * 1e4 / 6.4e6, 0.0031, 0.01))
dev = lambda q: math.sqrt(4 + q) - 2 - q / 4
ck("読み物 図1.2 ずれは幅を半分にすると約1/4", 0.23 < dev(1.0) / dev(2.0) < 0.29 and 0.24 < dev(.1) / dev(.2) < 0.26)
ck("読み物 図1.2 √x と接線のずれ：h=2, 1, 0.5 で 0.051, 0.014, 0.0037", round(-dev(2), 3) == .051 and round(-dev(1), 3) == .014 and round(-dev(.5), 4) == .0037)
ck("読み物 図2.1 1/t の下の面積は 1〜2 と 2〜4 で同じ ln2", near(quad(lambda q: 1 / q, 1, 2)[0], quad(lambda q: 1 / q, 2, 4)[0], 1e-10))
ck("読み物 第2章 (1+1/n)^n＝2, 2.59, 2.70, 2.717", [round((1 + 1 / n) ** n, 2) for n in (1, 10, 100)] == [2, 2.59, 2.70] and round(1.001 ** 1000, 3) == 2.717)
ck("読み物 第2章 ln 2≈0.693、圧力が半分になる高さ 5.5 km", round(math.log(2), 3) == 0.693 and round(8 * math.log(2), 1) == 5.5)
ck("読み物 第3章 sin 0.1=0.0998、度のままなら傾き π/180≈0.017", round(math.sin(.1), 4) == 0.0998 and round(math.pi / 180, 3) == 0.017)
ck("読み物 第3章 ばね：0→A/2 と A/2→A の時間は 1:2", near(math.asin(.5) / (math.pi / 2 - math.asin(.5)), .5, 1e-12))
ck("読み物 第4章 1+1/2+1/4+…=2、1+1/2+1/3+… は100万項でも 14.4", near(sum(.5 ** j for j in range(60)), 2, 1e-12) and round(math.log(1e6) + 0.5772, 1) == 14.4)
ck("読み物 第4章 e≈1+1+1/2+1/6+1/24+1/120=2.717", round(sum(1 / math.factorial(j) for j in range(6)), 3) == 2.717)
ck("読み物 図4.3 ln(1+x)：x=0.5 では5次で 0.407（本当は0.405）、x=2 では5次で 5.07（本当は1.10）", round(sum((-1) ** (j + 1) * .5 ** j / j for j in range(1, 6)), 3) == .407 and round(math.log(1.5), 3) == .405 and round(sum((-1) ** (j + 1) * 2.0 ** j / j for j in range(1, 6)), 2) == 5.07 and round(math.log(3), 2) == 1.10)
p5 = sum((1j) ** j / math.factorial(j) for j in range(6))
ck("読み物 図5.2 θ=1：5次までの和 0.5417+0.8417i、本当は 0.5403+0.8415i", (round(p5.real, 4), round(p5.imag, 4)) == (.5417, .8417) and (round(math.cos(1), 4), round(math.sin(1), 4)) == (.5403, .8415))
ck("読み物 図5.1 (1.6, 25°)×(1.3, 70°)=(2.08, 95°)", near(1.6 * 1.3, 2.08, 1e-12) and 25 + 70 == 95)
ck("読み物 第6章 θ=0.1 で0.17%、θ=1 で19%、1 m の振り子は 2.0 s", round(100 * (.1 / math.sin(.1) - 1), 2) == .17 and round(100 * (1 / math.sin(1) - 1)) == 19 and round(2 * math.pi * math.sqrt(1 / 9.8), 1) == 2.0)
ck("読み物 第6章 長さ4倍で周期2倍", math.sqrt(4) == 2)
Fd = 1.2 * .11 ** 2
ck("読み物 第6章 ボール：10 m/s で 1.5 N（重力 4.2 N）、1 m/s で 0.015 N", round(Fd * 100, 1) == 1.5 and round(.43 * 9.8, 1) == 4.2 and round(Fd, 3) == .015)

print(f"--- NG {ng} 件")
sys.exit(1 if ng else 0)
