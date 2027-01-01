#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S の時空図（β = 0.30、n = 2.0。目盛りは d）。板の2つの面の世界線 x = βct、x = d/γ + βct。
// 入る (0,0)、出る ct = γ(n + β)d、x = γ(1 + βn)d。真空だけを進んだ光 ct = x。縦の差が cT
#let fig-slab = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  let b = 0.3
  let g = 1 / calc.sqrt(1 - b * b)
  let n = 2.0
  let (xe, te) = (g * (1 + b * n), g * (n + b))
  let st = (paint: c.sub, thickness: 0.6pt)
  let top = 3.1
  line((0, 0), (b * top * s, top * s), ((1 / g + b * top) * s, top * s), (1 / g * s, 0), close: true, fill: c.blue-l, stroke: none)
  line((-0.6 * s, 0), (3.1 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.5 * s), (0, 3.2 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.1 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.2 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  line((0, 0), (b * top * s, top * s), stroke: 1.0pt + c.blue)
  line((1 / g * s, 0), ((1 / g + b * top) * s, top * s), stroke: 1.0pt + c.blue)
  content(((0.5 / g + b * 2.8) * s, 2.8 * s), anchor: "center", lab(size: 8pt, fill: c.blue)[ガラス板])
  // 真空だけの光
  line((-0.45 * s, -0.45 * s), (2.75 * s, 2.75 * s), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  // 板を通る光
  line((0, 0), (xe * s, te * s), stroke: 1.5pt + c.orange)
  line((xe * s, te * s), ((xe + 0.6) * s, (te + 0.6) * s), stroke: 1.5pt + c.orange)
  circle((0, 0), radius: 0.075, fill: c.ink, stroke: none)
  circle((xe * s, te * s), radius: 0.075, fill: c.ink, stroke: none)
  circle((xe * s, xe * s), radius: 0.055, fill: c.orange, stroke: none)
  line((xe * s, xe * s + 0.07), (xe * s, te * s - 0.09), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((xe * s + 0.08, (0.42 * xe + 0.58 * te) * s), anchor: "west", lab(fill: c.red)[$c T$])
  content((0.14, -0.1), anchor: "north-west", lab(size: 8pt)[入る])
  content((xe * s + 0.22, te * s - 0.02), anchor: "west", lab(size: 8pt)[出る])
  content((2.75 * s + 0.08, 2.72 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[真空だけを進んだ光])
  content(((xe + 0.6) * s + 0.08, (te + 0.6) * s), anchor: "west", lab(size: 8pt, fill: c.orange)[板を通った光])
})

#solution([9], level: "hyojun", title: [動くガラス板は、光をどれだけ遅らせるか], aim: [止まった系で簡単に書けるできごとを変換して、動く物質の効果を近似なしで求めること。どの系で数えても同じ数があることを使い、地球の動きが縞に出ないわけを説明すること。], fuda: "29-1, 29-4, 29-7, 23-5", back: [第1節の特殊相対性原理と干渉の実験、第4節の長さの縮み、第7節の速度の合成とドップラー効果、第23巻第5節の屈折率])[
  #plan[
    板に止まった S′ では、光が板を通る様子は、ふつうの屈折率の問題です。そこで、「入る」「出る」という2つのできごとを S′ で書き、S に変換します。遅れは、板を出た場所で、真空だけを進んだ光が通りすぎた時刻と比べて求めます。

    (3) と (4) では、縞の数に注目します。縞が何本ずれたかは、写真にとって数えられる数なので、どの系で計算しても同じになるはずです。
  ]
  #solve[
    #strong[(1)]　光が板に入るできごとを、S と S′ の共通の原点にとります。S′ では、光は厚さ $d$ を速さ $c \/ n$ で進むので、出るできごとは $c t' = n d$、$x' = d$ です。真空だけを進んだ光は、同じ場所 $x' = d$ を $c t' = d$ に通ります。遅れは、その差です。
    $ T' = (n d) / c - d / c = ((n - 1) d) / c $

    出るできごとを S に直します。逆向きのローレンツ変換から
    $ c t = gamma (n d + beta d) = gamma d (n + beta), quad x = gamma (d + beta n d) = gamma d (1 + beta n) $
    です。S でも、真空だけを進んだ光は $x = c t$ と進むので、この場所 $x$ を $c t = gamma d (1 + beta n)$ に通ります（図1）。差をとって、$n - 1$ でくくります。
    $ c T = gamma d (n + beta - 1 - beta n) = gamma d (n - 1)(1 - beta) $
    最後に $gamma (1 - beta) = (1 - beta) \/ sqrt((1 - beta)(1 + beta)) = sqrt((1 - beta) \/ (1 + beta))$ を使い、両辺を $c$ で割ると、問題文の式になります。
    #zu([1], fig-slab, [S の時空図（$beta = 0.30$、$n = 2.0$ としてかいた）。板の2つの面（青）は右へ動く。板を通った光（橙の実線）は、板を出たあと、真空だけを進んだ光（破線）より $T$ だけ遅れて同じ場所を通る。])
    #kotae[$T' = (n - 1) d \/ c$。出るできごとを S に直し、同じ場所を通る真空の光との差をとると、問題文の $T$ になる。]

    #strong[(2)]　S では、板の厚さは $d \/ gamma$ に縮んでいます。板の中の光の速さ $u$ は、$c \/ n$ と $V$ を合成したものです。板の出口の面も速さ $V$ で逃げるので、光が面に追いつくまでの時間は、厚さを $u - V$ で割って求めます。
    $ u - V = (c \/ n + V) / (1 + beta \/ n) - V = (c \/ n - V beta \/ n) / (1 + beta \/ n) = (c \/ n) / (gamma^2 (1 + beta \/ n)) $
    分子では $V beta = beta^2 c$ と $1 - beta^2 = 1 \/ gamma^2$ を使いました。これで $d \/ gamma$ を割ると
    $ (d \/ gamma) / (u - V) = d / gamma dot (gamma^2 n (1 + beta \/ n)) / c = (gamma d) / c (n + beta) $
    で、(1) の $c t = gamma d (n + beta)$ と一致します。
    #kotae[$gamma d (n + beta) \/ c$。(1) の2つのできごとの時刻の差と同じ。]

    #strong[(3)]　S で振動数が $f$ の光は、どんな光源から出たものでも同じなので、S に止まった光源が出したと考えてかまいません。板は光と同じ向きに動くので、板から見ると、この光源は遠ざかっていきます。遠ざかる光源のドップラー効果の式から
    $ f' = f sqrt((1 - beta) / (1 + beta)) $
    です。(1) の $T$ は、$T'$ に同じ平方根をかけたものでした。平方根を $f$ のほうに組みかえると、示したい式になります。
    $ f T = f T' sqrt((1 - beta) / (1 + beta)) = f' T' $

    $f T$ は、板を通った光が、真空だけを進んだ光より波の山いくつ分遅れたかを表し、縞が何本ずれるかを決めます。山や縞の数は、数えればわかる数です。S の人と S′ の人が同じ縞の写真を見て、違う本数を数えることはありません。だから、2つの系で同じ値にならなければいけません。

    止まった板では、$f \/ c = 1 \/ lambda$ から
    $ ((n - 1) d) / lambda = (0.50 times 1.2 times 10^(-2)) / (6.0 times 10^(-7)) = 1.0 times 10^4 $
    本です。板だけを 300 m/s で遠ざけると $beta = 1.0 times 10^(-6)$ です。1次の近似で平方根は約 $1 - beta$ なので、縞の数は $1.0 times 10^4 times 1.0 times 10^(-6) = 0.010$ 本だけ減ります。
    #kotae[どちらも $(n - 1) d f' \/ c$ で等しい。縞の数は、どの系で数えても同じだから。\ 止まった板で $1.0 times 10^4$ 本、遠ざけると $0.010$ 本減る。]

    #strong[(4)]　この人は、(3) と同じ計算で、$beta = 1.0 times 10^(-4)$ として $1.0 times 10^4 times 1.0 times 10^(-4) = 1.0$ 本としました。S で測った光の振動数が、地球が止まっているときと同じままだと考えたのです。

    1つ目の説明は、特殊相対性原理です。実験のあいだ、地球の実験室はよい近似で慣性系とみなせます。その系では、光源も板も装置も止まっています。物理法則はどの慣性系でも同じ形なので、縞の数は、止まった板の $(n - 1) d f_0 \/ c$ 本です（$f_0$ は光源の系での振動数）。地球の速さは、どこにも入りません。

    2つ目は、S での計算です。S では、板だけでなく光源も、光の進む向きに動いています。前へ出た光は、近づく光源の光なので、振動数が上がります。板での遅れは、(1) のとおり短くなります。
    $ f = f_0 sqrt((1 + beta) / (1 - beta)), quad T = ((n - 1) d) / c sqrt((1 - beta) / (1 + beta)) $
    かけると2つの平方根が打ち消し合い、$f T = (n - 1) d f_0 \/ c$ となって、$beta$ が消えます。
    #kotae[板の動きだけを数え、光源の動きを忘れた計算。\ 地球の系では全部が止まっている。S では、振動数と遅れの変化が打ち消し合う。]
  ]
  #verify(
    unit: [$(n - 1) d \/ c$ は m を m/s で割るので s です。$f T$ は（1/s）×s で、単位のない数です。],
    limit: [$n = 1$（板がないのと同じ）なら、$T$ はどの $beta$ でも0です。$beta = 0$ なら $T = T'$ です。$beta -> 1$ では $T -> 0$ で、光とほとんど一緒に逃げる板は、S で測ると光をほとんど遅らせません。],
    number: [図1の $beta = 0.30$、$n = 2.0$、$d = 1$ で確かめます。$gamma approx 1.048$ なので、出るできごとは $c t approx 2.41$、$x approx 1.68$ で、差は約 0.73 です。式では $sqrt(0.70 \/ 1.30) approx 0.73$ で、一致します。],
  )
  #pitfall[
    #slip([S での遅れを、縮んだ厚さだけを使って $(n - 1) d \/ (gamma c)$ とする], [S では、板の中の光の速さは $c \/ n$ ではなく、板の出口も逃げていきます。], [300 m/s のときの縞の変化が $5 times 10^(-9)$ 本となり、正しい 0.010 本とまったく違います。(2) の道で通りぬける時間を求めると、食い違いに気づけます。])
    #slip([S での真空の光が進む距離を、板の厚さ $d \/ gamma$ とする], [光が板に入ってから出るまでに、板も動いています。比べる場所は、板から出た場所 $x = gamma d (1 + beta n)$ です。], [$n = 1$ を入れると、遅れが $gamma d beta (1 + beta) \/ c$ となって、板がないのに0になりません。])
    #slip([(3) で、S の振動数 $f$ と S′ の遅れ $T'$ をかける], [かけ算をする2つの量は、同じ系で測ったものでなければなりません。], [板をどんな速さで動かしても、縞の数がまったく変わらないことになります。$f' T'$ や $f T$ と比べると、合いません。])
  ]
  #further[
    この結果は、マイケルソン-モーリーの実験で縞が動かなかったことと、同じ考えで説明できます。装置の中にガラスや水を入れても、全部が一緒に動いているかぎり、装置を回しても縞は動きません。縞が動くのは、水だけを流すように、装置の一部がほかの部分に対して動くときです。
  ]
]
