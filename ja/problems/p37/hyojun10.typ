#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の到達テスト8(3) は q = 0 に当たる、相関関数の全部の和が ξ² に比例することまで。確認問題10.2 は、相関長が光の波長に届く温度と、にごる理由。ここは向き（q）ごとの強さから相関長を測り、色による違いが臨界点の近くで弱まることを計算する。

// 図1：入射光（波数 k）と、角 θ の向きへ散らばる光（波数 k）
#let fig-sc = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-0.8, -0.8), (0.8, 0.8), fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((0, -0.92), anchor: "north", lab(size: 8pt, fill: c.blue)[臨界点の近くの液体])
  arr((-4.1, 0), (-0.95, 0), color: c.orange, w: 1.4pt)
  content((-2.6, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.orange)[入ってくる光（波数 $k$）])
  line((0, 0), (3.4, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  arr((0, 0), (2.9, 1.674), color: c.red, w: 1.4pt)
  content((2.98, 1.7), anchor: "west", lab(size: 8.5pt, fill: c.red)[散らばった光（波数 $k$）])
  line(..range(13).map(i => { let a = 30deg * i / 12; (1.45 * calc.cos(a), 1.45 * calc.sin(a)) }), stroke: 0.7pt + c.ink)
  content((1.6, 0.38), anchor: "west", lab(size: 8.5pt)[$theta$])
  content((3.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[正面])
})

#problem([10], level: "hyojun", title: [散らばる光の向きから、相関長を測る], fuda: "37-10, 5-7", time: [30分], types: ([作図], [説明]))[
  $T_upright(c)$ より上の、臨界点の近くの液体に光を当てます。液体の中での光の波数を $k$、散らばった向きと正面の向きのなす角を $theta$ とし（図1）、$q = 2 k sin (theta \/ 2)$ とおきます。離れた2点から来る波の重ね合わせから、散らばる光の強さは、密度のゆらぎの相関関数 $G(r)$ を使って
  $ I(q) prop k^4 integral G(r) cos (bold(q) dot bold(r)) dif V $
  となります（使ってよい。$bold(q)$ は大きさが $q$ のベクトルで、積分は全空間です。光の偏りによる違いは考えません）。遠くで弱まる相関関数として、$G(r) = A ee^(-r \/ xi) \/ r$（$A$ は定数、$xi$ は相関長）を使います。

  #zu([1], fig-sc, [臨界点の近くの液体による光の散乱。角 $theta$ の向きへ散らばる光の強さを測る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$bold(q)$ の向きを $z$ 軸とする球座標で、積分が $4 pi A \/ (q^2 + 1 \/ xi^2)$ となることを示しなさい。$q -> 0$ では、積分の値は $xi$ の何乗に比例しますか。$integral_0^infinity ee^(-r \/ xi) sin (q r) dif r = q \/ (q^2 + 1 \/ xi^2)$ は使ってかまいません。],
    [(2)　ある温度で、同じ色の光を使って測ると、$q = 0$、$1.0 times 10^7$、$2.0 times 10^7$~/m での $1 \/ I$ は、$q = 0$ の値を1として、1.00、1.25、2.00 でした（$q = 0$ の値は、小さい角の値からのばしたもの）。横に $q^2$、縦に $1 \/ I$ をとってグラフを描き、$xi$ を求めなさい。],
    [(3)　液体の中での波数 $k$ は、真空での波長に反比例するとします（屈折率の色による違いは無視します）。波長 450 nm の青い光と 700 nm の赤い光について、同じ角 $theta$ で散らばる強さの比（青÷赤）を、(a) $xi$ が波長よりずっと短いとき、(b) $q xi >> 1$ のとき、のそれぞれで求めなさい（$700 \/ 450 = 1.556$）。空が青く見えるのに、臨界点の液体が白っぽく見えるのはなぜですか。また、(b) では、前（$theta$ の小さい向き）と後ろのどちらに多く散らばりますか。],
  )
]
