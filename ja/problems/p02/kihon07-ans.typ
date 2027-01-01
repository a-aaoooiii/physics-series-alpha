#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：三角形 1, 3, 3+i を、原点のまわりに90°（iz）、続けて点2のまわりに90°（−z+2−2i）
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let p(x, y) = (x * s, y * s)
  let st = (paint: c.sub, thickness: 0.5pt)
  // 方眼
  for k in range(-2, 5) { line(p(k, -3.4), p(k, 3.4), stroke: (paint: c.line, thickness: 0.35pt)) }
  for k in range(-3, 4) { line(p(-2.3, k), p(4.3, k), stroke: (paint: c.line, thickness: 0.35pt)) }
  line(p(-2.4, 0), p(4.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(p(0, -3.5), p(0, 3.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(p(4.62, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content(p(0, 3.7), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  for (k, t) in ((-2, [$-2$]), (4, [$4$])) { content(p(k, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content(p(0.12, 1), anchor: "west", lab(size: 8pt, fill: c.sub)[$ii$])
  let tri(a, b, d, col, fil, dash) = {
    line(p(..a), p(..b), p(..d), close: true, fill: fil, stroke: (paint: col, thickness: 1.2pt, dash: dash))
    circle(p(..a), radius: 0.065, fill: col, stroke: none)
  }
  tri((1, 0), (3, 0), (3, 1), c.blue, c.blue-l, "solid")
  tri((0, 1), (0, 3), (-1, 3), c.green, c.green-l, "dashed")
  tri((1, -2), (-1, -2), (-1, -3), c.orange, c.orange-l, "solid")
  content(p(3.1, 0.55), anchor: "west", lab(fill: c.blue)[はじめ])
  content(p(0.14, 2.6), anchor: "west", box(fill: white, inset: 1.5pt, lab(fill: c.green)[1回目のあと]))
  content(p(0.62, -2.5), anchor: "west", box(fill: white, inset: 1.5pt, lab(fill: c.orange)[2回目のあと]))
  // 中心
  for (x, y) in ((0, 0), (2, 0)) { circle(p(x, y), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 1.1pt)) }
  circle(p(1, -1), radius: 0.085, fill: c.red, stroke: none)
  content(p(1.14, -1), anchor: "west", box(fill: white, inset: 1.5pt, lab(fill: c.red)[$1 - ii$（まとめた回転の中心）]))
  // 1回目・2回目の中心の名前
  content(p(-0.12, -0.12), anchor: "north-east", lab(size: 8pt)[$0$])
  content(p(2, -0.14), anchor: "north", lab(size: 8pt)[$2$])
})

#solution([7], level: "kihon", title: [回してから、また回す], aim: [回転を複素数の1次式で書き、続けて行う操作を式の代入で計算して、係数から結果の種類を読むこと。], fuda: "2-6", back: [第6節の、かけ算が回転になることと、平面の回転])[
  #plan[2回目の回転の式の $z$ に、1回目の結果をそのまま入れます。すると、2回回したあとの点は $z$ の1次式になります。1回の回転なら、動かない点（中心）があるはずなので、「回す前と後が同じ点」という式を解いて中心を探します。]
  #solve[
    #strong[(1)]　原点のまわりの $90 degree$ の回転では、$c = 0$、$w = ii$ なので、$z$ は $ii z$ に移ります。次は、この $ii z$ を、点 $2$ のまわりに $90 degree$ 回します。$2 + ii (z - 2)$ の $z$ のところに $ii z$ を入れると、次のようになります。
    $ 2 + ii (ii z - 2) = 2 + ii^2 z - 2 ii = -z + 2 - 2 ii $

    これが1回の回転なら、その中心 $c$ は、この操作で動きません。$c = -c + 2 - 2 ii$ を解くと、$2 c = 2 - 2 ii$ から $c = 1 - ii$ です。そこで、2回回したあとの点から $c$ を引いてみると
    $ (-z + 2 - 2 ii) - (1 - ii) = -z + 1 - ii = -(z - (1 - ii)) $
    です。$c$ からの矢印 $z - c$ が、$-1 = cos pi + ii sin pi$ 倍になっています。だから、点 $1 - ii$ のまわりの $180 degree$ の回転です。

    三角形の頂点は、1回目の回転 $ii z$ で、$1$、$3$、$3 + ii$ から $ii$、$3 ii$、$-1 + 3 ii$ に移ります。さらに $-z + 2 - 2 ii$ に $z = 1, 3, 3 + ii$ を入れると、2回目のあとの頂点は $1 - 2 ii$、$-1 - 2 ii$、$-1 - 3 ii$ です（図1）。
    #kotae[2回回したあとは $-z + 2 - 2 ii$。点 $1 - ii$ のまわりの $180 degree$ の回転と同じ。\ 三角形は図1。頂点は $ii$、$3 ii$、$-1 + 3 ii$、次に $1 - 2 ii$、$-1 - 2 ii$、$-1 - 3 ii$ へ動く。]

    #zu([1], fig-k07a, [はじめの三角形（青）、原点のまわりに $90 degree$ 回したもの（緑の破線）、続けて点 $2$ のまわりに $90 degree$ 回したもの（橙）。青を、赤い点 $1 - ii$ のまわりに $180 degree$ 回すと、橙に重なる。])

    #strong[(2)]　先に点 $2$ のまわりに回すと、$2 + ii (z - 2) = ii z + 2 - 2 ii$ です。これを原点のまわりに $90 degree$ 回すには、全体に $ii$ をかけます。
    $ ii (ii z + 2 - 2 ii) = -z + 2 ii - 2 ii^2 = -z + 2 + 2 ii $
    動かない点は、$c = -c + 2 + 2 ii$ から $c = 1 + ii$ です。$z$ の係数は $-1$ のままなので、やはり $180 degree$ の回転ですが、中心が実軸の反対側に変わりました。
    #kotae[$-z + 2 + 2 ii$ で、点 $1 + ii$ のまわりの $180 degree$ の回転。角は同じで、中心が変わる。]

    #strong[(3)]　2回目を $-90 degree$ にすると、$w = -ii$ なので
    $ 2 - ii (ii z - 2) = 2 - ii^2 z + 2 ii = z + 2 + 2 ii $
    です。どの点も $2 + 2 ii$ だけ動く、つまり、右へ2、上へ2の平行移動です。

    一般の場合を考えます。1回目の角を $theta_1$、2回目の角を $theta_2$ とし、それぞれの回転でかける絶対値1の数を $w_1$、$w_2$ とします。$c + w (z - c) = w z + (z "を含まない数")$ なので、2回続けると
    $ w_2 (w_1 z + "数") + "数" = W z + b, quad W = w_1 w_2 $
    の形になります。$b$ は、中心と角で決まる、$z$ を含まない複素数です。$W$ は、絶対値が1で、偏角が $theta_1 + theta_2$ の数です。

    角の和が $2 pi$ の整数倍なら $W = 1$ で、$z$ は $z + b$ に移ります。どの点も同じ $b$ だけ動くので、平行移動です。

    角の和が $2 pi$ の整数倍でなければ $W != 1$ です。動かない点の式 $c = W c + b$ は、$1 - W != 0$ なので、$c = b \/ (1 - W)$ と、ただ1つ解けます。$b = c - W c$ を $W z + b$ に入れると
    $ W z + b = W z + c - W c = c + W (z - c) $
    で、点 $c$ のまわりの、角 $theta_1 + theta_2$ の1回の回転です。
    #kotae[2回目を $-90 degree$ にすると $z + 2 + 2 ii$ で、平行移動。\ 2回続けると、$z$ の係数 $W$ の偏角は角の和。$W = 1$ なら平行移動、$W != 1$ なら動かない点 $b \/ (1 - W)$ のまわりの1回の回転。]
  ]
  #verify(
    number: [(1) の操作で、点 $0$ を追います。原点のまわりの回転では動かず、点 $2$ のまわりに $90 degree$ 回すと $2 + ii (0 - 2) = 2 - 2 ii$ です。これは $-z + 2 - 2 ii$ に $z = 0$ を入れた値です。$180 degree$ の回転では、中心は動く前と後のまん中にあるはずで、$0$ と $2 - 2 ii$ のまん中は、たしかに $1 - ii$ です。],
    limit: [2つの中心が同じなら、角を足した1回の回転になるはずです。点 $2$ を原点に近づけると、(1) の式の $2 - 2 ii$ にあたる数も0に近づき、$-z$、つまり原点のまわりの $180 degree$ の回転になります。],
  )
  #pitfall[
    #slip([2回目の回転を、$ii$ をかけてから中心 $2$ を足して、$ii (ii z) + 2 = -z + 2$ とする], [回すのは、中心 $2$ からの矢印 $ii z - 2$ です。], [この誤りでは、2回目だけの式は $ii z + 2$ です。中心のはずの $z = 2$ を入れると、$2 + 2 ii$ に動いてしまいます。])
    #slip([$90 degree + 90 degree = 180 degree$ だから、原点のまわりの $180 degree$ の回転 $-z$ になると考える], [角の和は正しいのですが、中心は2つの中心の位置で決まります。], [原点は、2回目の回転で $2 - 2 ii$ へ動くので、中心ではありません。])
  ]
  #further[平面の回転では、順番をかえても $z$ の係数 $w_1 w_2$ は同じで、変わるのは中心だけでした。3次元の空間では、順番をかえると、回転の軸の向きまで変わります。回転を行列で表し、かける順番で結果が変わることを調べるのは、第8巻第2節「行列の積と線形変換」からです。]
]
