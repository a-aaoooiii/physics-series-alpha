#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上 v/(H/T) = 30τ²(1 − τ)²、下 a/(H/T²) = 60τ(1 − τ)(1 − 2τ)（τ = t/T）。破線は一定の加速と減速
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let dash = (paint: c.sub, thickness: 0.7pt, dash: "dashed")
  let blue = (paint: c.blue, thickness: 1.4pt)
  let red = (paint: c.red, thickness: 1.4pt)
  // 上の段：速度
  let sy = 0.85
  line((-0.2, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 2.7 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
  for k in (15 / 8, 2) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
  }
  content((-0.12, 15 / 8 * sy - 0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$15 H \/ (8 T)$])
  content((-0.12, 2 * sy + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$2 H \/ T$])
  for (k, tx) in ((0.5, [$T \/ 2$]), (1, [$T$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((0, 0), (0.5 * sx, 2 * sy), (sx, 0), stroke: dash)
  fplot(u => 30 * u * u * (1 - u) * (1 - u), 0, 1, sx: sx, sy: sy, n: 120, stroke: blue)
  // 下の段：加速度
  let oy = -3.2
  let sa = 0.2
  line((-0.2, oy), (1.12 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, oy - 6.8 * sa), (0, oy + 8.2 * sa), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, oy + 8.2 * sa + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$a$])
  for k in (5.7735, 4, -4, -5.7735) {
    line((-0.06, oy + k * sa), (0.06, oy + k * sa), stroke: st)
  }
  content((-0.12, oy + 5.7735 * sa + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$5.77 H \/ T^2$])
  content((-0.12, oy + 4 * sa - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$4 H \/ T^2$])
  content((-0.12, oy - 4 * sa + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$-4 H \/ T^2$])
  content((-0.12, oy - 5.7735 * sa - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-5.77 H \/ T^2$])
  line((0, oy + 4 * sa), (0.5 * sx, oy + 4 * sa), stroke: dash)
  line((0.5 * sx, oy - 4 * sa), (sx, oy - 4 * sa), stroke: dash)
  line((0.5 * sx, oy + 4 * sa), (0.5 * sx, oy - 4 * sa), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(u => (u * sx, oy + 60 * u * (1 - u) * (1 - 2 * u) * sa), 0, 1, n: 120, stroke: red)
})

#solution([3], level: "hatten", title: [エレベーターの動きを設計する], aim: [条件を加速度の言葉に直し、係数の数と条件の数を合わせて多項式を決めること。最大を導関数で調べ、運動方程式から体重計の力まで通すこと。], fuda: "1-4, 1-5, 1-6, 1-7", back: [第6節の加速度から位置を1回で求める式、第5節の初期条件、第4節の加速度、第7節の運動方程式])[
  #plan[
    6つの条件を、加速度 $a(t)$ の言葉に直します。$x(0) = 0$ と $v(0) = 0$ は積分の初期条件として使うので、$a$ に残る条件は、$a(0) = 0$、$a(T) = 0$、$v(T) = integral_0^T a dif t = 0$、$x(T) = integral_0^T (T - s) a(s) dif s = H$ の4つです。条件が4つなら、係数が4つの3次式で決まるはずです。

    係数を連立方程式で決め、積分して速度と位置を出します。最大は、導関数が0になるところで調べます。体重計の力は、人の運動方程式から出します。
  ]
  #solve[
    #strong[(1)]　初期条件 $x(0) = 0$、$v(0) = 0$ から、速度と位置は
    $ v(t) = integral_0^t a(s) dif s, quad x(t) = integral_0^t (t - s) a(s) dif s $
    です。残りの4つの条件は、$a$ について次のように書けます。
    $ a(0) = 0, quad a(T) = 0, quad integral_0^T a(s) dif s = 0, quad integral_0^T (T - s) a(s) dif s = H $

    まず、2次以下ではできないことを示します。$a(0) = 0$ なので定数の項はなく、2次以下なら $a = p t + q t^2$ です。$a(T) = 0$ から $p T + q T^2 = 0$、つまり $p = -q T$ です。これを $integral_0^T a dif s = p T^2 \/ 2 + q T^3 \/ 3 = 0$ に入れると
    $ - (q T^3) / 2 + (q T^3) / 3 = - (q T^3) / 6 = 0 $
    なので $q = 0$、$p = 0$ です。$a$ がいつも0では $x(T) = 0$ で、$H$ だけ上がれません。

    そこで、3次式 $a = c_1 t + c_2 t^2 + c_3 t^3$ とします（$a(0) = 0$ なので定数の項はありません）。4つ目の条件で使う積分は、$n$ を自然数として
    $ integral_0^T (T - s) s^n dif s = T^(n+2) / (n + 1) - T^(n+2) / (n + 2) = T^(n+2) / ((n + 1)(n + 2)) $
    です。$n = 1, 2, 3$ では $T^3 \/ 6$、$T^4 \/ 12$、$T^5 \/ 20$ です。残る3つの条件は
    $ c_1 T + c_2 T^2 + c_3 T^3 = 0, quad (c_1 T^2) / 2 + (c_2 T^3) / 3 + (c_3 T^4) / 4 = 0, quad (c_1 T^3) / 6 + (c_2 T^4) / 12 + (c_3 T^5) / 20 = H $
    です。式を見やすくするため、$p = c_1$、$q = c_2 T$、$r = c_3 T^2$ とおき、それぞれの式を $T$、$T^2$、$T^3$ で割ると
    $ p + q + r = 0, quad p / 2 + q / 3 + r / 4 = 0, quad p / 6 + q / 12 + r / 20 = H / T^3 $
    です。1つ目から $p = -q - r$ です。これを2つ目に入れると
    $ - (q + r) / 2 + q / 3 + r / 4 = - q / 6 - r / 4 = 0 quad "より" quad q = - (3 r) / 2 $
    で、$p = 3 r \/ 2 - r = r \/ 2$ です。これらを3つ目に入れると
    $ r / 12 - r / 8 + r / 20 = ((10 - 15 + 6) r) / 120 = r / 120 = H / T^3 quad "より" quad r = (120 H) / T^3 $
    です。$c_1 = p = 60 H \/ T^3$、$c_2 = q \/ T = -180 H \/ T^4$、$c_3 = r \/ T^2 = 120 H \/ T^5$ なので
    $ a(t) = (60 H) / T^5 (T^2 t - 3 T t^2 + 2 t^3) = (60 H) / T^5 t (T - t)(T - 2 t) $
    です（$t (T - t)(T - 2 t)$ を展開すると、かっこの中の式に戻ります）。連立方程式の解は1組だけなので、3次式はこれだけです。

    積分して、条件を満たすことを確かめます。
    $ v(t) = (60 H) / T^5 ((T^2 t^2) / 2 - T t^3 + t^4 / 2) = (30 H) / T^5 t^2 (T - t)^2 $
    $ x(t) = (30 H) / T^5 ((T^2 t^3) / 3 - (T t^4) / 2 + t^5 / 5) = H / T^5 (10 T^2 t^3 - 15 T t^4 + 6 t^5) $
    から、$v(T) = 0$、$x(T) = H (10 - 15 + 6) = H$ です。

    #kotae[$a(t) = (60 H \/ T^5) t (T - t)(T - 2 t)$（3次式）。2次以下で条件に合うのは $a = 0$ だけで、$H$ まで上がれない。]

    #strong[(2)]　(1) で求めた $v(t) = (30 H \/ T^5) t^2 (T - t)^2$ は0以上なので、エレベーターはずっと上向きに進みます。$0 < t < T \/ 2$ では $t$、$T - t$、$T - 2 t$ がどれも正なので $a > 0$ で、$v$ は増えます。$T \/ 2 < t < T$ では $a < 0$ で、$v$ は減ります。速さの最大は $t = T \/ 2$ で
    $ v(T / 2) = (30 H) / T^5 (T / 2)^2 (T / 2)^2 = (30 H) / (16 T) = (15 H) / (8 T) $
    です。

    加速度の最大を調べます。$a$ を微分すると
    $ (dif a) / (dif t) = (60 H) / T^5 (T^2 - 6 T t + 6 t^2) $
    で、これが0になるのは、2次方程式 $6 t^2 - 6 T t + T^2 = 0$ の解
    $ t = (6 T plus.minus sqrt(36 T^2 - 24 T^2)) / 12 = (3 plus.minus sqrt(3)) / 6 T $
    のときです。$t_* = (3 - sqrt(3)) T \/ 6$ では、$T - t_* = (3 + sqrt(3)) T \/ 6$、$T - 2 t_* = (sqrt(3) \/ 3) T$ なので
    $ a(t_*) = (60 H) / T^5 dot ((3 - sqrt(3))(3 + sqrt(3))) / 36 T^2 dot sqrt(3) / 3 T = (60 H) / T^2 dot 6 / 36 dot sqrt(3) / 3 = (10 sqrt(3)) / 3 H / T^2 $
    です。$a$ は両端で0、後半で負なので、これが加速度の最大です（$t_* approx 0.21 T$）。

    $a(t)$ の式で $t$ を $T - t$ に替えると $a(T - t) = -a(t)$ なので、$t = (3 + sqrt(3)) T \/ 6 approx 0.79 T$ で、同じ大きさの負の値（いちばん強い減速）になります（図1）。

    比べる動きでは、加速度の大きさを $A$ とすると、前半の $T \/ 2$ で上がる高さは $(1 \/ 2) A (T \/ 2)^2$ で、後半も同じだけ上がるので
    $ H = 2 times 1 / 2 A (T / 2)^2 = (A T^2) / 4 quad "より" quad A = (4 H) / T^2 $
    です。速さの最大は $A T \/ 2 = 2 H \/ T$ です。(1) の動きをこの動きと比べると、速さの最大と加速度の最大の比は
    $ (15 H \/ (8 T)) / (2 H \/ T) = 15 / 16 approx 0.94, quad (10 sqrt(3) \/ 3) / 4 = (5 sqrt(3)) / 6 approx 1.44 $
    です。加速度を急に変えないかわりに、途中で少し強く加速するのです。

    #zu([1], fig1, [上：速度、下：加速度（実線がなめらかな動き、破線が一定の加速と減速）。なめらかな動きは、加速度が0から始まって0で終わるかわりに、いちばん大きな加速度が約1.44倍になる。])

    #kotae[速さの最大は $15 H \/ (8 T)$。\
    加速度の最大は $(10 sqrt(3) \/ 3) H \/ T^2 approx 5.77 H \/ T^2$ で、時刻は $t = (3 - sqrt(3)) T \/ 6$。\
    一定の加速度の動きと比べて、速さの最大は $15 \/ 16$ 倍、加速度の最大は約1.44倍。]

    #strong[(3)]　$H \/ T^2 = 64 \/ 256 = 1 \/ 4$ です。速さの最大は $15 times 64 \/ (8 times 16) = 7.5$~m/s、加速度の最大は
    $ (10 sqrt(3)) / 3 times 1 / 4 = (10 times 1.732) / 12 approx 1.443 space "m/s"^2 $
    です。人には、体重計が押す上向きの力 $N$ と、重力 $m g$（下向き）がはたらきます。人の加速度はエレベーターと同じ $a$ なので、運動方程式は
    $ m a = N - m g quad "より" quad N = m (g + a) $
    です。$N$ は $a$ が最大のときに最大、最小のときに最小なので
    $ N_"max" = 60 times (9.8 + 1.443) approx 675 "N", quad N_"min" = 60 times (9.8 - 1.443) approx 501 "N" $
    です。最大は $t = (3 - 1.732) times 16 \/ 6 approx 3.4$~s、最小は $t approx 12.6$~s です（止まっているときは $60 times 9.8 = 588$~N）。

    次に、15 s で上がる場合です。加速度の最大は $T^2$ に反比例するので、16 s のときの
    $ (16 / 15)^2 = 256 / 225 approx 1.14 "倍" $
    になり、約 1.64 m/s² です。1.5 m/s² をこえるので、15 s では上がれません。加速度の最大を 1.5 m/s² 以下にできる最短の時間は、$(10 sqrt(3) \/ 3) times 64 \/ T^2 <= 1.5$ を解いて $T^2 >= 246.3$、つまり約 15.7 s です。

    #kotae[体重計が押す力の最大は 675 N、最小は 501 N。15 s では、加速度の最大が約 1.64 m/s² になるので、上がれない。]
  ]
  #verify(
    unit: [速さの最大 $15 H \/ (8 T)$ の単位は m/s、加速度の最大 $(10 sqrt(3) \/ 3) H \/ T^2$ の単位は m/s² です。$a(t)$ の式も、係数 $60 H \/ T^5$ の単位 m/s⁵ に、$t (T - t)(T - 2 t)$ の単位 s³ をかけて m/s² で、そろっています。],
    limit: [$T -> infinity$（ゆっくり上がる）とすると、速さの最大も加速度の最大も0に近づき、体重計の力は止まっているときの $m g$ に近づきます。$H$ を2倍にすると、速度・加速度はすべて2倍になります（$a$ が $H$ に比例する）。],
    number: [平均の速さは $H \/ T$ です。速さの最大は平均の 1.875 倍で、三角形の $v$-$t$ グラフ（2倍）より少し小さく、頂上が平らにふくらんだ形と合います。(3) の止まっているときの 588 N は、最小の 501 N と最大の 675 N のあいだにあります。],
  )
  #pitfall[
    - 位置の条件を $integral_0^T s a(s) dif s = H$ と、重みを逆に書く誤り：時刻 $s$ の加速度が時刻 $T$ の位置に影響するのは、残りの時間 $T - s$ だけです。重みを逆にすると、$a$ の符号がすべて反対になり、下へ $H$ だけ動く式が出ます。求めた $a$ を2回積分して、$x(T) = H$ になるかで気づけます。
    - 前半のまん中で加速度が最大になる、とする誤り：$t = T \/ 4$ での値は約 $5.6 H \/ T^2$ で、本当の最大（約 $5.8 H \/ T^2$）より少し小さくなります。そこでの導関数を計算すると $-7.5 H \/ T^3$ で、0になっていないことで気づけます。
    - 体重計の力を $N = m (g - a)$ とする符号の誤り：最大と最小が入れかわり、動き出しで軽く感じる答えになります。上向きに加速するときは重く感じる（$N > m g$）はずなので、動き出しの $N$ が 588 N より大きいかで気づけます。
  ]
  #further[
    加速度の変わる割合（$a$ を時刻で微分したもの）も両端で0にすると、条件が2つ増えて $a$ は5次式になり、速さの最大は $35 H \/ (16 T)$ に上がります。乗り心地の設計では、この割合も小さくおさえます。
  ]
]
