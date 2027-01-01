#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 3つの円弧がつながって1つの円になる。(b) 斜辺を取り去ったときの電場の向き
// 3:4:5 の直角三角形。直角の頂点が原点、r0 = 1、中心 (1, 1)
#let (VA, VB, VC) = ((4, 0), (0, 3), (0, 0))
#let tri-arc(a0, a1, col, ds) = curve(t => (1 + calc.cos(t * 1deg), 1 + calc.sin(t * 1deg)), a0, a1, stroke: (paint: col, thickness: 2.4pt, dash: ds))
#let fig-tri = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  for v in (VA, VB, VC) { line((1, 1), v, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  line(VC, VA, stroke: (paint: c.blue, thickness: 1.5pt))
  line(VA, VB, stroke: (paint: c.red, thickness: 1.5pt))
  line(VB, VC, stroke: (paint: c.green, thickness: 1.5pt))
  // 辺を見込む角の範囲：A の向き −18.43°、B の向き 116.57°、直角の頂点の向き 225°
  tri-arc(-18.43, 116.57, c.red, none)
  tri-arc(116.57, 225, c.green, none)
  tri-arc(225, 341.57, c.blue, none)
  circle((1, 1), radius: 0.05, fill: c.ink, stroke: none)
  content((0.94, 1.02), anchor: "south-east", lab[P])
  line((1, 1), (1, 0), stroke: (paint: c.ink, thickness: 0.5pt))
  content((1.08, 0.5), anchor: "west", lab[$r_0$])
  curve(t => (1 + 0.32 * calc.cos(t * 1deg), 1 + 0.32 * calc.sin(t * 1deg)), -18.43, 116.57, stroke: (paint: c.ink, thickness: 0.5pt))
  content((1.27, 1.27), anchor: "west", lab(size: 8pt)[$135 degree$])
})
#let fig-dir = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  for v in (VA, VB) { line((1, 1), v, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  line(VA, VB, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  line(VC, VA, stroke: (paint: c.blue, thickness: 1.5pt))
  line(VB, VC, stroke: (paint: c.green, thickness: 1.5pt))
  content((2.75, 1.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[取り去った辺])
  // 電場：2等分線の向き 49.07°
  arr((1, 1), (1 + 1.75 * calc.cos(49.07deg), 1 + 1.75 * calc.sin(49.07deg)), color: c.orange, w: 1.6pt)
  content((1 + 1.85 * calc.cos(49.07deg), 1 + 1.85 * calc.sin(49.07deg)), anchor: "south-west", lab(fill: c.orange)[電場])
  // 半分ずつの角
  curve(t => (1 + 0.42 * calc.cos(t * 1deg), 1 + 0.42 * calc.sin(t * 1deg)), -18.43, 49.07, stroke: (paint: c.ink, thickness: 0.5pt))
  curve(t => (1 + 0.5 * calc.cos(t * 1deg), 1 + 0.5 * calc.sin(t * 1deg)), 49.07, 116.57, stroke: (paint: c.ink, thickness: 0.5pt))
  content((1.46, 1.08), anchor: "west", lab(size: 8pt)[$67.5 degree$])
  content((0.98, 1.54), anchor: "south", lab(size: 8pt)[$67.5 degree$])
  circle((1, 1), radius: 0.05, fill: c.ink, stroke: none)
  content((0.92, 0.95), anchor: "north-east", lab[P])
})

