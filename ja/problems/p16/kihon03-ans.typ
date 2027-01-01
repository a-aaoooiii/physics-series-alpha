#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 原点と辺が作る三角形、(b) 囲む長方形と角の三角形。10 m を 0.52 cm で描く
#let k03-P = ((0, 0), (4, 0), (6, 3), (3, 6), (-1, 4))
#let k03-pt(p, t, an, dx, dy) = cetz.draw.content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, t))
#let fig-k03a = cetz.canvas(length: 0.56cm, {
  import cetz.draw: *
  let P = k03-P
  let names(ox) = {
    k03-pt((ox + 0, 0), [O], "north", 0, -0.15); k03-pt((ox + 4, 0), [P], "north", 0, -0.15)
    k03-pt((ox + 6, 3), [Q], "west", 0.15, 0); k03-pt((ox + 3, 6), [R], "south", 0, 0.12); k03-pt((ox - 1, 4), [S], "east", -0.15, 0)
  }
  // (a)
  line(P.at(0), P.at(1), P.at(2), close: true, fill: c.green-l, stroke: none)
  line(P.at(0), P.at(2), P.at(3), close: true, fill: c.blue-l, stroke: none)
  line(P.at(0), P.at(3), P.at(4), close: true, fill: c.orange-l, stroke: none)
  line(P.at(0), P.at(2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(P.at(0), P.at(3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(..P, close: true, stroke: (paint: c.ink, thickness: 1.1pt))
  content((3.35, 0.85), lab(size: 8pt)[600])
  content((3.0, 3.0), lab(size: 8pt)[1350])
  content((0.6, 3.6), lab(size: 8pt)[900])
  names(0)
  content((2.5, -1.3), anchor: "north", lab[(a) 原点 O と辺が作る三角形])
  // (b)
  let ox = 11.2
  let sh(p) = (p.at(0) + ox, p.at(1))
  for tri in (((4, 0), (6, 0), (6, 3)), ((6, 3), (6, 6), (3, 6)), ((3, 6), (-1, 6), (-1, 4)), ((-1, 4), (-1, 0), (0, 0))) {
    line(..tri.map(sh), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  }
  line(..P.map(sh), close: true, fill: c.green-l, stroke: (paint: c.ink, thickness: 1.1pt))
  content(sh((5.35, 0.95)), lab(size: 8pt)[300])
  content(sh((5.1, 5.15)), lab(size: 8pt)[450])
  content(sh((0.3, 5.45)), lab(size: 8pt)[400])
  line(sh((-0.72, 1.4)), sh((-1.5, 1.4)), stroke: (paint: c.sub, thickness: 0.4pt))
  content(sh((-1.6, 1.4)), anchor: "east", lab(size: 8pt)[200])
  content(sh((2.6, 3.0)), lab(size: 8pt)[2850])
  content(sh((2.5, -1.3)), anchor: "north", lab[(b) 囲む長方形（70 m $times$ 60 m）])
})

// 図3：A→B→D→C→A の8の字の道。10 m を 1 cm で描く
#let fig-k03b = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let (A, B, C, D, M) = ((0, 0), (4, 0), (4, 2), (0, 2), (2, 1))
  line(A, B, M, close: true, fill: c.blue-l, stroke: none)
  line(M, D, C, close: true, fill: c.red-l, stroke: none)
  line(A, B, D, C, close: true, stroke: (paint: c.ink, thickness: 1.1pt))
  let m(p, q, u) = (p.at(0) + u * (q.at(0) - p.at(0)), p.at(1) + u * (q.at(1) - p.at(1)))
  for (p, q, u) in ((A, B, 0.45), (B, D, 0.2), (B, D, 0.7), (D, C, 0.45), (C, A, 0.2), (C, A, 0.7)) { arr(m(p, q, u), m(p, q, u + 0.1), color: c.ink, w: 1.1pt, s: 0.6) }
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[A $(0, 0)$])
  content((4.1, 0), anchor: "west", lab(size: 8pt)[B $(40, 0)$])
  content((4.1, 2), anchor: "west", lab(size: 8pt)[C $(40, 20)$])
  content((-0.1, 2), anchor: "east", lab(size: 8pt)[D $(0, 20)$])
  content((2, 0.24), lab(size: 8pt, fill: c.blue)[反時計回り $+200$])
  content((2, 1.76), lab(size: 8pt, fill: c.red)[時計回り $-200$])
  circle(M, radius: 0.05, fill: c.ink, stroke: none)
  content((2.3, 1), anchor: "west", lab(size: 8pt)[M $(20, 10)$])
})

