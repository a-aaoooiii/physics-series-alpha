#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 2本の腕が直角のとき、Q の動きは QP にそう。(b) P の動ける範囲（2つの円にはさまれた灰色の領域）、穴のふちの円 C₁、O を囲む道 C、車輪が転がらない円 C₀
#let fig2a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.92
  let l = 1.44
  let be = 20deg
  let ps = 110deg
  let q = (b * calc.cos(be), b * calc.sin(be))
  let p = (q.at(0) + l * calc.cos(ps), q.at(1) + l * calc.sin(ps))
  let rr = calc.sqrt(b * b + l * l)
  let ap = calc.atan2(p.at(0), p.at(1))
  curve(u => (rr * calc.cos(u), rr * calc.sin(u)), 38deg, 92deg, n: 40, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  line((0, 0), p, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  line((0, 0), q, stroke: (paint: c.ink, thickness: 1.5pt))
  line(q, p, stroke: (paint: c.ink, thickness: 1.5pt))
  // 直角の印
  let e1 = (-calc.cos(be), -calc.sin(be))
  let e2 = (calc.cos(ps), calc.sin(ps))
  let m = 0.2
  line((q.at(0) + m * e1.at(0), q.at(1) + m * e1.at(1)), (q.at(0) + m * (e1.at(0) + e2.at(0)), q.at(1) + m * (e1.at(1) + e2.at(1))), (q.at(0) + m * e2.at(0), q.at(1) + m * e2.at(1)), stroke: (paint: c.sub, thickness: 0.6pt))
  // 車輪と、Q の動き
  let n = (-calc.sin(ps), calc.cos(ps))
  line((q.at(0) - 0.24 * n.at(0), q.at(1) - 0.24 * n.at(1)), (q.at(0) + 0.24 * n.at(0), q.at(1) + 0.24 * n.at(1)), stroke: (paint: c.orange, thickness: 3pt))
  arr((q.at(0) + 0.16, q.at(1) + 0.04), (q.at(0) + 0.16 + 0.75 * e2.at(0), q.at(1) + 0.04 + 0.75 * e2.at(1)), color: c.red, w: 1.1pt)
  content((q.at(0) + 0.42, q.at(1) - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.red)[Q の動き])
  rect((-0.1, -0.1), (0.1, 0.1), fill: c.ink, stroke: none)
  content((-0.16, 0), anchor: "east", lab[O])
  circle(q, radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((q.at(0) + 0.05, q.at(1) - 0.14), anchor: "north", lab[Q])
  circle(p, radius: 0.06, fill: c.blue, stroke: none)
  content((p.at(0) + 0.04, p.at(1) + 0.1), anchor: "south", lab[P])
  content((1.0, 0.26), anchor: "north", lab[$b$])
  content((q.at(0) - 0.36, q.at(1) + 0.66), anchor: "east", lab[$L$])
})
#let fig2b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 長さの比：b = 16、L = 12（1 cm = 図の 0.075）
  let k = 0.068
  let r1 = 4 * k
  let r2 = 28 * k
  let r0 = 20 * k
  circle((0, 0), radius: r2, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  circle((0, 0), radius: r1, fill: white, stroke: (paint: c.red, thickness: 1.1pt))
  circle((0, 0), radius: r0, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  let g(u) = {
    let r = 1 + 0.13 * calc.cos(2 * u + 0.6) + 0.07 * calc.sin(3 * u)
    (0.12 + 1.12 * r * calc.cos(u), 0.05 + 0.98 * r * calc.sin(u))
  }
  line(..range(91).map(i => g(i * calc.pi / 45)), close: true, stroke: (paint: c.blue, thickness: 1.2pt))
  arr(g(2.1), g(2.25), color: c.blue, w: 1.2pt, s: 0.6)
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  // 引き出し線つきの名前
  let st = (paint: c.sub, thickness: 0.4pt)
  line(g(0.12), (2.2, 0.25), stroke: st)
  content((2.24, 0.25), anchor: "west", lab(fill: c.blue)[$C$])
  line((r0 * calc.cos(-38deg), r0 * calc.sin(-38deg)), (2.2, -0.62), stroke: st)
  content((2.24, -0.62), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$C_0$（車輪が転がらない）])
  line((r1 * calc.cos(-60deg), r1 * calc.sin(-60deg)), (2.0, -1.45), stroke: st)
  content((2.04, -1.45), anchor: "west", lab(size: 8.5pt, fill: c.red)[$C_1$（穴のふち）])
  line((r2 * 0.92 * calc.cos(42deg), r2 * 0.92 * calc.sin(42deg)), (2.0, 1.4), stroke: st)
  content((2.04, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.sub)[P の動ける範囲])
})

