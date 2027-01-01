#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：1/I（q = 0 の値を1）と q²（10^14 /m² を単位）。点 (0, 1.00)、(1, 1.25)、(4, 2.00)、直線 1 + 0.25 q²。横軸を左へのばすと q² = −4（= −1/ξ²、ξ = 50 nm）
#let fig-oz = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.6 * sx, 0), (5.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q^2$（$10^14 space "m"^(-2)$）])
  content((0, 2.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$1 \/ I$（$q = 0$ で1）])
  for (k, t) in ((-4, [$-4$]), (1, [$1$]), (2, [$2$]), (3, [$3$]), (4, [$4$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  for (k, t) in ((1, [$1$]), (2, [$2$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.14, k * sy + 0.1), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((-4 * sx, 0), (0, sy), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line((0, sy), (4.8 * sx, 2.2 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  for (x, y) in ((0, 1.0), (1, 1.25), (4, 2.0)) { circle((x * sx, y * sy), radius: 0.08, fill: c.red, stroke: none) }
  circle((-4 * sx, 0), radius: 0.07, fill: white, stroke: 1pt + c.blue)
  content((-3.9 * sx, 0.5 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$q^2 = -1 \/ xi^2$])
  arr((-3.95 * sx, 0.47 * sy), (-3.99 * sx, 0.09), color: c.blue, w: 0.5pt, s: 0.3)
})

#solution([10], level: "hyojun", title: [散らばる光の向きから、相関長を測る], aim: [相関関数の積分を、向きを表す $q$ の関数として計算すること。直線になる組み合わせでデータを描き、切片と傾きから相関長を読むこと。], fuda: "37-10, 5-7", back: [第10節の相関関数と相関長、臨界点で液体がにごる理由、第5巻第7節の球座標の体積要素])[
  #plan[
    $G(r)$ は向きによらないので、先に角について積分します。残る $r$ の積分は、問題文の式で計算できます。結果の逆数をとると $q^2$ の1次式なので、$q^2$ に対して $1 \/ I$ を描けば直線になり、切片と傾きの比から $xi$ が出ます。

    (3) では、$1 \/ xi^2$ と $q^2$ のどちらが大きいかで、$k$ のべきが変わります。
  ]
  #solve[
    #strong[(1)]　$bold(q)$ と $bold(r)$ のなす角を $theta'$ とすると、$bold(q) dot bold(r) = q r cos theta'$ で、$dif V = 2 pi r^2 sin theta' dif r dif theta'$ です（まわりの角の積分で $2 pi$ が出ます）。まず、$u = cos theta'$ とおいて角の積分をします。
    $ integral_0^pi cos (q r cos theta') sin theta' dif theta' = integral_(-1)^1 cos (q r u) dif u = (2 sin (q r)) / (q r) $
    これに $2 pi r^2 G(r) = 2 pi A r ee^(-r \/ xi)$ をかけて、$r$ で積分します。$r$ が約されて
    $ integral G(r) cos (bold(q) dot bold(r)) dif V = (4 pi A) / q integral_0^infinity ee^(-r \/ xi) sin (q r) dif r = (4 pi A) / (q^2 + 1 \/ xi^2) $
    です。$q -> 0$ では $4 pi A xi^2$ で、$xi$ の2乗に比例します。これは、相関関数を全空間で足したものなので、圧縮率に比例します。臨界点に近づくほど、正面の近くに散らばる光が強くなります。
    #kotae[$4 pi A \/ (q^2 + 1 \/ xi^2)$。$q -> 0$ では $4 pi A xi^2$ で、$xi$ の2乗に比例。]

    #strong[(2)]　同じ色の光なので、$k^4$ は一定です。(1) の結果の逆数をとると
    $ 1 / I prop q^2 + 1 / xi^2 = 1 / xi^2 (1 + xi^2 q^2) $
    です。$q = 0$ の値を1とすると、$1 \/ I = 1 + xi^2 q^2$ で、$q^2$ に対して切片1、傾き $xi^2$ の直線です。

    $q^2$ は 0、$1.0 times 10^14$、$4.0 times 10^14$~/m² です。3つの点は1本の直線に乗り（図2）、傾きは、どの2点からも
    $ xi^2 = (1.25 - 1.00) / (1.0 times 10^14) space "m"^2 = 2.5 times 10^(-15) space "m"^2 $
    です。平方根をとって、$xi = 5.0 times 10^(-8)$~m、つまり 50 nm です。
    #kotae[図2の直線。$xi = 5.0 times 10^(-8)$~m（50 nm）。]
    #zu([2], fig-oz, [$1 \/ I$ と $q^2$ のグラフ。直線の傾きと切片の比が $xi^2$ になる。左へのばすと（破線）、$q^2 = -1 \/ xi^2$ で横軸と交わる。])

    #strong[(3)]　(a) $q$ は大きくても $2 k$ なので、$xi$ が波長よりずっと短ければ、$q xi << 1$ です。$q^2$ は $1 \/ xi^2$ にくらべて無視でき、積分は $4 pi A xi^2$ で、色にも向きにもよりません。強さの色による違いは $k^4$ だけなので、比は $1.556^4 approx 5.9$ です。青が6倍近く強く散らばります。

    (b) $q xi >> 1$ では、$1 \/ xi^2$ のほうが無視でき、積分は $4 pi A \/ q^2$ です。同じ角では $q = 2 k sin (theta \/ 2)$ が $k$ に比例するので
    $ I prop k^4 / q^2 = k^2 / (4 sin^2 (theta \/ 2)) $
    です。比は $1.556^2 approx 2.4$ に縮まります。

    空では、散らばりのもとになる密度のゆらぎが、波長よりずっと短い範囲でしかつながっていません。だから (a) の場合に当たり、青が目立ちます。臨界点の液体では、相関長が波長ほどまでのびて、青と赤の差が小さくなります。そのうえ、散らばる光がとても強いので、液体の中で何度も散らばり、どの色もまざって、乳白色に見えます。

    向きについては、(b) の式の分母 $sin^2 (theta \/ 2)$ が、$theta$ の小さい前の向きで小さくなります。だから、前に多く散らばります。後ろの向きでは、離れた点からの波の道のりの差が波長ほどになり、打ち消し合うからです。
    #kotae[(a) 約 5.9、(b) 約 2.4。$xi$ がのびると、色による差が $k^4$ から $k^2$ に弱まるので、白っぽく見える。(b) では前に多く散らばる。]
  ]
  #verify(
    unit: [$q$ も $1 \/ xi$ も 1/m なので、$q^2 + 1 \/ xi^2$ の足し算ができます。$xi^2 q^2$ は単位のない数です。],
    limit: [$xi -> infinity$（$T_upright(c)$ ちょうど）では、(1) の積分は $4 pi A \/ q^2$ です。$q -> 0$ で限りなく大きくなり、臨界点で圧縮率が発散することと合います。],
    number: [(2) の $xi$ で、液体の中での波長が 500 nm の光なら、真後ろ（$theta = 180 degree$）で $q = 2 k approx 2.5 times 10^7$~/m、$q^2 xi^2 approx 1.6$ です。強さは $1 \/ (1 + 1.6) approx 0.4$ 倍で、正面の近くの4割ほどです。向きによる差は、十分に測れる大きさです。],
  )
  #pitfall[
    #slip([(2) で、横に $q$ をとって直線を引く], [$1 \/ I$ は $q^2$ の1次式で、$q$ に対しては放物線です。], [3つの点の傾きが、$q$ に対しては 0.25 と 0.75（$1.0 times 10^7$~/m あたり）とそろいません。直線にならないので、とり方を直します。])
    #slip([(2) で、傾き $2.5 times 10^(-15)$ をそのまま $xi$ とする], [傾きは $xi^2$ で、単位は m² です。], [$2.5 times 10^(-15)$~m は原子核の大きさほどで、液体の相関長にはなりません。])
    #slip([(3) (b) で、$q$ を青と赤で同じとして、比を $k^4$ のままにする], [同じなのは角 $theta$ です。$q$ は $k$ に比例するので、色で違います。], [比は (a) と同じ 5.9 になり、臨界点の液体も空のように青いことになります。])
  ]
  #further[
    向きごとの強さから、もののつながり方の長さを読む方法は、光より波長の短い波にも使えます。原子の並び方を調べる方法は、第52巻第3節「X線回折」で扱います。
  ]
]
