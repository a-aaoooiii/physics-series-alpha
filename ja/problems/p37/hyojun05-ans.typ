#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：そろい始める温度と J'/J。橙＝(2) の式 J'/J = (τ/4) e^(−2/τ)（τ = k_BT_c/J）。灰の破線＝全部を平均場近似で扱った τ = 2 + 4J'/J
#let fig-tc = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 150.0
  let sy = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0.0465 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.0465 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$J' \/ J$])
  content((0, 2.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$k_upright(B) T_upright(c) \/ J$])
  for (k, t) in ((0.01, [$0.01$]), (0.02, [$0.02$]), (0.03, [$0.03$]), (0.04, [$0.04$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.5, [$0.5$]), (1, [$1$]), (1.5, [$1.5$]), (2, [$2$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  curve(q => (q * sx, (2 + 4 * q) * sy), 0, 0.044, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  content((0.022 * sx, 1.93 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[鎖の中まで平均場近似で扱ったとき])
  curve(u => (u / 4 * calc.exp(-2 / u) * sx, u * sy), 0.02, 1.07, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  for (x, y) in ((0.01005, 0.70), (0.001027, 0.43)) { circle((x * sx, y * sy), radius: 0.07, fill: c.red, stroke: none) }
  content((0.0112 * sx, 0.66 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[$J' = 0.010 J$ で $0.70$])
  content((0.0026 * sx, 0.36 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[$J' = 0.0010 J$ で $0.43$])
})

#solution([5], level: "hyojun", title: [1% のつながりで、鎖の束はそろうか], aim: [厳密に解ける部分と近似で扱う部分を分けて、1つの自己無撞着方程式にまとめること。解けない式を逆から読んで、見積もりに使うこと。], fuda: "37-4, 37-5, 37-9, 37-10", back: [第4節の磁化と相関の長さ、第5節の自己無撞着方程式、第9節の臨界指数の表、第10節の普遍性])[
  #plan[
    隣の鎖の向きを平均 $m$ で置きかえると、1本の鎖にとっては、磁場が $z' J' m$ だけ強くなったのと同じです。だから、厳密な式の $h$ を置きかえるだけで、自己無撞着方程式ができます。そろい始める温度は、$m$ が小さいときの曲線の傾きが1になるところです。

    出てくる式は $T_upright(c)$ について解けませんが、$T_upright(c)$ を先に決めれば $J'$ が求まります。
  ]
  #solve[
    #strong[(1)]　1つの磁気モーメント $sigma$ は、隣の鎖の $z'$ 個の磁気モーメントから、$-J' sigma$ ×（$z'$ 個の向きの和）というエネルギーを受けます。その和を平均 $z' m$ で置きかえると、$-(z' J' m) sigma$ です。これは、磁場の項 $-h sigma$ と同じ形なので、鎖が感じる磁場は $h + z' J' m$ です。これを厳密な式の $h$ に入れると、次の式になります。
    $ m = (sinh beta (h + z' J' m)) / sqrt(sinh^2 beta (h + z' J' m) + ee^(-4 beta J)) $
    #kotae[上の式。厳密な式の $h$ を、$h + z' J' m$ に置きかえたもの。]

    #strong[(2)]　$h = 0$ とし、$m$ が小さいときの右辺を調べます。$sinh x approx x$ で、根号の中では $sinh^2$ が $ee^(-4 beta J)$ にくらべて無視できるので
    $ "右辺" approx (beta z' J' m) / ee^(-2 beta J) = beta z' J' ee^(2 beta J) m $
    です。右辺の曲線は、原点で傾きがいちばん大きく、$m$ が大きくなると1に頭打ちします。だから、傾きが1をこえたときに、直線 $y = m$ と原点以外でも交わります。傾きが1になる温度が $T_upright(c)$ です。
    $ k_upright(B) T_upright(c) = z' J' ee^(2 J \/ (k_upright(B) T_upright(c))) $
    $T_upright(c)$ が両辺にあるので、$J'$ について解いて、逆から読みます。
    $ J' = (k_upright(B) T_upright(c)) / z' ee^(-2 J \/ (k_upright(B) T_upright(c))) $
    $k_upright(B) T_upright(c)$ が $0.70 J$ のときと $0.43 J$ のときの値は、順に次のとおりです。
    $ J' = 0.70 / 4 times 0.0574 J approx 0.010 J, quad J' = 0.43 / 4 times 0.00955 J approx 0.0010 J $
    $J'$ を10分の1にしても、$T_upright(c)$ は $0.43 \/ 0.70 approx 0.61$ 倍、つまり6割ほどにしか下がりません（図2）。
    #kotae[$k_upright(B) T_upright(c) = z' J' ee^(2 J \/ (k_upright(B) T_upright(c)))$。$J' approx 0.010 J$ と $0.0010 J$。10分の1で約 0.6 倍。]
    #zu([2], fig-tc, [そろい始める温度と、鎖どうしのつながりの強さ（橙）。左の端で急に立ち上がるので、1% のつながりでも、$k_upright(B) T_upright(c)$ は $J$ の7割になる。])

    #strong[(3)]　$ee^(2 J \/ (k_upright(B) T)) approx 2 xi$ を (2) の式に入れると
    $ k_upright(B) T_upright(c) approx 2 xi z' J' $
    です。$xi$ は $T_upright(c)$ での値です。$0.70 J$ では $2 xi approx 1 \/ 0.0574 approx 17$ です。

    鎖の中では、長さ $xi$ ほどの距離まで、向きがそろっています。1つの磁気モーメントから見ると、両側に $xi$ ずつ、合わせて $2 xi$ 個ほどが、いっしょに向きを変えます。隣の鎖は、この区間の全体に、同じ向きの力をかけます。1個ずつの $J'$ は弱くても、$2 xi$ 個分が足し合わさるので、区間が1つの大きな磁気モーメントとしてふるまい、熱のゆらぎに勝てるのです。

    $J'$ を小さくすると $T_upright(c)$ は下がりますが、下がると $xi$ が急にのびて、弱くなった分を大きく取り返します。だから、$T_upright(c)$ はゆっくりとしか下がりません。それでも $J' -> 0$ では、右辺は、どの $T > 0$ でも0に近づくので、$T_upright(c) -> 0$ です。鎖だけでは $T > 0$ でそろわないという、1次元の結果にもどります。
    #kotae[$k_upright(B) T_upright(c) approx 2 xi z' J'$。そろった $2 xi$ 個ほどの区間に、隣の鎖からの影響が足し合わさるから。$J' -> 0$ で $T_upright(c) -> 0$。]

    #strong[(4)]　$T_upright(c)$ に近づくと、相関長は、鎖にそった向きだけでなく、鎖に垂直な向きにも限りなくのびます。ごく近くでは、鎖どうしの間隔よりずっと長くなり、結晶は、向きによって強さの違う、3次元のかたまりに見えます。

    臨界指数は、空間の次元、秩序変数の成分の数、相互作用の届く範囲で決まり、$J$ や $J'$ の大きさにはよりません。この結晶は3次元で、向きは $plus.minus$ の1成分、相互作用は隣どうしだけです。だから、3次元イジング模型の 0.326 に近いと予想されます。$1 \/ 2$ は、鎖どうしのゆらぎを平均で置きかえた近似の値です。
    #kotae[3次元イジング模型の 0.326。$T_upright(c)$ のごく近くでは、相関長が鎖の間隔よりずっと長くなり、3次元・1成分の磁石としてふるまうから。]
  ]
  #verify(
    unit: [$z' J'$、$J$、$k_upright(B) T_upright(c)$ はどれもエネルギーで、指数 $2 J \/ (k_upright(B) T_upright(c))$ は単位のない数です。],
    limit: [$J = 0$（鎖の中のつながりもない）とすると、$k_upright(B) T_upright(c) = z' J'$ です。隣が $z'$ 個のときの、ふつうの平均場近似の結果にもどります。],
    number: [$0.70 J$ で、$xi = -1 \/ ln tanh (J \/ (k_upright(B) T))$ をそのまま計算すると 8.7 で、$2 xi$ は 17.4 です。低温の近似 $1 \/ 0.0574 = 17.4$ と合うので、(3) の近似はこの温度で十分です。],
  )
  #pitfall[
    #slip([鎖の中の隣も平均で置きかえ、$k_upright(B) T_upright(c) = 2 J + 4 J'$ とする], [平均場近似は、1次元の鎖でもそろうと予言してしまいます。鎖の中のゆらぎは、無視できません。], [$J' = 0.010 J$ で $2.04 J$ と、3倍ほど高くなります。$J' = 0$ でも $2 J$ が残り、鎖はそろわないという厳密な結果と合いません。])
    #slip([弱いつながりだから、$T_upright(c)$ は $z' J' \/ k_upright(B)$ の程度だとする], [鎖の中でそろった区間が、まとまって影響を受けることを見落としています。], [$J' = 0.010 J$ で $0.04 J$ と、$0.70 J$ の 6% ほどになります。その温度では $xi$ がとても長く、隣どうしを独立とみたことと食いちがいます。])
    #slip([(4) で、鎖でできているから1次元の指数、または、近似で出た $1 \/ 2$ と答える], [指数を決めるのは、相関長が届く範囲で見た次元です。], [$xi$ が鎖の間隔より短い、$T_upright(c)$ から離れた温度では、たしかに1次元の鎖のようにふるまいます。「ごく近く」という条件が、答えを変えます。])
  ]
  #further[
    $J'$ が小さいほど、3次元のふるまいが見える温度の範囲は、$T_upright(c)$ のまわりのせまいところに限られます。本物の磁石にも、鎖や層の形のものがあり、弱い横のつながりが、そろう温度を決めています。そろえる力 $J$ が何から生まれるかは、第54巻第2節「強磁性」で扱います。
  ]
]