#solution([3], level: "kihon", title: [歩いて測る、土地の面積], aim: [面積の線積分を、角の座標だけの計算に直し、「符号つきの三角形の足し算」として読むこと。], fuda: "16-3", back: [第3節のグリーンの定理と、縁をたどって面積を測る式])[
  #plan[線分は $x$ も $y$ もパラメータの1次式なので、線積分がすぐに計算できます。出てきた $x_1 y_2 - x_2 y_1$ は、外積の $z$ 成分と同じ形で、原点と2点が作る三角形の面積の2倍です。(3) は、原点をずらしたときに増える項が、一様な場の循環になることに注目します。]
  #solve[
    #strong[(1)]　線分を、$0 <= t <= 1$ として
    $ x = x_1 + (x_2 - x_1) t, quad y = y_1 + (y_2 - y_1) t $
    と表します。$dif x = (x_2 - x_1) dif t$、$dif y = (y_2 - y_1) dif t$ なので
    $ x dif y - y dif x = [(x_1 + (x_2 - x_1) t)(y_2 - y_1) - (y_1 + (y_2 - y_1) t)(x_2 - x_1)] dif t $
    です。$t$ を含む項は、どちらも $(x_2 - x_1)(y_2 - y_1) t$ なので、引くと消えます。残りを展開すると
    $ x_1 (y_2 - y_1) - y_1 (x_2 - x_1) = x_1 y_2 - x_2 y_1 $
    です（$x_1 y_1$ の項は打ち消します）。これは $t$ によらないので、$t$ で0から1まで積分しても同じ値で、$1 \/ 2$ をかけたものが符号つき面積です。

    2つの位置ベクトル $(x_1, y_1, 0)$ と $(x_2, y_2, 0)$ の外積の $z$ 成分が、ちょうど $x_1 y_2 - x_2 y_1$ です。外積の大きさは、2つのベクトルが作る平行四辺形の面積なので、その半分は、原点と線分の両端を角とする三角形の面積です。原点から見て反時計回りに進む線分なら正、時計回りなら負、原点を通る直線にそって進むなら0です。
    #kotae[符号つき面積は $(x_1 y_2 - x_2 y_1) \/ 2$。原点と線分の両端が作る三角形の面積で、原点から見て反時計回りに進むとき正、時計回りのとき負。]

    #strong[(2)]　5つの辺について、順に計算します（単位は m²）。
    - O→P：$(0 times 0 - 40 times 0) \/ 2 = 0$
    - P→Q：$(40 times 30 - 60 times 0) \/ 2 = 600$
    - Q→R：$(60 times 60 - 30 times 30) \/ 2 = 1350$
    - R→S：$(30 times 40 - (-10) times 60) \/ 2 = 900$
    - S→O：$((-10) times 0 - 0 times 40) \/ 2 = 0$

    合計は $600 + 1350 + 900 = 2850 space "m"^2$ です。O を通る2つの辺は、三角形がつぶれるので0です。残りの3つは、土地を O から3つの三角形に分けた面積になっています（図2(a)）。
    #zu([2], fig-k03a, [数は面積（m²）。(a) 土地は、O から見た3つの三角形に分かれる。(b) 土地を囲む長方形から、4つの角の三角形（灰色）を引く。])
    囲む長方形は、$x$ が $-10$ から 60 まで、$y$ が 0 から 60 までで、面積は $70 times 60 = 4200 space "m"^2$ です。角の4つの直角三角形の面積は、右下から反時計回りに
    $ (20 times 30) / 2 = 300, quad (30 times 30) / 2 = 450, quad (40 times 20) / 2 = 400, quad (10 times 40) / 2 = 200 $
    で、合計 1350 です（図2(b)）。$4200 - 1350 = 2850$ で、一致します。
    #kotae[各辺の符号つき面積は順に 0、600、1350、900、0 で、面積は $2850 space "m"^2$。長方形から引く方法でも同じ。]

    #strong[(3)]　新しい原点を点 $(p, q)$ とすると、新しい座標は $x - p$、$y - q$ です。$p$、$q$ は定数なので、$dif (x - p) = upright(d) x$、$dif (y - q) = upright(d) y$ です。新しい座標で計算した合計は
    $ 1 / 2 integral.cont_C ((x - p) dif y - (y - q) dif x) = 1 / 2 integral.cont_C (x dif y - y dif x) + 1 / 2 integral.cont_C (q dif x - p dif y) $
    です。増えた項は、どこでも同じベクトル $(q, -p, 0)$ をとる一様な場の循環です。閉じた道を1周すると、$x$ も $y$ ももとの値にもどるので、$integral.cont_C dif x = 0$、$integral.cont_C dif y = 0$ で、この項は0です。

    辺ごとに見ると、増えた項は $(q (x_2 - x_1) - p (y_2 - y_1)) \/ 2$ で、一般に0ではありません。けれども、1周分を足すと打ち消します。たとえば Q を原点にすると、符号つき面積は O→P から順に 600、0、0、900、1350 と入れかわりますが、合計は 2850 のままです。
    #kotae[ずれの項は一様な場の循環で、1周すると0になるから（辺ごとの符号つき面積は変わっても、足すと打ち消す）。]

    #strong[(4)]　記録した順に、(1) の式で計算します（単位は m²）。
    - A→B：$(0 times 0 - 40 times 0) \/ 2 = 0$
    - B→D：$(40 times 20 - 0 times 0) \/ 2 = 400$
    - D→C：$(0 times 20 - 40 times 20) \/ 2 = -400$
    - C→A：$(40 times 0 - 0 times 20) \/ 2 = 0$

    合計は0です。この順にたどると、2本の対角線 B→D と C→A が、真ん中の点 M で交わり、道は8の字になります（図3）。
    #zu([3], fig-k03b, [A→B→D→C→A の順にたどる道。下の三角形は反時計回り、上の三角形は時計回りに囲まれる。数は面積（m²）。])
    下の三角形 ABM は、内側を左に見て回るので $+200$ です（底辺 40 m、高さ 10 m）。上の三角形 MDC は、内側を右に見て回るので $-200$ です。面積の式は、囲む向きの符号をつけて足すので、同じ大きさの2つが打ち消します。
    #kotae[合計は0。道が8の字になり、反時計回りに囲む三角形（$+200$）と、時計回りに囲む三角形（$-200$）が打ち消すから。]
  ]
  #verify(
    limit: [(1) で2点が同じなら、$x_1 y_1 - x_1 y_1 = 0$ で、進まなければ面積は生じません。2点を入れかえる（逆向きに進む）と符号だけが変わり、線積分の性質と合います。],
    number: [土地の角を逆の順（時計回り）にたどると、各辺で符号が変わり、合計は $-2850$ です。式の値が負になったら、時計回りに記録したとわかります。],
  )
  #pitfall[
    - 最後の角から最初の角へもどる辺を足し忘れる→線積分の道は、閉じていなければなりません。→この問題では、O が原点なので S→O の符号つき面積が0で、#strong[忘れても答えが合ってしまいます]。Q を原点にすると、S→O の 1350 を忘れた合計は 1500 になり、気づけます。
    - 引き算の順を途中で逆にする→たとえば Q→R だけ $x_2 y_1 - x_1 y_2$ とすると $-1350$ で、合計は 150 になります。→図1では、どの辺も O から見て反時計回りなので、負の値が出たらおかしいと気づけます。
    - (4) で、0を「面積が0」と読む→長方形の面積は $800 space "m"^2$ です。式が測るのは、囲む向きの符号をつけた面積の和です。→道が自分自身と交わっていないかを、図に描いて確かめます。
  ]
  #further[式の合計 $(1 \/ 2) sum (x_i y_(i+1) - x_(i+1) y_i)$ は、へこんだ角のある多角形でもそのまま使えます。はみ出した分を、時計回りに進む辺の負の三角形が引いてくれるからです。]
]
