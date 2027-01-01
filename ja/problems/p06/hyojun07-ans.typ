#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：求めた軌道（p = 1.82、e = 0.5、近点の向き cos = 3/5、sin = 4/5。1 au = 1.05 cm）
#let fig-orbit7 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.05
  let (p, e) = (1.82, 0.5)
  let t0 = calc.atan2(3, 4)
  let r(t) = p / (1 + e * calc.cos(t - t0))
  let at(t) = (r(t) * calc.cos(t) * s, r(t) * calc.sin(t) * s)
  // 観測の向きの軸
  line((-3.3 * s, 0), (2.2 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -3.3 * s), (0, 1.7 * s), stroke: (paint: c.line, thickness: 0.6pt))
  // 長い軸
  line(at(t0), at(t0 + 180deg), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line(..range(181).map(i => at(2deg * i)), stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0, 0), radius: 0.11, fill: c.orange, stroke: none)
  content((-0.12, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.orange)[太陽])
  arc((0, 0), start: 0deg, stop: t0, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.53, 0.25), anchor: "west", lab(size: 8pt)[$53 degree$])
  for t in (0deg, 90deg, 180deg) { circle(at(t), radius: 0.075, fill: c.blue, stroke: none) }
  content((1.4 * s + 0.1, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[1.40])
  content((-0.12, 1.3 * s + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.blue)[1.30])
  content((-2.6 * s - 0.1, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.blue)[2.60])
  let N = at(t0)
  let F = at(t0 + 180deg)
  circle(N, radius: 0.075, fill: c.red, stroke: none)
  circle(F, radius: 0.075, fill: c.red, stroke: none)
  content((N.at(0) + 0.12, N.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[近点（1.21 au）])
  content((F.at(0) - 0.1, F.at(1) - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.red)[遠点（3.64 au）])
  let Q = at(270deg)
  circle(Q, radius: 0.075, fill: white, stroke: (paint: c.green, thickness: 1.2pt))
  content((Q.at(0) + 0.14, Q.at(1) - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.green)[(4) の予想（3.03 au）])
})

