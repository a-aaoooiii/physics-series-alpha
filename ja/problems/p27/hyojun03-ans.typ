#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：鎖の形 X = J_0(α √(x/L))。縦が高さ x/L、横がずれ。点は表の値
#let j0(s) = { let t = 1.0; let a = 0.0; for k in range(40) { a += t; t = -t * s * s / (4 * (k + 1) * (k + 1)) }; a }
#let shape(al, pts, col, ttl) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let H = 3.4
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.62 * sx, H), (0.62 * sx, H), stroke: 1pt + c.ink)
  line((0, 0), (0, H), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-0.6 * sx, 0), (1.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$X$])
  for (k, tx) in ((0, [$0$]), (0.5, [$0.5$]), (1, [$1$])) {
    line((-0.75 * sx - 0.05, k * H), (-0.75 * sx + 0.05, k * H), stroke: st)
    content((-0.75 * sx - 0.1, k * H), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.75 * sx, 0), (-0.75 * sx, H), stroke: st)
  content((-0.75 * sx, H + 0.24), anchor: "south", lab(size: 8pt, fill: c.sub)[$x \/ L$])
  for (k, tx) in ((0, [$0$]), (1, [$1$])) { line((k * sx, -0.05), (k * sx, 0.05), stroke: st); content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, tx)) }
  curve(q => (j0(al * q) * sx, q * q * H), 0, 1, n: 100, stroke: 1.5pt + col)
  for s in pts { circle((j0(s) * sx, s * s / (al * al) * H), radius: 0.055, fill: white, stroke: 1pt + col) }
  content((0.72 * sx, 0.82 * H), lab(size: 8.5pt, fill: col, ttl))
  if al > 3 {
    let h0 = (2.405 / al) * (2.405 / al)
    circle((0, h0 * H), radius: 0.07, fill: c.red, stroke: none)
    content((0.42 * sx, h0 * H + 0.25), anchor: "west", lab(size: 8pt, fill: c.red)[動かない点（0.19）])
    line((0.09, h0 * H + 0.03), (0.41 * sx, h0 * H + 0.24), stroke: (paint: c.red, thickness: 0.4pt))
  }
})
#let fig-shapes = grid(columns: (auto, auto), column-gutter: 26pt, align: center + bottom,
  shape(2.405, (0, 1, 2, 2.405), c.blue, [$n = 1$]), shape(5.520, (0, 1, 2, 3, 3.832, 5, 5.520), c.orange, [$n = 2$]))

