#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：変換をまん中の値で割ったもの。横軸は、高さが半分になる k を1とした目盛り。A（青）と B（橙）
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 2.6)
  let st = (paint: c.sub, thickness: 0.5pt)
  let l2 = calc.ln(2)
  line((-0.15, 0), (5.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.13 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.38 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
  content((0.1, 1.15 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[まん中の値に対する比])
  line((0, 0.5 * sy), (sx, 0.5 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  for m in range(1, 6) {
    line((m * sx, -0.05), (m * sx, 0.05), stroke: st)
    content((m * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#if m == 1 [$W_k \/ 2$] else [#(m)倍]])
  }
  fplot(k => 1 / (1 + k * k), 0, 5, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.5pt))
  fplot(k => calc.exp(-l2 * k * k), 0, 5, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  content((0.95 * sx, 0.72 * sy), anchor: "west", lab(fill: c.blue)[A（ガウス関数）])
  content((2.0 * sx, 0.27 * sy), anchor: "west", lab(fill: c.orange)[B（指数関数の山）])
  circle((5 * sx, sy / 26), radius: 0.06, fill: c.orange, stroke: none)
  content((5 * sx, sy / 26 + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[$1 \/ 26$])
})

#solution([7], level: "kihon", title: [幅の積は、何で決まるか], aim: [幅の決め方をそろえて、形による積の違いを計算すること。「幅が狭い」と「裾が短い」を区別し、裾の長さを角の有無と結びつけること。], fuda: "10-5, 10-6, 10-7", back: [第5節の変換の例、第6節ののばす・縮める性質、第7節の幅の反比例関係])[
  #plan[(1) は、$f$ と $tilde(f)$ のそれぞれで「まん中の値の半分」になる点を求め、左右に2倍して幅にします。(2) では、$sigma$ や $a$ を変えても、形が横にのびるか縮むだけで、積は変わらないことを使います。(3) は、幅の中だけでなく、幅の外側にどれだけ残っているかを数で比べます。]
  #solve[
    #strong[(1)]　#strong[A]　$upright(e)^(-x^2 \/ (2 sigma^2)) = 1 \/ 2$ の両辺の対数をとると、$x^2 = 2 sigma^2 ln 2$、つまり $x = plus.minus sigma sqrt(2 ln 2)$ です。変換では、$sigma^2 k^2 \/ 2 = ln 2$ から $k = plus.minus sqrt(2 ln 2) \/ sigma$ です。左右を合わせた幅どうしをかけます。
    $ W_x W_k = 2 sigma sqrt(2 ln 2) times (2 sqrt(2 ln 2)) / sigma = 8 ln 2 approx 5.5 $

    #strong[B]　$upright(e)^(-a |x|) = 1 \/ 2$ から $x = plus.minus (ln 2) \/ a$ です。変換のまん中の値は $2 \/ a$ で、その半分になるのは $a^2 + k^2 = 2 a^2$、つまり $k = plus.minus a$ のときです。
    $ W_x W_k = (2 ln 2) / a times 2 a = 4 ln 2 approx 2.8 $

    #strong[C]　$f$ の幅は、山の幅そのもので $2 a$ です。変換のまん中の値は $2 a$ なので、半分になる条件は $2 sin(k a) \/ k = a$ です。$u = k a$ とおくと $sin u = u \/ 2$ で、$u approx 1.90$、$k approx plus.minus 1.90 \/ a$ です。その外側では、高さが半分以上になることはありません。
    $ W_x W_k = 2 a times (2 times 1.90) / a = 4 times 1.90 approx 7.6 $
    #kotae[A は $8 ln 2 approx 5.5$、B は $4 ln 2 approx 2.8$、C は約 7.6。]

    #strong[(2)]　$sigma$ や $a$ を変えるのは、形を横にのばすか縮めることです。$x$ で縮めた分だけ $k$ で広がるので、積は (1) の値のまま変わりません。だから、$sigma$ や $a$ の値を求めなくても、積を $W_x = 1.0$~mm で割れば $W_k$ が出ます。A は $5.5 space "mm"^(-1)$、B は $2.8 space "mm"^(-1)$、C は $7.6 space "mm"^(-1)$ です。

    次に、$W_k$ を B の $4 ln 2 approx 2.8 space "mm"^(-1)$ にそろえます。必要な $W_x$ は、積をこの $W_k$ で割ったものです。
    $ "A では" quad (8 ln 2) / (4 ln 2) = 2.0 "mm", quad "C では" quad 7.6 / 2.8 approx 2.7 "mm" $
    $k$ で狭くするには、その分だけ $x$ で広げなければなりません。
    #kotae[$W_k$ は、A が $5.5 space "mm"^(-1)$、B が $2.8 space "mm"^(-1)$、C が $7.6 space "mm"^(-1)$。\ B の値にそろえるには、A は 2.0 mm、C は約 2.7 mm。]

    #strong[(3)]　B では、半分になる $k$ は $a$ なので、$k = 5 a$ を入れて、まん中の値 $2 \/ a$ で割ります。
    $ (2 a) / (a^2 + 25 a^2) div 2 / a = 1 / 26 approx 0.038 $
    A では、半分になる $k$ で指数が $sigma^2 k^2 \/ 2 = ln 2$ です。$k$ を5倍にすると、指数は $25$ 倍の $25 ln 2$ になるので
    $ upright(e)^(-25 ln 2) = 2^(-25) = 1 / (32 times (2^10)^2) approx 1 / (3.2 times 10^7) approx 3 times 10^(-8) $
    です（$2^25 = 2^5 times 2^20$ と分けました）。

    半分になる $k$ の5倍のところに、B ではまだまん中の約 4% が残っているのに、A では1億分の3ほどしか残っていません（図1）。$W_x$ をそろえると、(1) の積の比から、A の半分になる $k$ は B の2倍です。A の5倍のところは、B では10倍の $k = 10 a$ にあたりますが、そこでも、B には $1 \/ 101$、約 1% が残っています。

    B は、まん中の山は細くても、外側へ長く裾を引いています。だから、「B の波数がいちばん狭い範囲に集まっている」とは言えません。半分の高さで測った幅には、裾の長さは表れないのです。

    違いは、$x = 0$ の角から来ます。B の $f$ は連続ですが、$x = 0$ で傾きが $a$ から $-a$ に飛びます。角のような急な変わり方を作るには、大きな波数の成分がたくさん要るので、変換は $k$ が大きいところで $2 a \/ k^2$ のように、ゆっくりとしか減りません。A には角がなく、どこでもなめらかなので、大きな波数の成分はほとんど要りません。
    #kotae[A は $2^(-25) approx 3 times 10^(-8)$ 倍、B は $1 \/ 26$ 倍。言えない。B は幅の外に長い裾を引いている。\ $x = 0$ に角があり、それを作るのに大きな波数の成分が要るから。]

    #zu([1], fig-k07a, [A（青の破線）と B（橙）の変換を、まん中の値で割ったもの。横軸は、高さが半分になる $k$（$W_k \/ 2$）を1倍とした目盛り。半分の高さの幅をそろえても、裾の長さは大きく違う。])
  ]
  #verify(
    unit: [$W_x$ の単位が m なら、$W_k$ の単位は 1/m なので、積には単位がありません。どの形にも、長さの単位をもつ定数は1つ（$sigma$ か $a$ から作る長さ）しかないので、単位のない積に、その定数は残れません。積が $sigma$ や $a$ によらないことと合っています。],
    other: [本編の「幅の積は1」は、ガウス関数の幅を $sigma$ で測ったときの値です。この問題の幅は、$sigma$ で測った幅の $2 sqrt(2 ln 2)$ 倍です。$x$ と $k$ の両方でこの倍率がかかるので、積は $1 times (2 sqrt(2 ln 2))^2 = 8 ln 2$ となり、A の答えと一致します。],
  )
  #pitfall[
    #slip([幅の積は、どんな形でも同じ値だと考える], [変わらないのは、同じ形を横にのばしたり縮めたりしたときです。形が違えば、積も違います。], [A、B、C の積は 5.5、2.8、7.6 で、3倍近い違いがあります。])
    #slip([$W_x$ を、まん中から片側だけで測る], [幅は「高さが半分以上である区間」の長さなので、左右の両方を入れます。], [B の積が $2 ln 2 approx 1.4$ になります。同じ測り方では、幅 $2 a$ の四角い山の幅が $a$ になってしまうので、おかしいと気づけます。])
  ]
  #further[裾に残る量を、面積でも比べられます。B の変換 $2 a \/ (a^2 + k^2)$ の面積のうち、$|k| > 5 a$ の部分は $1 - (2 \/ pi) arctan 5 approx 0.13$、つまり約 13% です。C の変換は値が飛ぶ形の変換なので、裾は $1 \/ k$ でしか小さくならず、もっと長く残ります。]
]