#solution([7], level: "hyojun", title: [3回の観測で、軌道は決まる], aim: [近点の向きがわからない軌道を、$1 \/ r$ の式にして、3つの距離から決めること。決まった軌道で、次の観測を予想すること。], fuda: "6-6, 6-7", back: [第6節の軌道の方程式と楕円の大きさ、第7節の年と天文単位で書く第3法則])[
  #plan[
    軌道の方程式で、わからない数は $p$、$e$、$theta_0$ の3つです。$r$ のままでは、$cos (theta - theta_0)$ が分母にあって扱いにくいので、逆数 $1 \/ r$ にします。加法定理で $cos (theta - theta_0)$ を開くと、わからない数を、3つの定数 $A$、$B$、$C$ にまとめられます。

    $theta = 0 degree$、$90 degree$、$180 degree$ では $cos theta$ と $sin theta$ が0か $plus.minus 1$ なので、$A$、$B$、$C$ は足し算と引き算だけで求まります。
  ]
  #solve[
    #strong[(1)]　軌道の方程式の両辺の逆数をとり、$phi = theta - theta_0$ を入れます。
    $ 1 / r = (1 + e cos (theta - theta_0)) / p $
    加法定理 $cos (theta - theta_0) = cos theta cos theta_0 + sin theta sin theta_0$ を使って、かっこを開きます。
    $ 1 / r = 1 / p + (e cos theta_0) / p cos theta + (e sin theta_0) / p sin theta $
    $p$、$e$、$theta_0$ は軌道ごとに決まった数なので、これは問題文の形です。
    #kotae[$A = 1 \/ p$、$B = e cos theta_0 \/ p$、$C = e sin theta_0 \/ p$。]

    #strong[(2)]　3つの向きを入れると、$1 \/ r$ は次のようになります。
    - $theta = 0 degree$（$cos theta = 1$、$sin theta = 0$）：$A + B = 1 \/ 1.40$
    - $theta = 90 degree$（$cos theta = 0$、$sin theta = 1$）：$A + C = 1 \/ 1.30$
    - $theta = 180 degree$（$cos theta = -1$、$sin theta = 0$）：$A - B = 1 \/ 2.60$
    足し算と引き算をしやすいように、分母をそろえます。$1.40 times 1.30$ も $2.60 times 0.70$ も1.82なので、3つとも分母を1.82にできます。
    $ 1 / 1.40 = 1.30 / 1.82, quad 1 / 1.30 = 1.40 / 1.82, quad 1 / 2.60 = 0.70 / 1.82 $
    単位は 1/au です。1つ目と3つ目の式を足して2で割ると $A$、引いて2で割ると $B$ です。$C$ は、2つ目の式から $A$ を引いたものです。
    $ A = 1.00 / 1.82, quad B = 0.30 / 1.82, quad C = 0.40 / 1.82 $

    $A = 1 \/ p$ から $p = 1.82$~au です。$B$ と $C$ に $p$ をかけると
    $ e cos theta_0 = 0.30, quad e sin theta_0 = 0.40 $
    です。2乗して足すと、$cos^2 theta_0 + sin^2 theta_0 = 1$ なので、$theta_0$ が消えます。
    $ e^2 = 0.30^2 + 0.40^2 = 0.25 quad "より" quad e = 0.50 $
    $e$ は0以上なので、正の平方根をとりました。これで割ると $cos theta_0 = 0.60$、$sin theta_0 = 0.80$ です。どちらも正なので、近点は $0 degree$ と $90 degree$ のあいだの、約 $53 degree$ の向きにあります。
    #kotae[$p = 1.82$~au、$e = 0.50$、$cos theta_0 = 3 \/ 5$、$sin theta_0 = 4 \/ 5$（約 $53 degree$）。]

    #strong[(3)]　長半径と、近点・遠点までの距離は、$p$ と $e$ から決まります。
    $ a = p / (1 - e^2) = 1.82 / 0.75 approx 2.43 "au" $
    $ r_"min" = p / (1 + e) = 1.82 / 1.50 approx 1.21 "au", quad r_"max" = p / (1 - e) = 1.82 / 0.50 = 3.64 "au" $
    太陽のまわりを回る天体では、周期 $T$（年）と長半径 $a$（au）が、$T^2 = a^3$ を満たします。
    $ T^2 approx 2.43^3 approx 14.3 $
    $3.8^2 = 14.44$ なので、$T approx 3.8$ 年です。

    軌道を描くには、まず、太陽を通って $53 degree$ の向きに長い軸を引き、その上に近点と遠点をとります。3回の観測の位置も通るように、なめらかな楕円でつなぐと、図2になります。3回の観測の位置は、どれも近点でも遠点でもありません。
    #kotae[$a approx 2.43$~au、近点 1.21 au、遠点 3.64 au、周期約3.8年。軌道は図2。]
    #zu([2], fig-orbit7, [3回の観測（青い点）から決まった軌道。破線は長い軸で、近点は約 $53 degree$、遠点はその反対の向きにある。緑の丸は $theta = 270 degree$ での予想。数字は太陽からの距離（au）。])

    #strong[(4)]　$theta = 270 degree$ では $cos theta = 0$、$sin theta = -1$ なので、距離は次のように予想できます。
    $ 1 / r = A - C = (1.00 - 0.40) / 1.82 = 0.60 / 1.82 quad "より" quad r approx 3.03 "au" $

    最初の3回の観測は、$p$、$e$、$theta_0$ を決めるために使いきりました。3つの数を選べば、3つの距離にはいつでも合わせられるので、3回だけでは、もとにした軌道の方程式が正しいかどうかは確かめられません。

    4回目は、選びなおす数が残っていないところでの予想なので、合えば、もとの考えの証拠になります。つまり、軌道が太陽を焦点とする楕円であること、したがって、天体が受ける力が、太陽からの距離の2乗に反比例する引力だけとみなせることです。

    2回の観測では、3つの数に対して式が2つしかありません。2つの距離に合う軌道は限りなくたくさんあり、1つに決まりません。
    #kotae[約 3.03 au。受ける力が、太陽の逆2乗の引力だけとみなせる証拠になる。\ 決める数が $p$、$e$、$theta_0$ の3つなので、2回では式が足りない。]
  ]
  #verify(
    unit: [$A$、$B$、$C$ の単位は 1/au で、$p = 1 \/ A$ は au です。$e = p sqrt(B^2 + C^2)$ は単位のない数になります。],
    limit: [3つの距離がどれも同じ値 $r_0$ なら、$B = C = 0$ で $e = 0$、$p = r_0$ です。半径 $r_0$ の円になり、近点の向きは決まりません。],
    number: [求めた軌道に $theta = 0 degree$ を入れると $1.82 \/ (1 + 0.50 times 0.60) = 1.40$~au、$90 degree$ では $1.82 \/ (1 + 0.50 times 0.80) = 1.30$~au、$180 degree$ では $1.82 \/ (1 - 0.50 times 0.60) = 2.60$~au で、観測に戻ります。],
  )
  #pitfall[
    - いちばん近かった $theta = 90 degree$（1.30 au）を近点だと決めてしまう誤りです。もしそうなら、軌道は $90 degree$ の向きの軸について対称なので、$0 degree$ と $180 degree$ での距離は等しいはずです。1.40 au と 2.60 au は違うので、気づけます。
    - $0 degree$ と $180 degree$ が反対の向きなので、長半径を $(1.40 + 2.60) \/ 2 = 2.00$~au とする誤りです。太陽を通る弦の長さは、向きによって違い、長い軸のときにだけ $2 a$ になります。周期は約2.8年となり、1年も短くなります。(3) の遠点 3.64 au が、$2 a = 4.00$~au のほとんどを占め、近点が 0.36 au になってしまうことから気づけます。
    - $cos theta_0 = 3 \/ 5$ だけから、近点の向きを $-53 degree$ とする誤りです。このとき $theta = 90 degree$ での距離が 3.03 au になり、観測の 1.30 au と合いません。向きを決めるには、$cos theta_0$ と $sin theta_0$ の両方の符号が要ります。
  ]
  #further[
    $theta$ と $theta + 180 degree$ の2つの向きでは、$cos theta$ と $sin theta$ の符号がどちらも逆になります。そのため、反対どうしの $1 \/ r$ の平均は、どの向きでも $A = 1 \/ p$ です。この問題では $(1 \/ 1.40 + 1 \/ 2.60) \/ 2 = 1 \/ 1.82$ です。実際の観測でわかるのは、動く地球から見た天体の向きだけなので、距離を知るところから工夫が要ります。
  ]
]
