#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：球に当たる粒。中心の線から s = R sinθ の粒が、面に垂直な向きとの角 θ で当たり、同じ角ではね返る（図は θ = 35°）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  let th = 35deg
  let s = R * calc.sin(th)
  let P = (-R * calc.cos(th), s)
  let n = (-calc.cos(th), calc.sin(th))
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 中心の線
  line((-4.6, 0), (2.3, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((0.06, -0.1), anchor: "north", lab[O])
  // 面に垂直な線
  line((0, 0), (P.at(0) + 1.5 * n.at(0), P.at(1) + 1.5 * n.at(1)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.62 * R * calc.cos(th) + 0.12, 0.62 * R * calc.sin(th) + 0.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$R$])
  // 当たる粒
  line((-4.4, s), P, stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((-4.35, s + 0.08), anchor: "south-west", lab(fill: c.blue)[速さ $v$ の粒])
  // はね返った粒：向きは 180° − 2θ
  let out = (-calc.cos(2 * th), calc.sin(2 * th))
  line(P, (P.at(0) + 1.7 * out.at(0), P.at(1) + 1.7 * out.at(1)), stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((P.at(0) + 1.7 * out.at(0) + 0.22, P.at(1) + 1.7 * out.at(1)), anchor: "west", lab(fill: c.orange)[はね返った粒（速さ $v$）])
  // 角 θ（3か所）
  arc(P, start: 180deg, stop: 180deg - th, radius: 0.75, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  arc(P, start: 180deg - th, stop: 180deg - 2 * th, radius: 0.68, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((P.at(0) + 0.98 * calc.cos(162.5deg), P.at(1) + 0.98 * calc.sin(162.5deg)), lab(size: 8pt, fill: c.red)[$theta$])
  content((P.at(0) + 0.92 * calc.cos(127.5deg), P.at(1) + 0.92 * calc.sin(127.5deg)), lab(size: 8pt, fill: c.red)[$theta$])
  arc((0, 0), start: 180deg, stop: 180deg - th, radius: 0.6, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((0.82 * calc.cos(162.5deg), 0.82 * calc.sin(162.5deg)), lab(size: 8pt, fill: c.red)[$theta$])
  // s
  line((-3.2, 0), (-3.2, s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-3.3, 0.5 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$s = R sin theta$])
})

#solution([2], level: "hatten", title: [粒の流れの中に置いた球], aim: [面の向きが場所で変わる物体への力を、小さな部分ごとの力積に分けて重積分で足し合わせること。力の式から、速さと距離の関係を導いて、大きさを見積もること。], fuda: "5-1, 5-2, 5-6, 3-2", back: [第1節の運動量と力積、第2節の弾性衝突、第6節の極座標の面積要素、第3巻第2節の変数分離])[
  #plan[
    力を求めるには、短い時間 $Delta t$ に当たる粒の質量と、1 kg の粒が物体に渡す運動量の2つを調べて、かけます。

    円板では、どこに当たっても渡す運動量は同じです。球では、当たる場所によって面の向きが変わるので、中心の線からの距離 $s$ ごとに分けて計算し、極座標の面積要素で足し合わせます。

    (3) では、力が速さの2乗に比例します。知りたいのは速さと距離の関係なので、時刻のかわりに位置 $x$ を変数にすると、変数分離で解けます。
  ]
  #solve[
    #strong[(1)]　時間 $Delta t$ のあいだに円板に当たるのは、円板の手前の、長さ $v Delta t$、底面積 $pi R^2$ の円柱の中にいた粒です。その質量を $Delta m$ とすると、$Delta m = rho pi R^2 v Delta t$ です。

    はね返る面では、粒の速度は流れの向きの $v$ から、逆向きの $v$ になります。流れの向きの運動量は $Delta m v$ から $-Delta m v$ へ変わるので、作用反作用の法則から、円板は流れの向きに $2 Delta m v$ の力積を受けます。くっつく面では、粒の速度が0になるので、力積は $Delta m v$ です。力積を $Delta t$ で割ると、力の大きさは、はね返る面では
    $ (2 Delta m v) / (Delta t) = 2 pi R^2 rho v^2 $
    で、くっつく面ではその半分の $pi R^2 rho v^2$ です。

    #kotae[はね返る面 $2 pi R^2 rho v^2$、くっつく面 $pi R^2 rho v^2$。]

    #strong[(2)]　先に、くっつく面を考えます。流れの向きから見た球は、半径 $R$ の円です。その円に入ってくる粒の質量は、(1) と同じ $rho pi R^2 v Delta t$ です。どこに当たっても粒は止まり、流れの向きの運動量をすべて渡します。したがって、力は円板のときと同じ $pi R^2 rho v^2$ です。

    次に、はね返る面を考えます。球の中心 O を通り、流れに平行な直線を「中心の線」と呼びます。中心の線から $s$ だけ離れて飛んでくる粒が当たる点では、面に垂直な向き（O から外へ向かう向き）と、粒が来た向きのなす角を $theta$ とすると
    $ s = R sin theta $
    です（図1）。

    #zu([1], fig1, [球に当たってはね返る粒。面に垂直な向き（点線）と、粒が来た向き、はね返る向きのなす角は、どちらも $theta$。])

    粒の速度を、面に垂直な成分と、面に沿った成分に分けます。面に垂直な成分は、球の中へ向かう向きに $v cos theta$ で、はね返ると、外へ向かう向きに $v cos theta$ になります。面に沿った成分は変わりません。

    だから、質量 $mu$ の粒は、球に、中へ向かう向きの力積 $2 mu v cos theta$ を与えます。この向きは、流れの向きと角 $theta$ をなすので、流れの向きの成分は
    $ 2 mu v cos theta times cos theta = 2 mu v cos^2 theta $
    です。流れに垂直な成分は、中心の線をはさんで反対側に当たる粒の分と打ち消し合うので、足すと0です。

    あとは、当たる粒の量をかけて足します。流れの向きから見た半径 $R$ の円を、中心の線からの距離 $s$ と、中心の線のまわりの角 $phi$ の極座標で分けます。面積要素 $s dif s dif phi$ の部分に、時間 $Delta t$ に入ってくる粒の質量は $rho v Delta t s dif s dif phi$ です。

    $cos^2 theta = 1 - sin^2 theta = 1 - s^2 \/ R^2$ を使うと、力の大きさは
    $ F &= integral_0^(2 pi) (integral_0^R rho v times 2 v (1 - s^2 / R^2) s dif s) dif phi \
      &= 4 pi rho v^2 integral_0^R (s - s^3 / R^2) dif s \
      &= 4 pi rho v^2 (R^2 / 2 - R^2 / 4) = pi R^2 rho v^2 $
    です。はね返る球が受ける力は、くっつく球とちょうど同じになります。

    円板では、はね返る面の力はくっつく面の2倍でした。違いは、渡す運動量が、当たる場所で変わることから生まれます。はね返る球では、質量 $mu$ の粒が流れの向きに渡す運動量は、くっつくときの $mu v$ の
    $ 2 cos^2 theta = 2 (1 - s^2 / R^2) $
    倍です。中心（$s = 0$）に当たる粒は、円板と同じようにまっすぐはね返って2倍を渡します。けれども、ふち（$s$ が $R$ に近い）に当たる粒は、かすめて前へ飛び続けるので、ほとんど渡しません。

    円の面積は半径の2乗に比例するので、一様に飛んでくる粒の $s^2 \/ R^2$ は、0から1まで均等に散らばります。だから、倍率 $2 (1 - s^2 \/ R^2)$ の平均はちょうど1で、くっつく場合と同じになります。

    #kotae[はね返る面でも、くっつく面でも $pi R^2 rho v^2$。球では、ふちに近い粒ほど渡す運動量が減り、平均すると、くっつく場合の1倍になるため。]

    #strong[(3)]　球が速さ $v$ で進むとき、球から見た粒の速さも $v$ なので、球は進む向きと逆に、大きさ $pi R^2 rho v^2$ の力を受けます。運動方程式は
    $ M (dif v) / (dif t) = -pi R^2 rho v^2 $
    です。速さと距離の関係を知りたいので、$v$ を位置 $x$ の関数とみます。合成関数の微分から $dif v \/ upright(d) t = (dif v \/ upright(d) x) (dif x \/ upright(d) t) = v (dif v \/ upright(d) x)$ です。これを入れ、両辺を $M v$ で割ると
    $ (dif v) / (dif x) = -1 / L v, quad L = M / (pi R^2 rho) $
    です。$L$ は長さの単位をもつ定数です。変数分離で、両辺を $v$ で割って $x$ で積分すると
    $ integral_(v_0)^v (dif v') / v' = -x / L quad "より" quad ln v / v_0 = -x / L $
    です（積分の変数を $v'$ と書きました）。これを $v$ について解くと $v = v_0 ee^(-x \/ L)$ で、速さは、進んだ距離とともに指数関数で小さくなります。

    $v = v_0 \/ 2$ になるのは $x \/ L = ln 2$ のとき、つまり $x = L ln 2$ のときです。それまでに押しのけた粒は、底面積 $pi R^2$、長さ $x$ の円柱の中にいた粒なので、その質量は
    $ rho pi R^2 x = M / L times L ln 2 = M ln 2 approx 0.69 M $
    です。はじめの速さによらず、自分の質量の約7割の粒を押しのけると、速さは半分になります。

    次に、数値を求めます。岩の密度を $rho_"岩"$ とすると、球の質量は $M = (4 \/ 3) pi R^3 rho_"岩"$ なので
    $ L = M / (pi R^2 rho) = 4 / 3 rho_"岩" / rho R $
    で、$L$ は半径に比例します。ちり（$R = 1.0 times 10^(-5)$~m）では
    $ L = 4 / 3 times (3.0 times 10^3) / (5.0 times 10^(-7)) times 1.0 times 10^(-5) = 8.0 times 10^4 "m" $
    です。速さが半分になる距離は $L ln 2 approx 5.5 times 10^4$~m、つまり約 55 km です。小石は半径が1000倍なので、$L$ も1000倍の $8.0 times 10^7$~m で、半分になる距離は約 $5.5 times 10^7$~m（5万5000 km）です。

    地面までの約 100 km とくらべます。ちりは、密度がこの値のままだとしても、100 km 進むあいだに速さが半分より小さくなります。実際の空気は、低いところほど濃いので、もっと手前で遅くなります。ちりは、高いところにいるうちに速さの大部分を失います。

    小石では、100 km は半分になる距離の約 0.2% にすぎません。このうすい空気の中では、ほとんど遅くならず、低いところの濃い空気まで速いまま飛びこみます。

    空気の分子が、岩の面でどのようにはね返るかは、はっきりとはわかりません。けれども、(2) で見たように、分子が面ではね返っても、いったん止まっても、球が受ける力は同じです。止まった分子が、そのあと向きのかたよりなく離れていくなら、力は変わらず、球の質量も増えないので、この見積もりはそのまま使えます。

    #kotae[
      $v = v_0 ee^(-x \/ L)$、$L = M \/ (pi R^2 rho)$。押しのけた粒の質量は $M$ の $ln 2 approx 0.69$ 倍。\
      半分になる距離は、ちり約 55 km、小石約 $5.5 times 10^7$~m。\
      ちりは高いところで遅くなり、小石は速いまま濃い空気まで飛びこむ。
    ]
  ]
  #verify(
    unit: [$R^2 rho v^2$ の単位は $"m"^2 times ("kg/m"^3) times ("m/s")^2 = "kg" dot "m/s"^2 = "N"$ です。$L = M \/ (pi R^2 rho)$ は kg ÷ (m² × kg/m³) $=$ m で、長さになります。],
    limit: [$rho -> 0$（粒がない）とすると $L -> infinity$ で、$v = v_0$ のまま進みます。$M -> infinity$（とても重い球）でも同じです。],
    number: [(2) を、$s$ のかわりに角 $theta$ で積分して確かめます。$s = R sin theta$ から $dif s = R cos theta dif theta$ なので
      $ F = 4 pi R^2 rho v^2 integral_0^(pi \/ 2) sin theta cos^3 theta dif theta = 4 pi R^2 rho v^2 times 1 / 4 = pi R^2 rho v^2 $
      で、一致します。],
  )
  #pitfall[
    - (2) で、粒が球に与える力積 $2 mu v cos theta$ を、そのまま流れの向きの力積として足す誤り：力は $(4 \/ 3) pi R^2 rho v^2$ になります。力積は面に垂直な向きなので、流れの向きの成分にするには、もう1つ $cos theta$ が要ります。$theta = 60 degree$ で当たる粒を図にかくと、はね返ったあとも流れの向きに $v \/ 2$ で進んでいます。渡した運動量は $mu v \/ 2$ で、$2 mu v cos theta = mu v$ ではないことで気づけます。
    - (2) で、当たる粒の量を、球の表面の面積 $2 pi R^2 sin theta dif theta$ に比例させる誤り：はね返る面では、やはり $(4 \/ 3) pi R^2 rho v^2$ になります。くっつく面で計算すると $2 pi R^2 rho v^2$ となり、流れの向きから見て同じ大きさの円板の2倍です。ななめの面には、同じ面積でも少ない粒しか当たらないことに気づけます。
    - (3) で、力がはじめの大きさ $pi R^2 rho v_0^2$ のままだとする誤り：一定の力で遅くなるので、$L \/ 2$ だけ進んで止まるという答えになります（ちりなら 40 km）。実際には、遅くなるほど力が弱まります。$x = L \/ 2$ での本当の速さは $v_0 ee^(-1 \/ 2) approx 0.61 v_0$ です。答えの式 $v_0 ee^(-x \/ L)$ が0にならないことを見ても、気づけます。
  ]
  #further[
    じつは、なめらかな球ではね返った粒は、どの向きにも同じ割合で飛び散ります。はね返ったあとの運動量は、全部足すと0なので、力は、粒が止まる「くっつく面」と同じになります。飛び散る向きの割合の調べ方は、第7巻第9節「散乱と断面積」で扱います。
  ]
]