#solution([2], level: "hyojun", title: [三角形の針金の中に、電場が0の点がある], aim: [まっすぐな針金の電場を、同じ角をおおう円弧の電場に置きかえること。置きかえた図の対称性から、積分をせずに電場が0になる点を見つけること。], fuda: "17-3", back: [第3節の線電荷の電場（打ち消し合う成分を先に見つける）])[
  #plan[
    針金の遠い部分は、P からの距離が大きいので電場は弱くなります。けれども、同じ小さな角の範囲に入る針金の長さは、遠いほど長くなります。この2つがちょうど打ち消し合うことを、(1) で示します。すると、まっすぐな針金を円弧に取りかえてよいので、三角形の問題が、円の問題に変わります。
  ]
  #solve[
    #strong[(1)]　P から針金への垂線の向きを基準にして、角 $beta$ と $beta + dif beta$ のあいだの向きにある部分を比べます。

    針金のほうは、この部分までの距離が $ell = s \/ cos beta$ です。P から見て角 $dif beta$ をおおう長さは、視線に垂直にはかれば $ell dif beta$ です。針金は、視線に垂直な向きから $beta$ だけ傾いているので、針金にそった長さは $ell dif beta \/ cos beta$ になります。したがって、P につくる電場の大きさは
    $ 1 / (4 pi epsilon_0 ell^2) times (lambda ell dif beta) / (cos beta) = (lambda dif beta) / (4 pi epsilon_0 ell cos beta) = (lambda dif beta) / (4 pi epsilon_0 s) $
    です。最後に、$ell cos beta = s$ を使いました。

    円弧のほうは、距離が $s$、長さが $s dif beta$ なので、電場の大きさは
    $ 1 / (4 pi epsilon_0 s^2) times lambda s dif beta = (lambda dif beta) / (4 pi epsilon_0 s) $
    です。2つは同じ大きさです。向きも、どちらも「その部分から P へ向かう向き」をのばしたもので、同じです。角の範囲をこまかく分けて、すべての部分で足し合わせれば、針金の電場と円弧の電場は等しくなります。
    #kotae[同じ角 $dif beta$ の部分がつくる電場は、どちらも大きさ $lambda dif beta \/ (4 pi epsilon_0 s)$ で、向きも同じ。だから合計も等しい。]

    #strong[(2)]　(1) から、円弧の電場を求めれば十分です。角を、見込む角 $psi$ の2等分線から測り直して $gamma$ とします。$gamma$ の範囲は $-psi \/ 2$ から $psi \/ 2$ までです。$gamma$ と $-gamma$ の部分を組にすると、2等分線に垂直な成分は打ち消し合います。残るのは2等分線にそう成分（$cos gamma$ 倍）です。
    $ E = integral_(-psi\/2)^(psi\/2) (lambda cos gamma) / (4 pi epsilon_0 s) dif gamma = lambda / (4 pi epsilon_0 s) times 2 sin psi / 2 = lambda / (2 pi epsilon_0 s) sin psi / 2 $
    #kotae[大きさは $lambda sin (psi \/ 2) \/ (2 pi epsilon_0 s)$。向きは、見込む角 $psi$ の2等分線にそって、針金から遠ざかる向き。]

    #strong[(3)]　3つの辺に内側から接する円の中心を P、半径を $r_0$ とします。P から3つの辺までの距離は、どれも $r_0$ です。そこで (1) を使って、3本の針金を、P を中心とする半径 $r_0$ の円弧に、1本ずつ置きかえます。3つの円弧は、同じ円の上に並びます。

    P は三角形の内側にあるので、P と3つの頂点を結ぶと、P のまわりの $360 degree$ は、3つの辺を見込む角に、重なりもすき間もなく分かれます（図2(a)）。つまり、3つの円弧はつながって、ちょうど1つの円になります。

    一様に帯電した円の中心では、向かい合う部分の電場が同じ大きさで逆向きなので、すべて打ち消し合います。したがって、P の電場は0です。三角形の形については、P が内側にあって3つの辺から等しい距離にあることしか使っていないので、どんな三角形でも成り立ちます。
    #kotae[3本の針金は、P を中心とする半径 $r_0$ の円弧3つに置きかえられ、合わせてちょうど1つの円になる。円の中心の電場は0。]

    #strong[(4)]　いちばん長い辺を見込む角 $psi$ を求めます。P は3つの辺から等しい距離にあるので、P と頂点を結ぶ線分は、頂点の角を2等分します。いちばん長い辺の両端の、三角形の角を $a$、$b$ とすると、直角三角形なので $a + b = 90 degree$ です。P と、この辺の両端がつくる三角形の角の和は $180 degree$ なので、$psi$ は次のように求まります。
    $ psi = 180 degree - (a + b) / 2 = 180 degree - 45 degree = 135 degree $

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig-tri, fig-dir,
        [(a) 3つの円弧が1つの円になる], [(b) いちばん長い辺を取り去ったとき],
      )
    }, [$3 : 4 : 5$ の直角三角形の針金。(a) 辺と同じ色の円弧が、その辺の代わりになる。(b) 残った2本の針金の電場は、取り去った辺を見込む角の2等分線にそって、取り去った辺のほうを向く。])

    3本そろっていれば、P の電場は0でした。だから、残る2本の電場は、取り去った1本の電場とちょうど逆向きで、同じ大きさです。大きさは、(2) の式に $s = r_0$ と $psi \/ 2 = 67.5 degree$ を入れて求めます。
    $ E = lambda / (2 pi epsilon_0 r_0) sin 67.5 degree approx 0.92 lambda / (2 pi epsilon_0 r_0) $
    取り去った針金の電場は、この辺から遠ざかる向きでした。残る2本の電場はその逆で、この辺のほうを向きます（図2(b)）。

    向きを描くときは、$135 degree$ の2等分線を使います。この辺に垂直な向きではありません。P から両端までの距離が違うので、2等分線は垂線から少し（約 $4 degree$）ずれます。
    #kotae[約 0.92 倍。向きは、取り去った辺を見込む角 $135 degree$ の2等分線にそって、取り去った辺のほうへ。]

    #strong[(5)]　長方形の辺の長さを $2 a$、$2 b$（$a != b$）とします。中心から辺までの距離は、向かい合う2辺ごとに $a$ と $b$ で、4辺から等しい距離にはありません。(1) で置きかえた円弧は、半径の違う円の一部になり、1つの円にはなりません。だから、(3) と同じ理由では説明できません。

    ここでは、対称性を使います。長方形を、中心のまわりに $180 degree$ 回すと、針金の並びはもとと重なります。並びが変わらないので、中心の電場も変わりません。一方、ベクトルを $180 degree$ 回すと、向きが逆になります。逆向きにしても変わらないベクトルは0だけなので、中心の電場は0です。
    #kotae[4辺すべてに内側から接する円がないので、(3) の理由は使えない。$180 degree$ 回しても並びが変わらないという対称性から0になる。]
  ]
  #verify(
    unit: [$lambda \/ (epsilon_0 s)$ は $("C/m") \/ ("C"^2"/(N" dot "m"^2")" times "m")$ で、N/C になります。$sin (psi \/ 2)$ には単位がありません。],
    limit: [針金を両側へ限りなくのばすと、見込む角 $psi$ は $180 degree$ に近づき、(2) の式は $lambda \/ (2 pi epsilon_0 s)$ になります。無限に長い直線の電場と合います。],
    number: [(4) を、残る2本から直接求めます。2本の円弧は、合わせて $360 degree - 135 degree = 225 degree$ をおおいます。円弧の式は $psi = 225 degree$ でも成り立ち、$sin 112.5 degree = sin 67.5 degree = 0.924$ なので、同じ大きさになります。],
  )
  #pitfall[
    #slip([(3) の点を、三角形の重心だと思ってしまう], [重心は、3つの辺から等しい距離にはありません。円弧に置きかえても、半径がばらばらで、1つの円になりません。], [$3 : 4 : 5$ の三角形の重心では、計算すると電場は0にならず、$lambda \/ (2 pi epsilon_0 r_0)$ の約 0.36 倍が残ります。])
    #slip([(2) で、$sin (psi \/ 2)$ ではなく $sin psi$ とする], [積分の範囲は、2等分線の両側に $psi \/ 2$ ずつです。(4) の答えは 0.71 倍になってしまいます。], [無限に長い直線（$psi = 180 degree$）を入れてみます。$sin 180 degree = 0$ で、電場が0になってしまいます。])
    #slip([(4) の電場を、取り去った辺に垂直に描く], [垂直になるのは、P が針金の両端から等しい距離にあるときだけです。], [大きさは変わらないので、数だけでは気づけません。図2(b) のように P と両端を結び、2つの角が等しいかを確かめます。])
  ]
  #further[
    (3) で使ったのは、「内側の1点が、すべての辺から等しい距離にある」ことだけです。だから、辺が4本でも5本でも、すべての辺に内側から接する円があれば、その中心の電場は0です。正多角形やひし形がその例です。長方形でも、正方形なら (3) と (5) の両方の理由で0になります。
  ]
]
