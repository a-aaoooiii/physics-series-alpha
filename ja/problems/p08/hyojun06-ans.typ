#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：f1 = (1, 1)、f2 = (−1, 2) と、相棒 g1 = (2, 1)/3、g2 = (−1, 1)/3
#let fig-mate = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.75
  let Q(x, y) = (x * k, y * k)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(Q(-1.35, 0), Q(1.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(0, -0.3), Q(0, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(1.53, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(Q(0, 2.18), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 直角の印：u と v の向き（どちらも単位ベクトル）
  let sq(ux, uy, vx, vy, r) = {
    line(Q(ux * r, uy * r), Q((ux + vx) * r, (uy + vy) * r), Q(vx * r, vy * r), stroke: (paint: c.ink, thickness: 0.5pt))
  }
  let (r5, r2) = (calc.sqrt(5), calc.sqrt(2))
  sq(2 / r5, 1 / r5, -1 / r5, 2 / r5, 0.25)
  sq(1 / r2, 1 / r2, -1 / r2, 1 / r2, 0.12)
  arr((0, 0), Q(1, 1), color: c.blue, w: 1.4pt)
  arr((0, 0), Q(-1, 2), color: c.blue, w: 1.4pt)
  arr((0, 0), Q(2 / 3, 1 / 3), color: c.orange, w: 1.4pt)
  arr((0, 0), Q(-1 / 3, 1 / 3), color: c.orange, w: 1.4pt)
  content(Q(1.05, 1.05), anchor: "south-west", lab(fill: c.blue)[$bold(f)_1$])
  content(Q(-1.05, 2.02), anchor: "south-east", lab(fill: c.blue)[$bold(f)_2$])
  content(Q(0.71, 0.33), anchor: "west", lab(fill: c.orange)[$bold(g)_1$])
  content(Q(-0.38, 0.36), anchor: "east", lab(fill: c.orange)[$bold(g)_2$])
})

// 図2：x = (1, 4) = 2 f1 + f2。x と f2 の平行四辺形（橙、面積6）と、f1 と f2 の平行四辺形（青、面積3）。底辺 f2 が共通で、高さが2倍
#let fig-area = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.82
  let Q(x, y) = (x * k, y * k)
  // 底辺 f2 をのばした直線
  line(Q(-2.55, 5.1), Q(0.5, -1.0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line(Q(0, 0), Q(1, 4), Q(0, 6), Q(-1, 2), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  line(Q(0, 0), Q(1, 1), Q(0, 3), Q(-1, 2), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  // f1 の先と x の先を通る、f2 に平行な直線
  line(Q(1, 4), Q(2.75, 0.5), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  line(Q(1.12, 0.76), Q(1.75, -0.5), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  // 高さ（原点を通り f2 に垂直な向き (2, 1)）：f1 の先まで 3/5·(2, 1)、x の先まで 6/5·(2, 1)
  line(Q(0, 0), Q(2.4, 1.2), stroke: (paint: c.red, thickness: 0.9pt))
  circle(Q(1.2, 0.6), radius: 0.05, fill: c.red, stroke: none)
  circle(Q(2.4, 1.2), radius: 0.05, fill: c.red, stroke: none)
  content(Q(2.56, 1.2), anchor: "west", lab(size: 8pt, fill: c.red)[高さは2倍])
  arr((0, 0), Q(1, 1), color: c.blue, w: 1.3pt)
  arr((0, 0), Q(-1, 2), color: c.blue, w: 1.3pt)
  arr((0, 0), Q(1, 4), color: c.orange, w: 1.3pt)
  arr(Q(1, 1), Q(2, 2), color: c.blue, w: 0.8pt)
  arr(Q(2, 2), Q(1, 4), color: c.blue, w: 0.8pt)
  content(Q(1.14, 0.98), anchor: "west", lab(fill: c.blue)[$bold(f)_1$])
  content(Q(-1.08, 1.95), anchor: "east", lab(fill: c.blue)[$bold(f)_2$])
  content(Q(1.08, 4.08), anchor: "south-west", lab(fill: c.orange)[$bold(x)$])
  content(Q(2.08, 2.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$2 bold(f)_1$])
  content(Q(-0.18, 1.72), anchor: "center", lab(size: 8pt, fill: c.blue)[面積3])
  content(Q(-0.62, 4.1), anchor: "east", lab(size: 8pt, fill: c.orange)[面積6])
  content(Q(-0.12, -0.12), anchor: "north-east", lab[O])
})

#solution([6], level: "hyojun", title: [斜めの基底にも、成分を取り出す相棒がいる], aim: [逆行列の行を、成分を取り出すベクトルとして読むこと。成分を、内積・面積の比・体積の比の3通りで見ること。], fuda: "8-5, 8-6, 8-7, 4-3", back: [第5節の行列式（向きつきの面積）と列の性質、第6節の逆行列、第7節の正規直交基底での成分、第4巻第3節の外積とスカラー三重積])[
  #plan[
    $c_1$ だけを取り出すには、$bold(x) = c_1 bold(f)_1 + c_2 bold(f)_2$ から、$c_2 bold(f)_2$ を消してしまえばよいはずです。$bold(f)_2$ に直交するベクトルとの内積をとれば、$c_2$ の項は消えます。相棒 $bold(g)_1$ は、そのためのベクトルです。

    面積の比でも成分を取り出せます。$bold(f)_2$ を1つの辺とする平行四辺形の面積は、もう1つの辺に $bold(f)_2$ の何倍かを足しても変わりません。空間では、$bold(f)_2$ と $bold(f)_3$ の両方に直交する向きが要ります。
  ]
  #solve[
    #strong[(1)]　行列の積の $(i, j)$ 成分は、左の行列の $i$ 行目と、右の行列の $j$ 列目を順にかけて足したもの、つまり内積です。$P^(-1)$ の $i$ 行目をベクトルと見て $bold(h)_i$ と書くと、$P^(-1) P = I$ は
    $ bold(h)_i dot bold(f)_j = delta_(i j) $
    と読めます。これは、相棒の条件そのものです。

    条件を満たすベクトルは、ほかにはありません。$bold(g)_1$、$bold(g)_2$ を行に並べた行列を $G$ とすると、条件は $G P = I$ です。右から $P^(-1)$ をかけると $G = P^(-1)$ なので、相棒は $P^(-1)$ の行に決まります。

    2行2列の逆行列の公式で計算します。$det P = 1 times 2 - (-1) times 1 = 3$ なので
    $ P = mat(1, -1; 1, 2), quad P^(-1) = 1 / 3 mat(2, 1; -1, 1) $
    です。4つの矢印を描くと、図1のようになります。$bold(g)_1$ は $bold(f)_2$ に、$bold(g)_2$ は $bold(f)_1$ に直交しています。
    #kotae[$P^(-1) P = I$ の成分が、相棒の条件と同じ式だから。\ $bold(g)_1 = (2, 1) \/ 3$、$bold(g)_2 = (-1, 1) \/ 3$。]

    #zu([1], fig-mate, [基底 $bold(f)_1$、$bold(f)_2$（青）と、相棒 $bold(g)_1$、$bold(g)_2$（橙）。直角の印は、$bold(g)_1$ と $bold(f)_2$、$bold(g)_2$ と $bold(f)_1$ が直交することを表す。])

    #strong[(2)]　$bold(x) = c_1 bold(f)_1 + c_2 bold(f)_2$ の両辺と $bold(g)_1$ の内積をとります。
    $ bold(g)_1 dot bold(x) = c_1 (bold(g)_1 dot bold(f)_1) + c_2 (bold(g)_1 dot bold(f)_2) = c_1 times 1 + c_2 times 0 = c_1 $
    同じように、$bold(g)_2 dot bold(x) = c_2$ です。$bold(x) = (1, 4)$ では
    $ c_1 = (2 times 1 + 1 times 4) / 3 = 2, quad c_2 = (-1 times 1 + 1 times 4) / 3 = 1 $
    です。$2 (1, 1) + (-1, 2) = (1, 4)$ で、たしかに $bold(x)$ に戻ります。

    $bold(f)_1$ との内積では、次のようになります。
    $ bold(f)_1 dot bold(x) = c_1 (bold(f)_1 dot bold(f)_1) + c_2 (bold(f)_1 dot bold(f)_2) = 2 c_1 + c_2 $
    $bold(f)_1$ と $bold(f)_2$ が直交していない（$bold(f)_1 dot bold(f)_2 = 1$）ので、$c_2$ の項が消えずに混ざります。1つの内積から、2つの未知数を分けることはできません。
    #kotae[$c_1 = 2$、$c_2 = 1$。\ $bold(f)_1 dot bold(x) = 2 c_1 + c_2$ のように、直交しない $bold(f)_2$ の分が混ざるから。]

    #strong[(3)]　$det(bold(x), bold(f)_2)$ の1列目に、$bold(x) = c_1 bold(f)_1 + c_2 bold(f)_2$ を入れます。ある列から別の列の何倍かを引いても、行列式は変わらないので、1列目から2列目の $c_2$ 倍を引けます。残った1列目の $c_1$ 倍は、外に出せます。
    $ det(bold(x), bold(f)_2) = det(c_1 bold(f)_1, bold(f)_2) = c_1 det(bold(f)_1, bold(f)_2) $
    $bold(f)_1$ と $bold(f)_2$ は1次独立なので、$det(bold(f)_1, bold(f)_2) != 0$ です。両辺をこれで割ると、問題文の式になります。

    $bold(x) = (1, 4)$ では、$det(bold(x), bold(f)_2) = 1 times 2 - (-1) times 4 = 6$、$det(bold(f)_1, bold(f)_2) = 3$ で、$c_1 = 6 \/ 3 = 2$ です。

    図2で、2つの平行四辺形は、底辺 $bold(f)_2$ が共通です。面積の比は、高さの比になります。$bold(x)$ は $bold(f)_1$ の向きに2つ、$bold(f)_2$ の向きに1つ進んだ点です。$bold(f)_2$ の向きに進んでも、底辺からの高さは変わりません。だから高さは $bold(f)_1$ のちょうど2倍で、この2が $c_1$ です。
    #kotae[$bold(x)$ から $c_2 bold(f)_2$ を引いても行列式は変わらないから。$c_1$ は、底辺 $bold(f)_2$ が共通の平行四辺形の面積の比 $6 \/ 3 = 2$。]

    #zu([2], fig-area, [底辺 $bold(f)_2$ が共通の、2つの平行四辺形。青は $bold(f)_1$ と作る面積3、橙は $bold(x)$ と作る面積6。赤い線は底辺に垂直で、$bold(x)$ の高さは $bold(f)_1$ の高さの2倍。])

    #strong[(4)]　$c_1$ だけを残すには、$bold(f)_2$ と $bold(f)_3$ の両方に直交するベクトルと内積をとります。そのようなベクトルは、外積で作れます。
    $ bold(f)_2 times bold(f)_3 = (2 times 1 - 0 times 1, space 0 times 0 - 1 times 1, space 1 times 1 - 2 times 0) = (2, -1, 1) $
    $bold(x) = c_1 bold(f)_1 + c_2 bold(f)_2 + c_3 bold(f)_3$ の両辺と、このベクトルの内積をとると、$c_2$ と $c_3$ の項は消えます。
    $ bold(x) dot (bold(f)_2 times bold(f)_3) = c_1 bold(f)_1 dot (bold(f)_2 times bold(f)_3) $
    左辺は $2 - 1 + 5 = 6$、右辺は $c_1 (2 - 0 + 1) = 3 c_1$ なので、$c_1 = 2$ です。

    右辺の $bold(f)_1 dot (bold(f)_2 times bold(f)_3)$ は、3つのベクトルが作る平行六面体の体積（向きつき）です。(3) の面積の比が、ここでは体積の比 $6 \/ 3$ になりました。空間での相棒は $bold(g)_1 = (2, -1, 1) \/ 3$ です。
    #kotae[$bold(f)_2 times bold(f)_3 = (2, -1, 1)$ との内積をとって、$c_1 = 6 \/ 3 = 2$。]

    #strong[(5)]　$bold(g)_i = bold(f)_i$ なら、相棒の条件 $bold(g)_i dot bold(f)_j = delta_(i j)$ は $bold(f)_i dot bold(f)_j = delta_(i j)$ となります。これは、正規直交基底の定義です。逆に、正規直交基底なら、$bold(f)_i$ 自身が相棒の条件を満たします。相棒はただ1組なので、$bold(g)_i = bold(f)_i$ です。

    このとき (2) の式は $c_i = bold(f)_i dot bold(x)$ となり、正規直交基底で成分を取り出す、よく知っている式に戻ります。
    #kotae[正規直交基底のとき。$c_i = bold(f)_i dot bold(x)$ となり、成分は基底のベクトルとの内積になる。]
  ]
  #verify(
    unit: [$bold(g)_i dot bold(f)_j$ は単位のない数なので、$bold(f)_j$ が m なら、$bold(g)_i$ の単位は 1/m です。$bold(x)$ も m なら、$c_i = bold(g)_i dot bold(x)$ には単位がなく、「$bold(f)_i$ の何倍か」を表すことと合います。],
    limit: [$bold(f)_2$ の向きを $bold(f)_1$ に近づけると、$det(bold(f)_1, bold(f)_2) -> 0$ で、これで割る相棒は限りなく長くなります。2つがほとんど平行な基底では、$bold(x)$ を少し変えただけで成分が大きく変わることを表しています。],
    number: [(4) を、3つとも求めて確かめます。$bold(x) - 2 bold(f)_1 = (-1, 1, 3)$ で、これは $-bold(f)_2 + 3 bold(f)_3 = (-1, -2 + 3, 3)$ と一致します。$c_1 = 2$、$c_2 = -1$、$c_3 = 3$ です。],
  )
  #pitfall[
    #slip([$c_1$ を $bold(f)_1 dot bold(x) \/ abs(bold(f)_1)^2 = 5 \/ 2$ とする], [大きさの2乗で割るこの式は、直交する基底でだけ成り立ちます。ここでは $bold(f)_1 dot bold(f)_2 = 1$ で、直交していません。], [$c_2$ も同じように求めると $7 \/ 5$ です。$2.5 bold(f)_1 + 1.4 bold(f)_2 = (1.1, 5.3)$ となり、$(1, 4)$ に戻りません。])
    #slip([$P^(-1)$ の列を相棒と考えて、$bold(g)_1 = (2, -1) \/ 3$ とする], [$P^(-1) P$ の計算で $P$ の列と内積をとるのは、$P^(-1)$ の行です。], [$bold(f)_2$ との内積をとると、$(2 times (-1) + (-1) times 2) \/ 3 = -4 \/ 3$ で、0になりません。相棒を求めたら、4つの条件のうち0になる2つを確かめると安心です。])
  ]
  #further[
    成分の数がいくつでも、$P^(-1)$ の行が相棒になります。結晶の中の原子は、直交するとは限らない3つのベクトルに沿って、くり返し並んでいます。その相棒を $2 pi$ 倍したベクトルの組み合わせが、結晶に当てたX線の強め合う向きを決めます。これを扱うのが、第52巻第2節「逆格子」です。
  ]
]