#solution([3], level: "hyojun", title: [つり下げた鎖のゆれ], aim: [係数が場所で変わる弦の式を立て、変数を取りかえて知っている方程式に直すこと。変数を取りかえると、直交の重みがどう変わるかを追うこと。], fuda: "27-2, 27-3, 11-2", back: [第2節の $p = 0$ の端、第3節の0次のベッセル関数と重み $r$ の直交性、第11巻第2節の弦の運動方程式])[
  #plan[
    弦の運動方程式と同じく、短い部分の両端にはたらく張力の、横の成分の差をとります。違うのは、張力が高さで変わることです。そのため、張力も微分の中に入ります。下の端では張力が0になるので、端の条件は「有限」だけです。$X$ の式は、変数 $s$ に取りかえるとベッセルの方程式になります。微分を1つずつ取りかえていきます。
  ]
  #solve[
    #strong[(1)]　高さ $x$ の点の張力は、それより下にある鎖の重さ $rho g x$ を支えています（ずれが小さいので、上下の動きは無視できます）。短い部分は、上の端で上の鎖に、下の端で下の鎖に引かれます。横の成分は、傾き $partial u \/ partial x$ が小さいので、（張力）×（傾き）です。

    部分の質量は $rho Delta x$ なので、横の運動方程式は次のようになります。
    $ rho Delta x (partial^2 u) / (partial t^2) = [rho g x (partial u) / (partial x)]_(x + Delta x) - [rho g x (partial u) / (partial x)]_x $
    両辺を $Delta x$ で割って $Delta x -> 0$ とすると、右辺は $rho g x partial u \/ partial x$ の $x$ での微分になり、問題文の式が出ます。

    $u = X cos omega t$ を入れると、左辺は $-rho omega^2 X cos omega t$ です。両辺を $rho g cos omega t$ で割って整理します。
    $ (x X')' + omega^2 / g X = 0 $
    $p = x$、$w = 1$、$lambda = omega^2 \/ g$ です。下の端 $x = 0$ では $p = 0$（張力が0）なので、$X$ が有限で $x X'$ が0に近づけば、端の項は消えます。だから、課す条件は「$X$ が有限」だけです。上の端では $X(L) = 0$ です。
    #kotae[$(x X')' + (omega^2 \/ g) X = 0$（$p = x$、$w = 1$、$lambda = omega^2 \/ g$）。下の端では、有限であることだけ。]

    #strong[(2)]　$s = 2 omega sqrt(x \/ g)$ から、$x = g s^2 \/ (4 omega^2)$ です。両辺を $s$ で微分すると $dif x \/ upright(d) s = g s \/ (2 omega^2)$ なので、$x$ での微分は、$s$ での微分に $2 omega^2 \/ (g s)$ をかけたものです。まず、$x X'$ を取りかえます。
    $ x (dif X) / (dif x) = (g s^2) / (4 omega^2) dot (2 omega^2) / (g s) (dif X) / (dif s) = s / 2 (dif X) / (dif s) $
    これを、もう1回 $x$ で微分します。
    $ (dif) / (dif x) (x (dif X) / (dif x)) = (2 omega^2) / (g s) (dif) / (dif s) (s / 2 (dif X) / (dif s)) = omega^2 / (g s) (dif) / (dif s) (s (dif X) / (dif s)) $
    (1) の式に入れて、両辺に $g s^2 \/ omega^2$ をかけます。
    $ s (dif) / (dif s) (s (dif X) / (dif s)) + s^2 X = s^2 (dif^2 X) / (dif s^2) + s (dif X) / (dif s) + s^2 X = 0 $
    これは、0次のベッセルの方程式です。下の端 $s = 0$ で有限な解は $J_0 (s)$ です。大きさを、下の端で1になるように選ぶと、$X = J_0 (2 omega sqrt(x \/ g))$ です。

    上の端 $x = L$ で0になるには、$2 omega sqrt(L \/ g) = alpha_(0 n)$ でなければなりません。これを $omega$ について解きます。
    $ omega_n = alpha_(0 n) / 2 sqrt(g / L), quad omega_1 approx 1.20 sqrt(g / L) $
    $L = 1.0$~m では $omega_1 = 1.2025 times 3.13 approx 3.76$~rad/s で、周期は約 1.67~s です。

    棒の 1.64~s とは2%しか違いません。どちらも、質量が長さにそって一様に広がっていて、(3) で見るように、ゆれる形も近いからです。糸の先のおもりは、質量がすべて支点からいちばん遠いところにあるので、2.01~s と、もっとゆっくりゆれます。
    #kotae[$omega_n = (alpha_(0 n) \/ 2) sqrt(g \/ L)$。$L = 1.0$~m で周期は約 1.67~s。棒とほぼ同じで、糸の振り子より短い。]

    #strong[(3)]　$n$ 番目の形は、$s = alpha_(0 n) sqrt(x \/ L)$ とおいた $J_0 (s)$ です。表の $s$ ごとに、高さ $x \/ L = (s \/ alpha_(0 n))^2$ を計算して点を打ちます。$n = 1$ では $x \/ L = 0.173 s^2$、$n = 2$ では $x \/ L = 0.0328 s^2$ です。
    #align(center, table(
      columns: 9, align: center + horizon, inset: (x: 5.5pt, y: 5pt), stroke: 0.5pt + c.line,
      [$s$], [$0$], [$1$], [$2$], [$2.405$], [$3$], [$3.832$], [$5$], [$5.520$],
      [ずれ $X$], [$1$], [$0.765$], [$0.224$], [$0$], [$-0.260$], [$-0.403$], [$-0.178$], [$0$],
      [$x \/ L$（$n = 1$）], [$0$], [$0.17$], [$0.69$], [$1$], [], [], [], [],
      [$x \/ L$（$n = 2$）], [$0$], [$0.03$], [$0.13$], [$0.19$], [$0.30$], [$0.48$], [$0.82$], [$1$],
    ))
    点をなめらかに結ぶと、図2 のようになります。$n = 1$ は、棒のゆれに近い形です。$n = 2$ では、下の5分の1ほどが、上と逆の向きに大きく振れます。動かない点は $J_0$ の最初の零点で、高さは次のとおりです。
    $ x / L = (2.405 / 5.520)^2 approx 0.19 $
    #kotae[図2。$n = 2$ の動かない点は、下の端から $0.19 L$ の高さ。]

    #zu([2], fig-shapes, [鎖の形 $J_0 (alpha_(0 n) sqrt(x \/ L))$。白い点は表の値から打った点。張力が一定の弦なら、$n = 2$ の動かない点は下から $L \/ 3$ の高さになる。鎖では、下のほうほど張力が小さく、波が遅いので、動かない点はもっと下に寄る。])

    #strong[(4)]　(1) で $w = 1$ だったので、違う $n$、$n'$ の形は、重み1で直交します。
    $ integral_0^L J_0 (alpha_(0 n) sqrt(x \/ L)) thin J_0 (alpha_(0 n') sqrt(x \/ L)) dif x = 0 $
    $x \/ L = xi^2$ とおくと、$sqrt(x \/ L) = xi$、$dif x = 2 L xi dif xi$ です。積分の範囲は、0から1までになります。
    $ 2 L integral_0^1 J_0 (alpha_(0 n) xi) thin J_0 (alpha_(0 n') xi) thin xi dif xi = 0 $
    $2 L$ で割ると、半径1の円い膜の形の、重み $xi$ をつけた直交性そのものです。

    重み $xi$ は、変数を取りかえたときの $dif x = 2 L xi dif xi$ から出てきました。円い膜では、半径 $xi$ の円の面積が $pi xi^2$ で、細い輪の面積 $2 pi xi dif xi$ が重みになります。鎖の高さ $x = L xi^2$ は、この円の面積と同じ役をしています。鎖を下から $x$ まで測ることが、膜では、中心から面積を測ることに当たるのです。
    #kotae[重み1で直交する。$dif x = 2 L xi dif xi$ なので、変数を $xi$ にすると重みが $xi$ に変わり、膜の直交性と同じ式になる。]
  ]
  #verify(
    unit: [$sqrt(x \/ g)$ は m を m/s² で割った平方根で、s です。$s = 2 omega sqrt(x \/ g)$ には単位がないので、$J_0$ の中に入れられます。$lambda = omega^2 \/ g$ は 1/m で、$(x X')'$ の 1/m と合います。],
    limit: [下の端の近くでは $J_0 (s) approx 1 - s^2 \/ 4 = 1 - omega^2 x \/ g$ なので、$x = 0$ で $g X' = -omega^2 X$ です。左辺は $g$ と鎖の傾きの積で、右辺は先の部分の加速度です。振り子のおもりが、糸の傾きに比例した $g times$（傾き）の加速度で引き戻されるのと同じです。],
    number: [まっすぐな棒の形 $1 - x \/ L$ と比べると、高さ $0.17 L$ で $0.83$（鎖は $0.765$）、高さ $0.69 L$ で $0.31$（鎖は $0.224$）です。形が近いので、周期も近くなります。],
  )
  #pitfall[
    #slip([張力をどこでも $rho g L$ として、ふつうの弦の式を使う], [張力は、その点より下の重さです。下の端では0です。], [下が自由端、上が固定端の弦なら $omega_1 = (pi \/ 2) sqrt(g \/ L)$ で、周期は約 1.28~s です。やわらかい鎖が、棒（1.64~s）よりずっと速くゆれることになります。])
    #slip([張力を微分の外に出して、$rho partial^2 u \/ partial t^2 = rho g x partial^2 u \/ partial x^2$ とする], [張力も高さで変わるので、$rho g partial u \/ partial x$ の項が落ちています。], [下の端でも傾きが有限な解は $sqrt(x) J_1 (2 omega sqrt(x \/ g))$ になり、下の端 $x = 0$ がまったく動かない、おかしなゆれになります。])
    #slip([動かない点の高さを $2.405 \/ 5.520 approx 0.44$ とする], [$s$ は $x$ ではなく $sqrt(x)$ に比例します。], [表の $s = 3$ の点は、$n = 2$ では高さ $0.30$ にあり、ずれはもう負です。0になる点は、それより下のはずです。])
  ]
  #further[
    鎖の先に質量 $M$ のおもりをつけると、張力は $(M + rho x) g$ になり、下の端でも0になりません。すると、下の端の条件は「有限」では足りず、おもりの運動方程式になります。$M$ が鎖の質量よりずっと大きければ、軽い糸の振り子（$omega = sqrt(g \/ L)$）に近づきます。
  ]
]
