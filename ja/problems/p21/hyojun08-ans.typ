#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：電荷から同じ距離の点での A1（どこでも v の向き、同じ大きさ）と A2 = (1/2)(v + (v·r̂)r̂)
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(x0, f, col, name) = {
    let R = 1.45
    circle((x0, 0), radius: R, stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    circle((x0, 0), radius: 0.09, fill: c.red, stroke: none)
    arr((x0 + 0.13, 0), (x0 + 0.72, 0), color: c.red, w: 1.1pt)
    content((x0 + 0.42, -0.1), anchor: "north", lab(size: 8pt, fill: c.red)[$bold(v)$])
    for k in range(8) {
      let th = k * 45deg
      let p = (x0 + R * calc.cos(th), R * calc.sin(th))
      let (u, w) = f(th)
      let L = 0.85
      arr(p, (p.at(0) + L * u, p.at(1) + L * w), color: col, w: 1.2pt)
      circle(p, radius: 0.035, fill: c.ink, stroke: none)
    }
    content((x0, -R - 0.42), anchor: "north", name)
  }
  panel(0, th => (1, 0), c.blue, lab(fill: c.blue)[$bold(A)_1$])
  panel(5.4, th => (0.5 * (1 + calc.cos(th) * calc.cos(th)), 0.5 * calc.cos(th) * calc.sin(th)), c.orange, lab(fill: c.orange)[$bold(A)_2$])
})

