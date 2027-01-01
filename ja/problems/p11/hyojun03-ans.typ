#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：tan y と −y（S/(KL) = 1）。交点は y = 2.03, 4.91, 7.98
#let fig-tan = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.0
  let sy = 0.27
  let top = 5.0
  let bot = -11.0
  line((-0.25, 0), (3.18 * calc.pi * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, bot * sy), (0, top * sy + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.18 * calc.pi * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.1, 0.02), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$0$])
  // 解のある区間に色をつける
  for n in (1, 2, 3) {
    rect(((n - 0.5) * calc.pi * sx, bot * sy), (n * calc.pi * sx, 0), fill: c.blue-l, stroke: none)
    line(((n - 0.5) * calc.pi * sx, bot * sy), ((n - 0.5) * calc.pi * sx, top * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  line((-0.25, 0), (3.1 * calc.pi * sx, 0), stroke: st)
  // tan
  let a1 = calc.atan(top).rad()
  let a2 = calc.atan(-bot).rad()
  curve(y => (y * sx, sy * calc.tan(y)), 0, a1, n: 50, stroke: (paint: c.blue, thickness: 1.1pt))
  for n in (1, 2) {
    curve(y => (y * sx, sy * calc.tan(y)), n * calc.pi - a2, n * calc.pi + a1, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
  }
  curve(y => (y * sx, sy * calc.tan(y)), 3 * calc.pi - a2, 3 * calc.pi, n: 80, stroke: (paint: c.blue, thickness: 1.1pt))
  // −y
  line((0, 0), (3.05 * calc.pi * sx, -3.05 * calc.pi * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for r in (2.0288, 4.9132, 7.9787) { circle((r * sx, -r * sy), radius: 0.075, fill: c.red, stroke: none) }
  for (q, l) in ((0.5, [$pi \/ 2$]), (1, [$pi$]), (1.5, [$3 pi \/ 2$]), (2, [$2 pi$]), (2.5, [$5 pi \/ 2$]), (3, [$3 pi$])) {
    line((q * calc.pi * sx, -0.05), (q * calc.pi * sx, 0.05), stroke: st)
    if calc.fract(q) > 0.1 {
      content((q * calc.pi * sx + 0.07, 0.07), anchor: "south-west", lab(size: 8pt, fill: c.sub, l))
    } else {
      content((q * calc.pi * sx + 0.1, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub, l))
    }
  }
  content((0.95 * sx, 1.0), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$tan y$])
  content((3.05 * calc.pi * sx + 0.08, -3.05 * calc.pi * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$-y$])
  content((1.46 * sx, -2.0288 * sy - 0.22), anchor: "north-east", lab(size: 8pt, fill: c.red)[$y$ は約 2.0])
  line((1.4 * sx, -2.0288 * sy - 0.24), (1.95 * sx, -2.0288 * sy - 0.05), stroke: (paint: c.red, thickness: 0.5pt))
})

// 図3：端での接線は S/K 先で 0 になる。S/(KL) = 0.15 のときの n = 1（kL = 2.7503）
#let fig-tangent = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let W = 7.6
  let H = 1.25
  let q = 2.7503
  let yL = H * calc.sin(q)
  line((-0.2, 0), (W * 1.15 + 0.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W * 1.15 + 0.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((W, -0.75), (W, 1.15), stroke: (paint: c.sub, thickness: 1.2pt))
  curve(X => (X * W, H * calc.sin(q * X)), 0, 1, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(X => (X * W, H * calc.sin(q * X)), 1, calc.pi / q, n: 30, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
  line((W, yL), (W * 1.15, 0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  circle((W, yL), radius: 0.09, fill: white, stroke: (paint: c.red, thickness: 1.3pt))
  circle((W * 1.15, 0), radius: 0.06, fill: c.orange, stroke: none)
  line((W, -0.35), (W * 1.15, -0.35), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.3))
  content((W * 1.075, -0.42), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$S \/ K$])
  line((0, -0.35), (W, -0.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((W / 2, -0.42), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$L$])
  content((W + 0.7, 0.42), anchor: "south-west", lab(size: 8pt, fill: c.orange)[端での接線])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
})

#solution([3], level: "hyojun", title: [ばねで留めた端は、どこにある？], aim: [端にはたらく力から境界条件を作ること。式で解けない波数の条件をグラフの交点で調べ、近似の結果を「長さが少しのびた弦」と読みかえること。], fuda: "11-2, 11-5", back: [第2節の張力の縦の成分、第5節の固定端・自由端の条件と弦の基準振動])[
  #plan[
    輪には質量がないので、弦とばねが輪を引く力は、いつもつり合っています。これで右端の条件が決まります。基準振動を入れると、波数の条件は $tan$ をふくみ、式の変形だけでは解けません。そこで、両辺のグラフの交点で解の場所を調べます。解が $n pi$ に近いときは、$n pi$ からの小さなずれを求めて、近似の式を作ります。
  ]
  #solve[
    #strong[(1)]　図の上下の向きの力を考えます。弦は輪を左へ、接線の向きに大きさ $S$ で引くので、傾きが小さいとき、その上下の成分は $-S (partial u \/ partial x)(L, t)$ です（弦が右上がりなら、輪は下へ引かれます）。ばねの力は、つり合いの位置へもどす向きなので、$-K u(L, t)$ です。

    輪の質量は0なので、力の合計は0でなければなりません（0でない力が残ると、加速度が限りなく大きくなります）。
    $ -S (partial u) / (partial x) (L, t) - K u(L, t) = 0 $
    ばねの項を右辺に移すと、問題文の式になります。

    両辺を $K$ で割って $K -> infinity$ とすると、左辺が0になるので $u(L, t) = 0$、つまり固定端です。もとの式で $K -> 0$ とすると、右辺が0になるので $(partial u \/ partial x)(L, t) = 0$、つまり自由端です。
    #kotae[輪にはたらく力の合計が0であることから、条件の式が出る。$K -> infinity$ で固定端（$u = 0$）、$K -> 0$ で自由端（$partial u \/ partial x = 0$）。]

    #strong[(2)]　$u = A sin k x cos(omega t - phi)$ を $x$ で偏微分すると、$A k cos k x cos(omega t - phi)$ です。(1) の条件に入れて、両辺に共通の $A cos(omega t - phi)$ を約すと
    $ -S k cos k L = K sin k L $
    となります。$cos k L = 0$ だとすると $sin k L$ も0でなければなりませんが、$sin$ と $cos$ が同時に0になることはありません。だから $cos k L$ は0でなく、両辺を $K cos k L$ で割れるので、$tan k L = -(S \/ K) k$ が得られます。

    $y = k L$ とおくと、右辺は $-(S \/ (K L)) y$ なので、$S \/ (K L) = 1$ なら条件は $tan y = -y$ です。2つのグラフを重ねると、図2のようになります。

    #zu([2], fig-tan, [$tan y$（青の実線）と $-y$（橙の破線）。赤い点が交点で、色をつけた区間 $(n - 1 \/ 2) pi < y < n pi$ に1つずつある。])

    右辺の $-y$ は、$y > 0$ ではいつも負です。左辺の $tan y$ が負になるのは、図2で色をつけた区間、つまり $(n - 1 \/ 2) pi < y < n pi$ の中だけです。だから、解はこの区間の中にしかありません。

    1つの区間の中では、$tan y$ は、限りなく大きな負の値から0まで増えていきます。一方、$-y$ は減っていきます。左の端では $tan y$ のほうが下に、右の端では $tan y = 0$ のほうが上にあるので、2つは区間の中で1回だけ交わります。直線の傾きが $-S \/ (K L)$ に変わっても、負である限り、同じことが言えます。

    図2から、1つ目の交点は $y approx 2.0$ です。固定端なら $pi approx 3.1$、自由端なら $pi \/ 2 approx 1.6$ なので、そのあいだにあります。
    #kotae[$n$ 番目の解は、自由端の値 $(n - 1 \/ 2) pi$ と固定端の値 $n pi$ のあいだに1つずつ。$S \/ (K L) = 1$ なら、1つ目は $k L approx 2.0$。]

    #strong[(3)]　$n$ 番目の解は $n pi$ より少し小さいので、$k_n L = n pi - delta$（$0 < delta < pi \/ 2$）とおきます。$tan(n pi - delta) = -tan delta$ なので、(2) の条件は
    $ tan delta = (k_n S) / K $
    となります。右辺は1よりずっと小さいので $delta$ も小さく、$tan delta approx delta$ です。$delta approx k_n S \/ K$ を $k_n L = n pi - delta$ に入れて、$k_n$ の項を左辺に集めると
    $ k_n (L + S / K) approx n pi, quad k_n approx (n pi) / (L + S \/ K) $
    です。両端を固定した長さ $L$ の弦の波数は $n pi \/ L$ でした。だから、ばねで留めた弦は、#strong[長さが $S \/ K$ だけ長い、両端固定の弦]と同じように振動します。固定端が、実際の端より $S \/ K$ 先にあるように見えるのです。

    接線についても調べます。右端での傾きは、(1) の条件から $partial u \/ partial x = -(K \/ S) u(L, t)$ です。右端から先へ $X$ だけのばした接線の高さは
    $ u(L, t) - K / S u(L, t) X $
    なので、これが0になるのは $X = S \/ K$ です（図3）。弦の形が節の近くではほぼ直線なので、端の弦をまっすぐのばした先が、見かけの固定端になります。

    #zu([3], fig-tangent, [$n = 1$ の基準振動の形（青。$S \/ (K L) = 0.15$ の場合）と、右端での接線（橙の破線）。接線は、右端から $S \/ K$ 先で0になる。青の点線は、弦の $sin$ の形をそのままのばしたもので、ほとんど同じ場所で0になる。])
    #kotae[長さが $S \/ K$ だけ長い、両端固定の弦と同じ波数になる。右端での接線は、右端から $S \/ K$ 先で $u = 0$ になる。]

    #strong[(4)]　長さがのびたように見える分は、次のとおりです。
    $ S / K = 60 / (6.0 times 10^3) = 0.010 "m" $
    基本振動では $k_1 S \/ K approx pi times 0.010 \/ 0.65 approx 0.05$ です。1よりずっと小さいので、(3) の近似が使えます。両端を固定した弦の基本振動の振動数は $v \/ (2 L)$ なので、$L$ を 0.64~m から 0.65~m に置きかえて比べます。
    $ 320 / (2 times 0.64) = 250 "Hz", quad 320 / (2 times 0.65) approx 246.2 "Hz" $
    #kotae[約 3.8 Hz 低くなる（250 Hz から約 246 Hz へ）。]
  ]
  #verify(
    unit: [$S \/ K$ は、N を N/m で割るので m で、長さとして $L$ に足せます。$tan$ の中の $k L$ も、右辺の $(S \/ K) k$ も、単位がありません。],
    limit: [$K -> infinity$ では $S \/ K -> 0$ で、$k_n = n pi \/ L$（両端固定）に戻ります。$K -> 0$ では、$tan k L$ が限りなく大きな負の値になるので、$k_n$ は $(n - 1 \/ 2) pi \/ L$（右端が自由端）に近づきます。],
    number: [(4) の値で、$tan y = -y \/ 64$ を細かく数値で解くと、$y approx 3.0933$ です。(3) の近似 $pi \/ (1 + 1 \/ 64) approx 3.0933$ と、この桁まで一致します。],
  )
  #pitfall[
    #slip([右端の条件を $S (partial u \/ partial x) = K u$ と、符号を逆にする], [弦が右上がりのとき、弦は輪を下へ引きます。ばねが輪を下へ引くとき（$u > 0$）につり合うには、弦は輪を上へ引く、つまり右下がりでなければなりません。], [長さが $S \/ K$ だけ短い弦と同じになり、(4) は $320 \/ (2 times 0.63) approx 254$~Hz と、250~Hz より高くなります。端を動けるようにゆるめたのに音が高くなるのは、もっともらしくありません。])
    #slip([(3) の近似を、大きい $n$ にもそのまま使う], [$k_n S \/ K$ は $n$ に比例して大きくなります。小さいと言えなくなると、$tan delta approx delta$ が成り立ちません。], [例として、(4) の弦の20番目の基準振動を考えると、$k_n S \/ K approx 0.97$ です。本当の振動数は約 4939~Hz で、近似の約 4923~Hz より 16~Hz 高くなります。$n = 1$ では差が 0.01~Hz もないので、気づけません。])
  ]
  #further[
    $n$ の大きい基準振動ほど、振動数は基本振動の $n$ 倍より少しずつ高くなります。端が少し動くだけで、「振動数は基本振動の整数倍」という並びがくずれるのです。量子力学の有限の深さの井戸でも、波が井戸の外まで少しはみ出すので、エネルギーは、少し広い井戸の値に近くなります（第39巻第3節「有限の深さの井戸」）。
  ]
]
