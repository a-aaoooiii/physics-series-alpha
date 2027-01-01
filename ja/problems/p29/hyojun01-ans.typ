#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S の時空図（V = 0.60c、w = 0.60c。目盛りは L0 = 300 m）。A の世界線 x = 0.6ct、前の端 x = 0.8 + 0.6ct、
// B の世界線 x = (1.2/1.36)ct。P = (2.5, 2.833)。S で P と同時の A は (1.7, 2.833)、S′ で同時の A は (1.25, 2.083)
#let fig-carry = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.36
  let v = 0.6
  let u = 1.2 / 1.36
  let tp = 17 / 6
  let P = (u * tp * s, tp * s)
  let As = (v * tp * s, tp * s)
  let Ap = (1.25 * s, 1.25 / 0.6 * s)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.25, 0), (3.25 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, 3.3 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.25 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.3 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  for k in (1, 2, 3) {
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$#(300 * k)$~m])
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#(300 * k)$~m])
  }
  // 列車の両端
  line((0, 0), (v * 3.2 * s, 3.2 * s), stroke: 1.2pt + c.blue)
  line((0.8 * s, 0), ((0.8 + v * 3.2) * s, 3.2 * s), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  content((v * 3.2 * s + 0.15, 3.2 * s + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[A（後ろの端）])
  content(((0.8 + v * 3.2) * s - 0.1, 3.2 * s + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[前の端])
  // B
  line((0, 0), P, stroke: 1.4pt + c.orange)
  content((1.62 * s, 1.62 / u * s - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[B])
  // 同時の線
  line(As, P, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  line(Ap, P, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  circle(P, radius: 0.075, fill: c.ink, stroke: none)
  circle(As, radius: 0.075, fill: c.blue, stroke: none)
  circle(Ap, radius: 0.075, fill: c.blue, stroke: none)
  content((P.at(0) + 0.14, P.at(1) - 0.02), anchor: "west", lab(size: 8pt)[P（B は 1.33 μs）])
  content((As.at(0) - 0.12, As.at(1)), anchor: "east", lab(size: 8pt)[A は 2.27 μs])
  content((Ap.at(0) - 0.12, Ap.at(1) + 0.06), anchor: "east", lab(size: 8pt)[A は 1.67 μs])
  line((3.6 * s, 1.62 * s), (3.6 * s + 0.7, 1.62 * s), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((3.6 * s + 0.8, 1.62 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[S で P と同時])
  line((3.6 * s, 1.3 * s), (3.6 * s + 0.7, 1.3 * s), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  content((3.6 * s + 0.8, 1.3 * s), anchor: "west", lab(size: 8pt, fill: c.green)[S′ で P と同時])
})

#solution([1], level: "hyojun", title: [走る列車の中で、時計を運ぶ], aim: [運んだ時計の進みを2つの慣性系で計算し、限りなくゆっくり運んでも消えない差が、同時性の相対性そのものだと読みとること。], fuda: "29-2, 29-4, 29-7", back: [第2節の時計のそろえ方と列車の思考実験、第4節の時間の遅れと長さの縮み、第7節の速度の合成])[
  #plan[
    S′ では、A は止まり、B だけが速さ $w$ で動きます。S では、A が速さ $V$、B がそれより少し速く動きます。どちらの系でも、「その系での時間」を先に求め、それを時間の遅れの式で時計の進みに直します。

    S での B の速さは速度の合成で、列車の長さは長さの縮みで求めます。S では前の端も逃げていくので、B が前の端に追いつくまでの時間を考えます。(4) では、「着いた瞬間」に A が指す時刻を、2人がどの瞬間で読んでいるかを比べます。
  ]
  #solve[
    #strong[(1)]　S′ では、列車は止まっていて長さは $L_0$ なので、B は時間 $L_0 \/ w$ で前の端に着きます。A は S′ に止まっているので、この時間をそのまま刻み、$L_0 \/ w$ を指します。B は速さ $w$ で動くので、進みは $sqrt(1 - w^2 \/ c^2)$ 倍です。B が遅れて指す時間 $delta'$ は、2つの差です。
    $ delta' = L_0 / w (1 - sqrt(1 - w^2 / c^2)) $
    このままでは、$w -> 0$ で $L_0 \/ w$ が大きくなり、かっこの中が0に近づくので、かけた結果がどうなるかがわかりません。そこで、分母と分子に $1 + sqrt(1 - w^2 \/ c^2)$ をかけます。分子は $1 - (1 - w^2 \/ c^2) = w^2 \/ c^2$ になり
    $ delta' = L_0 / w dot (w^2 \/ c^2) / (1 + sqrt(1 - w^2 \/ c^2)) = (L_0 w \/ c^2) / (1 + sqrt(1 - w^2 \/ c^2)) $
    です。分母は1より大きいので $delta' < L_0 w \/ c^2$ で、$w -> 0$ で $delta' -> 0$ です。
    #kotae[A は $L_0 \/ w$、B は $(L_0 \/ w) sqrt(1 - w^2 \/ c^2)$ を指す。差 $delta'$ は $L_0 w \/ c^2$ より小さく、$w -> 0$ で0に近づく。]

    #strong[(2)]　B は、S′ で $+x'$ の向きに速さ $w$ で動きます。S での速さ $u$ は、速度の合成の式から
    $ u = (w + V) / (1 + V w \/ c^2) $
    です。S では列車が動いているので、その長さは $L_0 \/ gamma$ に縮んでいます。B は、はじめ前の端より $L_0 \/ gamma$ だけ後ろにいて、前の端は速さ $V$ で逃げていきます。どちらも S で測った速さなので、差は引き算で、1秒あたり $u - V$ ずつ縮みます。
    $ u - V = (w + V - V - V^2 w \/ c^2) / (1 + V w \/ c^2) = (w (1 - V^2 \/ c^2)) / (1 + V w \/ c^2) = w / (gamma^2 (1 + V w \/ c^2)) $
    最後に、$1 - V^2 \/ c^2 = 1 \/ gamma^2$ を使いました。はじめの差 $L_0 \/ gamma$ をこれで割ると
    $ Delta t = (L_0 \/ gamma) / (u - V) = L_0 / gamma dot (gamma^2 (1 + V w \/ c^2)) / w = gamma L_0 / w (1 + (V w) / c^2) $
    となり、問題文の式になります。
    #kotae[速さは $u = (w + V) \/ (1 + V w \/ c^2)$。縮んだ長さ $L_0 \/ gamma$ を $u - V$ で割ると、問題文の $Delta t$ になる。]

    #strong[(3)]　A は S で速さ $V$ で動くので、進みは $Delta t$ の $1 \/ gamma$ 倍です。
    $ (Delta t) / gamma = L_0 / w (1 + (V w) / c^2) = L_0 / w + (V L_0) / c^2 $
    B の進みは $Delta t sqrt(1 - u^2 \/ c^2)$ です。根号の中を通分して展開すると、$2 V w \/ c^2$ の項が打ち消し合って
    $ 1 - u^2 / c^2 = ((1 + V w \/ c^2)^2 - (w + V)^2 \/ c^2) / (1 + V w \/ c^2)^2 = ((1 - V^2 \/ c^2)(1 - w^2 \/ c^2)) / (1 + V w \/ c^2)^2 $
    と、因数分解できます。平方根をとって $Delta t$ をかけると、$gamma$ と $1 + V w \/ c^2$ が約分されます。
    $ Delta t sqrt(1 - u^2 / c^2) = gamma L_0 / w (1 + (V w) / c^2) dot sqrt(1 - w^2 \/ c^2) / (gamma (1 + V w \/ c^2)) = L_0 / w sqrt(1 - w^2 / c^2) $
    これは、(1) で S′ から求めた B の進みと同じです。B の時計が出発から到着までに刻む時間は固有時なので、どの慣性系で計算しても同じでなければなりません。

    B が遅れて指す時間 $delta$ は、A の進みから B の進みを引いて
    $ delta = (V L_0) / c^2 + L_0 / w (1 - sqrt(1 - w^2 / c^2)) = (V L_0) / c^2 + delta' $
    です。$w -> 0$ で $delta'$ は0に近づきますが、$w$ を含まない $V L_0 \/ c^2$ は残ります。その値は、次のとおりです。
    $ (V L_0) / c^2 = (0.60 times 300 "m") / (3.0 times 10^8 "m/s") = 6.0 times 10^(-7) "s" = 0.60 "μs" $
    #kotae[A は $L_0 \/ w + V L_0 \/ c^2$、B は $(L_0 \/ w) sqrt(1 - w^2 \/ c^2)$ 進む。\ 差は $V L_0 \/ c^2 + delta'$ で、$w -> 0$ で $V L_0 \/ c^2 = 0.60$~μs に近づく。]

    #strong[(4)]　(1) と (3) で、B が着いたときに B 自身が指す時刻は同じです。違ったのは、「その瞬間に A が指す時刻」のほうです。A は、B の着いた前の端からは離れたところにあります。離れた A の針を「B が着いた瞬間」に読むには、着いたできごと P と#strong[同時]の、A の上のできごとを選ばなければなりません。
    #zu([1], fig-carry, [S の時空図（$V = 0.60 c$、$w = 0.60 c$、$L_0 = 300$~m の場合）。B が前の端に着くできごと P と同時の、A の上のできごとは、S（灰色の点線）と S′（緑の破線）で違う。])

    図1のように、P と同時の A のできごとは、S′ では $x'$ 軸に平行な線の上、S では水平な線の上にあります。S′ の人は、A が $L_0 \/ w$ を指すできごとと比べ、S の人は、それより $V L_0 \/ c^2$ だけあとのできごとと比べています。2人は同じ A の、違う瞬間の針を読んでいるので、どちらも正しいのです。ゆっくり運ぶと B の遅れ $delta'$ は消えますが、「同時」の食い違いは消えません。

    次に、光で合わせる場合です。S では、列車の真ん中から両端までは $L_0 \/ (2 gamma)$ です。後ろの端は光に向かって進み、前の端は光から逃げるので、光が届く時刻の差は
    $ (L_0 \/ 2 gamma) / (c - V) - (L_0 \/ 2 gamma) / (c + V) = L_0 / (2 gamma) dot (2 V) / (c^2 - V^2) = gamma (V L_0) / c^2 $
    です（$c^2 - V^2 = c^2 \/ gamma^2$ を使いました）。後ろの時計は、先に合わせられてから、前の時計が合わせられるまでに、この時間の $1 \/ gamma$ 倍だけ進みます。つまり、前の時計は $V L_0 \/ c^2$ だけ遅れて指します。(3) で $w -> 0$ としたときと、同じ値です。
    #kotae[「着いた瞬間」と同時の A の針が、S′ と S で違うから。\ 光で合わせても、前の端の時計は $V L_0 \/ c^2$ 遅れて指し、(3) の $w -> 0$ の値と一致する。]
  ]
  #verify(
    unit: [$V L_0 \/ c^2$ は、(m/s)·m を (m/s)² で割るので s です。$L_0 \/ w$ も s で、$V w \/ c^2$ には単位がありません。],
    limit: [$V = 0$ とすると、(3) の差は $delta'$ だけになり、(1) に戻ります。列車が止まっていれば、2人は同じ慣性系にいます。],
    number: [図1の $w = 0.60 c$ の場合です。$u = 1.20 c \/ 1.36 approx 0.8824 c$ で、縮んだ長さ 240 m を $u - V$ で割ると、$Delta t approx 2.83$~μs です。A はその0.80倍の約 2.27 μs、B は約 1.33 μs 進み、差は約 0.93 μs です。$V L_0 \/ c^2$ の 0.60 μs と、$delta'$ の約 0.33 μs の和になっています。],
  )
  #pitfall[
    #slip([S での列車の長さを、縮めずに $L_0$ とする], [S では列車が動いているので、同時に測った長さは $L_0 \/ gamma$ です。], [$w -> 0$ の遅れが 0.75 μs と出ます。B の進みも (1) の $gamma$ 倍になり、「B の時計の進みはどの系で計算しても同じ」ことと合いません。])
    #slip([S での B の速さを、足し算で $V + w$ とする], [S′ で測った速さ $w$ を S の速さに直すには、速度の合成の式が要ります。], [$w -> 0$ の差は正しい値になるので、答えからは気づけません。しかし、$w$ が小さいときの B の進みは、$V = 0.60 c$ なら (1) の0.64倍しかありません。])
    #slip([「ゆっくり運べば時間の遅れは消えるから、S でも差は0」とする], [S では、A と B の進み方の差は、1秒あたり $w$ にほぼ比例します。運ぶ時間は $1 \/ w$ に比例してのびるので、かけ合わせると0になりません。], [S′ では1秒あたりの遅れが $w^2$ に比例するので、$1 \/ w$ をかけても0に近づきます。$w$ が何乗で入るかを比べます。])
  ]
  #further[
    前の端で合わせた時計を後ろの端へゆっくり運ぶと、S では、運ぶ時計のほうが列車よりわずかに遅く動き、$V L_0 \/ c^2$ だけ#strong[進んで]指します。後ろの時計が進んでいることと、前の時計が遅れていることは同じなので、どちら向きに運んでも、結論は変わりません。
  ]
]