#solution([8], level: "hyojun", title: [ゆっくり動く電荷の、2つのベクトルポテンシャル], aim: [動く電荷のポテンシャルで、2つのゲージの条件を実際に確かめること。ゲージ変換で変わる量の大きさを、$v \/ c$ の次数で見分けること。], fuda: "21-6, 21-7, 16-7", back: [第6節のポテンシャルの定義、第7節のゲージ変換と2つのゲージ、第16巻の積の微分の公式])[
  #plan[
    どの量も、$bold(r)$ と $r$ の関数です。空間の点を止めて時間で微分するとき、$bold(r) = (x, y, z - v t)$ の中の $t$ を忘れないようにします。$t$ と $z$ は $z - v t$ の形でしか出てこないので、時間の微分は、$z$ での微分の $-v$ 倍に置きかえられます。あとは、$1 \/ r$ と $bold(v) dot hat(bold(r))$ の微分を先に用意しておき、組み合わせます。
  ]
  #solve[
    はじめに、使う微分を用意します。関数が $t$ と $z$ に $z - v t$ の形だけでよるとき、合成関数の微分から
    $ (partial) / (partial t) = -v (partial) / (partial z) = -bold(v) dot nabla $
    と置きかえられます。また、$nabla (1 \/ r) = -hat(bold(r)) \/ r^2 = -bold(r) \/ r^3$ です。

    #strong[(1)]　$bold(A)_1$ は、一定のベクトル $bold(v)$ に関数 $1 \/ r$ をかけたものなので、$op("div") (f bold(v)) = nabla f dot bold(v)$ が使えて
    $ op("div") bold(A)_1 = (mu_0 q) / (4 pi) bold(v) dot nabla 1 / r = -(mu_0 q) / (4 pi) (bold(v) dot hat(bold(r))) / r^2 $
    です。いっぽう、時間の微分を $-bold(v) dot nabla$ に置きかえると
    $ mu_0 epsilon_0 (partial phi) / (partial t) = mu_0 epsilon_0 times q / (4 pi epsilon_0) times (-bold(v) dot nabla 1 / r) = +(mu_0 q) / (4 pi) (bold(v) dot hat(bold(r))) / r^2 $
    です。2つを足すと0になります。途中で、$v$ が小さいという近似は使っていません。

    回転も、$op("rot") (f bold(v)) = nabla f times bold(v)$ から
    $ op("rot") bold(A)_1 = (mu_0 q) / (4 pi) (-hat(bold(r)) / r^2) times bold(v) = mu_0 / (4 pi) (q bold(v) times hat(bold(r))) / r^2 $
    で、与えられた $bold(B)$ と同じです。最後に、外積の順序を入れかえて符号を変えました。
    #kotae[$op("div") bold(A)_1$ と $mu_0 epsilon_0 partial phi \/ partial t$ は、符号が逆で大きさが同じ。$op("rot") bold(A)_1 = bold(B)$。]

    #strong[(2)]　$bold(A)_2$ のかっこの中の2つの項を、別々に計算します。1つめは、(1) と同じ計算で
    $ op("div") bold(v) / r = -(bold(v) dot hat(bold(r))) / r^2 $
    です。2つめは、$(bold(v) dot hat(bold(r))) hat(bold(r)) \/ r = (bold(v) dot bold(r)) bold(r) \/ r^3$ と書いて、関数 $bold(v) dot bold(r)$ とベクトル場 $bold(r) \/ r^3$ の積とみます。$nabla (bold(v) dot bold(r)) = bold(v)$ で、逆2乗の場 $bold(r) \/ r^3$ の発散は、$r = 0$ のほかでは0なので
    $ op("div") ((bold(v) dot bold(r)) bold(r) / r^3) = bold(v) dot bold(r) / r^3 + (bold(v) dot bold(r)) times 0 = (bold(v) dot hat(bold(r))) / r^2 $
    です。2つを足すと0になり、$op("div") bold(A)_2 = 0$ です。

    次に $chi$ を求めます。$bold(v) dot hat(bold(r)) = (bold(v) dot bold(r)) \/ r$ の勾配は、積の微分から
    $ nabla (bold(v) dot hat(bold(r))) = bold(v) / r + (bold(v) dot bold(r)) (-bold(r) / r^3) = 1 / r (bold(v) - (bold(v) dot hat(bold(r))) hat(bold(r))) $
    です。いっぽう、2つのベクトルポテンシャルの差は
    $ bold(A)_2 - bold(A)_1 = (mu_0 q) / (8 pi r) (bold(v) + (bold(v) dot hat(bold(r))) hat(bold(r)) - 2 bold(v)) = -(mu_0 q) / (8 pi r) (bold(v) - (bold(v) dot hat(bold(r))) hat(bold(r))) $
    です。かっこの中が、いま計算した勾配と同じ形なので
    $ chi = -(mu_0 q) / (8 pi) bold(v) dot hat(bold(r)) $
    とわかります（定数や、時間だけの関数を足してもかまいません）。

    真正面では $hat(bold(r))$ が $bold(v)$ の向きなので、$(bold(v) dot hat(bold(r))) hat(bold(r)) = bold(v)$ です。かっこの中は $2 bold(v)$ になり、$bold(A)_2 = bold(A)_1$ です。真横では $bold(v) dot hat(bold(r)) = 0$ なので、$bold(A)_2$ は $bold(A)_1$ の半分です。斜めの点では、向きも変わります（図1）。同じ磁場を表していても、ベクトルポテンシャルはこれだけ違います。
    #kotae[$chi = -(mu_0 q \/ 8 pi) thin bold(v) dot hat(bold(r))$。$bold(A)_2$ は $bold(A)_1$ の、真正面で1倍、真横で $1 \/ 2$ 倍。]

    #zu([1], fig-two, [電荷（赤）から同じ距離にある8つの点でのベクトルポテンシャル。$bold(A)_1$（青）は、どこでも $bold(v)$ の向きで同じ大きさ。$bold(A)_2$（橙）は、真横で半分になり、斜めの点では傾く。])

    #strong[(3)]　時間の微分を $-bold(v) dot nabla$ に置きかえ、(2) の勾配を使います。
    $ (partial) / (partial t) (bold(v) dot hat(bold(r))) = -bold(v) dot 1 / r (bold(v) - (bold(v) dot hat(bold(r))) hat(bold(r))) = -(v^2 - (bold(v) dot hat(bold(r)))^2) / r $
    $bold(v) dot hat(bold(r)) = v cos theta$ なので、分子は $v^2 (1 - cos^2 theta) = v^2 sin^2 theta$ です。したがって
    $ (partial chi) / (partial t) = -(mu_0 q) / (8 pi) times (-(v^2 sin^2 theta) / r) = (mu_0 q v^2 sin^2 theta) / (8 pi r) $
    です。$mu_0 = 1 \/ (epsilon_0 c^2)$ を入れて、$phi = q \/ (4 pi epsilon_0 r)$ でくくると、次のようになります。
    $ phi' = phi - (partial chi) / (partial t) = phi (1 - v^2 / (2 c^2) sin^2 theta) $

    $phi$ の変わる割合は、$v \/ c$ の#strong[2乗]の大きさです。1次までの計算では、2乗の項は、はじめから捨てています。もともと、与えられた電場も1次までの式です。だから、1次までなら、$phi$ はそのままで、$bold(A)$ だけを $bold(A)_1$ から $bold(A)_2$ に取りかえてかまいません。

    電場への影響も同じです。ベクトルポテンシャルの時間微分がつくる電場の大きさは、$bold(A)_1$ と $bold(A)_2$ のどちらでも $mu_0 q v^2 \/ (4 pi r^2)$ 以下で、これはクーロンの法則の電場の $v^2 \/ c^2$ 倍以下です。

    $v = 3.0 times 10^6$~m/s では $v \/ c = 0.010$ です。変化がいちばん大きいのは真横（$sin theta = 1$）で、割合は $(0.010)^2 \/ 2 = 5.0 times 10^(-5)$ です。
    #kotae[$phi' = phi (1 - (v^2 \/ 2 c^2) sin^2 theta)$。変化は $v \/ c$ の2次で、1次までなら無視できる。\ $v = 3.0 times 10^6$~m/s では、最大で $5.0 times 10^(-5)$（減る向き）。]
  ]
  #verify(
    unit: [$mu_0 q v \/ r$ の単位は、$"T·m/A" times "C" times "m/s" div "m" = "T·m"$ で、ベクトルポテンシャルの単位です。$chi$ は、それに長さをかけた T·m² なので、時間で割ると V になり、$phi$ と合います。],
    limit: [$v -> 0$ では、$bold(A)_1$、$bold(A)_2$、$chi$ がどれも0に近づき、止まった点電荷の $phi = q \/ (4 pi epsilon_0 r)$、$bold(A) = bold(0)$ に戻ります。],
    number: [2つのポテンシャルには $bold(A)_1 = phi bold(v) \/ c^2$ の関係があります。1.0 μC の電荷が $3.0 times 10^6$~m/s で動くとき、0.10 m 離れた点では $phi approx 9.0 times 10^4$~V です。$v \/ c^2$ をかけると
      $ 9.0 times 10^4 times (3.0 times 10^6) / (9.0 times 10^16) = 3.0 times 10^(-6) "T·m" $
      です。$mu_0 q v \/ (4 pi r)$ に数を入れても、同じ値になります。],
  )
  #pitfall[
    #slip([(1) で「$phi$ の式に $t$ がないので $partial phi \/ partial t = 0$」とする], [$r$ は、動いている電荷から測った距離です。空間の点を止めて見ると、$r$ は時間とともに変わります。], [$op("div") bold(A)_1$ が0でないので、ローレンツゲージの条件が成り立たなくなります。])
    #slip([(2) の2つめの項で、$hat(bold(r)) \/ r$ の発散も0だと考える], [発散が0なのは、逆2乗の場 $hat(bold(r)) \/ r^2$ です。$hat(bold(r)) \/ r$ の発散は $1 \/ r^2$ です。], [$(bold(v) dot hat(bold(r)))$ と $hat(bold(r)) \/ r$ の積とみて発散をとると、$nabla (bold(v) dot hat(bold(r)))$ は $hat(bold(r))$ に垂直なので、全体が0になります。すると、1つめの項を打ち消すものがなくなります。])
    #slip([(3) で $phi' = phi + partial chi \/ partial t$ と、符号をまちがえる], [$bold(A)$ に $+nabla chi$ を足したら、$phi$ からは $partial chi \/ partial t$ を引きます。], [電場 $-nabla phi - partial bold(A) \/ partial t$ が、ゲージ変換の前と後で変わってしまいます。])
  ]
  #further[
    クーロンゲージの $phi$ は、各時刻の電荷だけで決まり、ちょうど $q \/ (4 pi epsilon_0 r)$ のはずです。(3) の $phi'$ がそこから2次だけずれたのは、はじめの $phi$ が1次までの式だからです。ローレンツゲージの正しい $phi$ は、2次まで求めると $1 + (v^2 \/ 2 c^2) sin^2 theta$ 倍で（第28巻第9節「動く点電荷のポテンシャル」）、これを使えば、2次のずれはちょうど消えます。
  ]
]