#solution([1], level: "hatten", title: [縁をなぞるだけで、面積を測る機械], aim: [面積の線積分を機械の腕の動きに分け、1周したときに残るものと消えるものを見分けること。残る定数を、穴のある領域の循環として読むこと。], fuda: "16-1, 16-3, 16-4, 4-3", back: [第3節のストークスの定理と、縁の線積分で面積を求める式、第4節の穴のある領域、第1節の循環、第4巻第3節の外積])[
  #plan[
    縁をなぞって面積を求める式は $A = (1 \/ 2) integral.cont_C (x dif y - y dif x)$ です。中身の $x dif y - y dif x$ は、P の位置ベクトル $bold(r)$ と、その小さな変化 $dif bold(r)$ の外積の $z$ 成分です。

    そこで、$bold(r)$ を2本の腕のベクトルの和に書き、外積を4つに分けます。車輪の転がりにあたる部分、角の増えた分だけで決まる部分、1周すると消える部分が見えてきます。

    (3) は、(1) を「小さな道の循環は、囲む面積に比例する」と読み直すところが鍵です。
  ]
  #solve[
    O を原点、机の面を $x y$ 平面とし、$bold(b) = arrow("OQ")$（長さ $b$）、$bold(L) = arrow("QP")$（長さ $L$）と書きます。P の位置は $bold(r) = bold(b) + bold(L)$ です。平面の中のベクトルどうしの外積は $z$ 成分しかもたないので、その $z$ 成分を $(bold(b) times bold(L))_z$ のように書きます。

    #strong[(1)]　#strong[車輪の転がり]。P が少し動いて、角が $dif beta$、$dif psi$ だけ変わったとします。Q は O を中心とする円の上を動くので、$dif bold(b)$ は、OQ を反時計回りに $90 degree$ 回した向きに、長さ $b dif beta$ です。

    車輪が転がる向きは、QP を反時計回りに $90 degree$ 回した向きです。この2つの向きのあいだの角は $psi - beta$ なので、転がる長さは次のとおりです。
    $ dif w = b cos(psi - beta) dif beta $

    外積の $z$ 成分は、「$bold(L)$ の長さ」と「相手の、$bold(L)$ を反時計回りに $90 degree$ 回した向きの成分」の積なので、同じものを次のようにも書けます。
    $ (bold(L) times dif bold(b))_z = L dif w $

    #strong[面積の線積分を、腕ごとに分ける]。外積を、4つの項に分配します。
    $ (bold(r) times dif bold(r))_z = (bold(b) times dif bold(b))_z + (bold(L) times dif bold(L))_z + (bold(b) times dif bold(L))_z + (bold(L) times dif bold(b))_z $
    4つの項を、調べやすい順に見ます。

    - 1つめ：$dif bold(b)$ は $bold(b)$ に垂直で、長さ $b dif beta$ なので、$b^2 dif beta$ です。
    - 2つめ：$dif bold(L)$ も、長さの変わらない腕が $dif psi$ だけ回った分なので、$L^2 dif psi$ です。
    - 4つめ：上で見たとおり $L dif w$ です。
    - 3つめ：積の微分から $dif (bold(b) times bold(L)) = upright(d) bold(b) times bold(L) + bold(b) times dif bold(L)$ です。外積は順を入れかえると符号が変わるので、$dif bold(b) times bold(L) = -bold(L) times dif bold(b)$ です。したがって、次のように書けます。
      $ (bold(b) times dif bold(L))_z = upright(d) (bold(b) times bold(L))_z + L dif w $

    4つをまとめます。
    $ (bold(r) times dif bold(r))_z = b^2 dif beta + L^2 dif psi + 2 L dif w + upright(d) (bold(b) times bold(L))_z $

    #strong[1周で足す]。P の位置が決まると、三角形 OQP の3辺の長さが決まります。3辺の決まった三角形は、直線 OP について裏返した2つだけで、条件 $0 < psi - beta < pi$ がその一方を選びます。だから、P がもとの点にもどれば、2本の腕ももとの向きにもどり、$(bold(b) times bold(L))_z$ の増えた分は0です。

    1周のあいだに $beta$、$psi$ が増えた分を $Delta beta$、$Delta psi$ とすると、面積は
    $ A = 1 / 2 integral.cont_C (bold(r) times dif bold(r))_z = 1 / 2 b^2 Delta beta + 1 / 2 L^2 Delta psi + L w $
    です。腕の向きはもとにもどるので、$Delta beta$、$Delta psi$ は $2 pi$ の整数倍です。$psi - beta$ はいつも0と $pi$ のあいだにあって $2 pi$ も変われないので、2つは等しくなります。

    #strong[角の増えた分]。$x$ 軸から測った OP の向きの角を $alpha$ とします。$alpha - beta$ は三角形 OQP の O での角なので、いつも0と $pi$ のあいだにあり、1周するともとの値にもどります。したがって $Delta beta = Delta alpha$ です。

    $Delta alpha$ は、O を軸とする渦の場 $nabla alpha$ の、$C$ にそった循環です。渦の場は、O の外では回転が0です。O が $C$ の外側にあるときは、$C$ の内側のどこでも回転が0なので、ストークスの定理から $Delta alpha = 0$ です。

    こうして $Delta beta = Delta psi = 0$ となり、$A = L w$ です。

    #kotae[$A = L w$（$b$ によらない）。]

    #strong[(2)]　#strong[面積]。O が $C$ の内側にあるときは、OP の向きが O のまわりを反時計回りに1周するので、$Delta alpha = 2 pi$ です。$Delta beta = Delta psi = 2 pi$ なので、(1) の途中の式は次のようになります。
    $ A = pi (b^2 + L^2) + L w $

    #strong[車輪が転がらない円]。P が O を中心とする円を回るあいだ、OP の長さは変わりません。三角形 OQP の形も変わらないので、$psi - beta$ は一定です。$beta$ は増えていくので、$dif w = b cos(psi - beta) dif beta$ がずっと0になるのは $cos(psi - beta) = 0$、つまり $psi - beta = pi \/ 2$ のときです。

    このとき、2本の腕は直角です（図2(a)）。Q は OQ に垂直に動きますが、それはちょうど QP にそう向きなので、車輪はすべるだけで転がりません。OP は直角三角形の斜辺なので、円の半径は $sqrt(b^2 + L^2)$ です。面積の式で $w = 0$ とおいた $pi (b^2 + L^2)$ は、この円の面積になっています。

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig2a, fig2b,
        [(a) 腕が直角のとき], [(b) P の動ける範囲],
      )
    }, [(a) 2本の腕が直角だと、Q は QP にそって動くので、車輪（橙）はすべるだけ。(b) P は、O を中心とする2つの円にはさまれた範囲（灰色）を動ける。中の穴（白）には入れない。寸法は $b : L = 4 : 3$ のとき。])

    #strong[数値]。O が外側のときは、$A = L w$ に数値を入れて $12.0 times 5.00 = 60.0 space "cm"^2$ です。O が内側のときは、$b^2 + L^2 = 256 + 144 = 400$ を使います。
    $ A = 400 pi + 12.0 times (-10.0) = 1257 - 120 = 1137 approx 1.14 times 10^3 space "cm"^2 $
    $w$ が負なのは、$C$ の面積が、半径 20 cm の円より小さいことを表しています。

    #kotae[$A = pi (b^2 + L^2) + L w$。転がらない円の半径は $sqrt(b^2 + L^2)$ で、腕が直角なので Q は QP にそってだけ動く。\ 数値は、外側で $60.0 space "cm"^2$、内側で $1.14 times 10^3 space "cm"^2$。]

    #strong[(3)]　#strong[場 $bold(E)$ とその循環]。(1) で見たように、P の位置が決まれば腕の向きが決まります。$beta$ には $2 pi$ の整数倍を足す自由が残りますが、勾配 $nabla beta$ と $cos(psi - beta)$ は、P の位置だけで1つに決まります。P が $dif bold(r)$ 動くとき $dif beta = nabla beta dot dif bold(r)$ なので
    $ dif w = bold(E) dot dif bold(r), quad bold(E) = b cos(psi - beta) nabla beta $
    と書けます。$dif w$ を1周で足した $w$ は、$bold(E)$ の $C$ にそった循環です。

    #strong[回転]。P の動ける範囲の中の1点のまわりに、O を囲まない小さな道をとります。(1) から、その道の循環は $w = A \/ L$ で、囲む面積 $A$ に比例します。回転の $z$ 成分は、小さな道の面積あたりの循環なので
    $ (op("rot") bold(E))_z = 1 / L $
    で、P の動ける範囲のどこでも同じ値です。

    #strong[残る項の理由]。$0 < psi - beta < pi$ なので、OP の長さは、腕を折りたたんだときの $abs(b - L)$ より大きく、まっすぐ伸ばしたときの $b + L$ より小さくなります。P の動ける範囲は、2つの円にはさまれた輪の形で、まん中に穴があります（図2(b)）。O を囲む道 $C$ は、必ずこの穴も囲みます。

    穴の中では $bold(E)$ が決まらないので、$C$ の内側全体にはストークスの定理を使えません。使えるのは、$C$ と、穴のふちにごく近い円 $C_1$（反時計回り）にはさまれた面です。この面の面積は $A - pi (b - L)^2$ で、回転は $1 \/ L$ なので、$C_1$ の循環を $w_1$ とすると、次の関係があります。
    $ w - w_1 = 1 / L (A - pi (b - L)^2) $

    $C_1$ の上では、腕がほとんど折りたたまれていて $psi - beta$ は $pi$ に近く、$dif w = b cos(psi - beta) dif beta$ は $-b dif beta$ に近づきます。1周で $beta$ は $2 pi$ 増えるので、$w_1 = -2 pi b$ です。これを入れて $A$ について解くと
    $ A = L w + 2 pi b L + pi (b - L)^2 = L w + pi (b^2 + L^2) $
    となり、(2) の式が出ます。

    もし穴の中まで回転 $1 \/ L$ で満たされていたら、穴のふちの循環は $pi (b - L)^2 \/ L$ で、$A = L w$ のままだったはずです。実際の循環 $-2 pi b$ は、この値より $pi (b^2 + L^2) \/ L$ だけ小さいので、その分が、穴を囲むどの道にも同じだけ残ります。$z$ 軸の外で回転が0なのに、$z$ 軸を囲む道に $2 pi$ が残る渦の場と、同じしくみです。

    #kotae[$dif w = bold(E) dot dif bold(r)$、$bold(E) = b cos(psi - beta) nabla beta$ と書けるから。回転の $z$ 成分は、どこでも $1 \/ L$。\ P の動ける範囲には、O のまわりに穴がある。穴のふちの循環 $-2 pi b$ が、面積だけでは決まらない一定の分として残る。]
  ]
  #verify(
    unit: [$w$、$b$、$L$ は長さなので、$L w$ も $pi (b^2 + L^2)$ も面積です。$bold(E)$ は、長さ $dif w$ を長さ $abs(dif bold(r))$ で割ったものなので単位がなく、その回転の単位は 1/m で、$1 \/ L$ と合います。],
    limit: [$b -> 0$ とすると、Q は O から動かず、車輪は転がりません（$w = 0$）。P は半径 $L$ の円しか回れず、面積は $pi L^2$ です。(2) の式も $pi L^2$ になります。],
    number: [$b = 16$~cm、$L = 12$~cm で、P が O を中心とする半径 24 cm の円を1周する場合を試します。余弦定理から $24^2 = 16^2 + 12^2 + 2 times 16 times 12 cos(psi - beta)$ なので、$cos(psi - beta) = 11 \/ 24$ です。$w = 2 pi b cos(psi - beta) = 46.1$~cm、$L w = 553 space "cm"^2$ で、$400 pi = 1257 space "cm"^2$ を足すと $1810 space "cm"^2$ です。円の面積 $pi times 24^2 = 1810 space "cm"^2$ と一致します。],
  )
  #pitfall[
    #slip([車輪の転がりを、P の動きの、QP に垂直な成分とする], [車輪があるのは Q です。P の動きには、腕 QP が回る分 $L dif psi$ が余分に入ります。], [O が外側のときは $Delta psi = 0$ なので、(1) では同じ答えになって気づけません。(2) では、式が $A = pi (b^2 - L^2) + L w$ に変わり、数値は $232 space "cm"^2$ です。$b -> 0$（$w = 0$）で、面積が $-pi L^2$ と負になることで気づけます。])
    #slip([O が内側でも $A = L w$ とする], [O を1周すると、$beta$ と $psi$ が $2 pi$ ずつ増えます。], [$w = -10.0$~cm で、面積が $-120 space "cm"^2$ と負になることで気づけます。])
    #slip([(3) で、$C$ の内側全体にストークスの定理を使う], [穴の中には P が入れず、$bold(E)$ も回転も決まりません。], [$w = A \/ L$ となって、(2) の残る項が出てきません。車輪が転がらない円の面積が0になってしまうことでも気づけます。])
  ]
  #further[
    2本の腕の長さが同じ（$b = L$）なら、穴は O の1点だけに縮みます。それでも、残る項 $2 pi b^2$ は消えません。O のごく近くを1周する小さな円の循環が $-2 pi b$ のままだからです。1点の穴でも循環が残るところまで、渦の場とそっくりです。
  ]
]
