#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 |j| のグラフ（単位 qa/3：r/a と (a/r)²）。右 流線（内向き）と等高面。等高面は、a = a_max のとき c/c∞ = 1/6, 1/3, 1/2, 2/3 の球（半径 0.707a, a, 1.333a, 2a）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (4.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(bold(j))$])
  rect((0, 0), (sx, 1.2 * sy), fill: c.gray-l, stroke: none)
  content((0.5 * sx, 1.11 * sy), anchor: "center", lab(size: 8pt, fill: c.sub)[体の中])
  line((sx, 0), (sx, sy), stroke: dot)
  line((0, sy), (sx, sy), stroke: dot)
  line((0, 0), (sx, sy), stroke: (paint: c.orange, thickness: 1.5pt))
  curve(u => (u * sx, sy / (u * u)), 1, 4, stroke: (paint: c.orange, thickness: 1.5pt))
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$q a \/ 3$])
  for (k, t) in ((1, [$a$]), (2, [$2 a$]), (3, [$3 a$]), (4, [$4 a$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((1.55 * sx, 0.5 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$1 \/ r^2$ に比例])
})
#let fig1b = cetz.canvas(length: 0.78cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.2pt))
  for r in (0.707, 1.333, 2.0) { circle((0, 0), radius: r, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed")) }
  for i in range(8) {
    let a = i * 45deg + 22.5deg
    let p(r) = (r * calc.cos(a), r * calc.sin(a))
    line(p(2.6), p(0.06), stroke: (paint: c.orange, thickness: 0.8pt))
    line(p(2.45), p(2.15), stroke: (paint: c.orange, thickness: 0.8pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
    line(p(1.35), p(1.12), stroke: (paint: c.orange, thickness: 0.8pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  }
  content((0, -2.12), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[等高面]))
})

// 図2：c(r)/c∞。a = a_max（中心で 0）と a = 0.6 a_max（qa²/(2D) = 0.36 c∞）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.55
  let sy = 2.7
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let f(x, k) = if x <= 1 { 1 - k + k * x * x / 3 } else { 1 - 2 * k / (3 * x) }
  rect((0, 0), (sx, 1.2 * sy), fill: c.gray-l, stroke: none)
  line((-0.2, 0), (5.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.2 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r \/ a$])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$c$])
  line((0, sy), (5.1 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$c_infinity$])
  content((-0.1, sy / 3), anchor: "east", lab(size: 8pt, fill: c.sub)[$c_infinity \/ 3$])
  line((0, sy / 3), (sx, sy / 3), stroke: dot)
  for k in (1, 2, 3, 4, 5) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(x => (x * sx, f(x, 0.36) * sy), 0, 1, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(x => (x * sx, f(x, 0.36) * sy), 1, 5, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(x => (x * sx, f(x, 1) * sy), 0, 1, stroke: (paint: c.red, thickness: 1.5pt))
  curve(x => (x * sx, f(x, 1) * sy), 1, 5, stroke: (paint: c.red, thickness: 1.5pt))
  circle((sx, sy / 3), radius: 0.055, fill: c.red, stroke: none)
  content((0.5 * sx, 1.11 * sy), anchor: "center", lab(size: 8pt, fill: c.sub)[体の中])
  content((1.62 * sx, 0.52 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[$a = a_"max"$（中心で0）])
  content((3.9 * sx, 0.955 * sy + 0.18), anchor: "south", lab(size: 8pt, fill: c.blue)[$a = 0.6 a_"max"$（破線）])
})

// 図3：2匹のまん中の平面。平面の上の点では、2匹へ向かう流れの、面に垂直な成分が打ち消し合う
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -0.7), (0, 2.1), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((0, 2.16), anchor: "south", lab(size: 8pt, fill: c.green)[まん中の平面])
  line((-2.2, 0), (2.2, 0), stroke: st)
  for sg in (-1, 1) {
    circle((sg * 2.2, 0), radius: 0.2, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  }
  let Q = (0, 1.25)
  let u = calc.sqrt(2.2 * 2.2 + 1.25 * 1.25)
  for sg in (-1, 1) {
    line(Q, (sg * 2.2, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    arr(Q, (sg * 1.15 * 2.2 / u, 1.25 - 1.15 * 1.25 / u), color: c.orange, w: 1.1pt)
  }
  arr(Q, (0, 1.25 - 2 * 1.15 * 1.25 / u), color: c.red, w: 1.3pt)
  circle(Q, radius: 0.05, fill: c.ink, stroke: none)
  content((0.1, 1.36), anchor: "west", lab(size: 8pt)[Q])
  content((1.12, 0.9), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(j)_2$])
  content((-1.12, 0.9), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(j)_1$])
  content((0.1, 0.24), anchor: "west", lab(size: 8pt, fill: c.red)[和])
  line((-2.2, -0.45), (2.2, -0.45), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((1.1, -0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[間隔 $d$])
})

#solution([1], level: "sogo", title: [拡散で息をする球：どこまで大きくなれるか], display: [拡散で息をする球：\ どこまで大きくなれるか], aim: [出入りの式から濃さを求め、大きさの上限と、それが生まれる理由までを、1つの場面で通すこと。使う量と届く量が、大きさとともにどう変わるかを見る目を持つこと。], fuda: "15", back: [第9節の連続の式と拡散方程式、第6節の球対称な場の発散、第7節の逆2乗の場と3次元のデルタ関数、第8節のラプラシアン])[
  #plan[
    すべての土台は、「時間とともに変わらないとき、領域に入る量と、中で使う量はつり合う」ことです。(1) では、流れの発散とガウスの定理から、これがどんな形の面でも成り立つことを示します。(2) では、このつり合いを球の領域に使って、流れを先に求めます。

    流れがわかれば、(3) では $bold(j) = -D nabla c$ を積分して濃さが出ます。(4) の大きさの上限は、いちばん濃さの低い中心で $c = 0$ となるところです。

    (5) と (6) は、遠くから見た生き物を「点の吸い込み」とみなします。(7) と (8) は、同じ計算を、形や大きさを変えてくり返し、体のつくりの意味を読みます。
  ]
  #solve[
    #strong[(1)]　$c$ が時間とともに変わらないので、問題文の2つの式の左辺は0です。つまり、体の中では $D nabla^2 c = q$、水の中では $D nabla^2 c = 0$ です。$D$ は定数なので、流れの発散は $op("div") bold(j) = -D op("div") (nabla c) = -D nabla^2 c$ で、次のようになります。
    $ op("div") bold(j) = -q quad (r < a), quad op("div") bold(j) = 0 quad (r > a) $
    体の表面で発散の値が急に変わるので、体の中と外に分けて、ガウスの定理を2回使います。考える閉じた面を $S$、体の表面を $S_a$ とし、法線 $hat(bold(n))$ は、どちらも体から遠ざかる向きにとります。

    #strong[体の中。] $S_a$ から出ていく量は、体の中の発散の体積積分です。発散は一定の $-q$ なので、体積 $4 pi a^3 \/ 3$ をかけます。
    $ integral.surf_(S_a) (bold(j) dot hat(bold(n))) dif S = -(4 pi a^3 q) / 3 $
    マイナスは、この大きさの量が内向きに入っていることを表します。

    #strong[$S_a$ と $S$ にはさまれた水。] ここでは発散が0なので、この領域から出ていく量は、合計で0です。だから、外側の $S$ から出ていく量は、内側の $S_a$ から水へ出てくる量と等しくなります。体の表面に酸素はたまらないので、$S_a$ を通る量は、すぐ内側で数えても、すぐ外側で数えても同じです。
    $ integral.surf_S (bold(j) dot hat(bold(n))) dif S = integral.surf_(S_a) (bold(j) dot hat(bold(n))) dif S = -(4 pi a^3 q) / 3 $
    $S$ を通って内向きに入る量は $4 pi a^3 q \/ 3$ です。$S$ の形は、どこにも使っていません。

    #strong[体を囲まない面。] 面の中は水だけで、発散はどこでも0なので、正味の量は0です。入ってきた酸素は、同じ量だけ出ていきます。

    #kotae[体を囲む面なら、どんな形でも、入る量は体が使う量 $4 pi a^3 q \/ 3$。体を囲まない面では、正味の量は0。決め手は、水の中で $op("div") bold(j) = 0$ であること。]

    #strong[(2)]　$c$ が時間とともに変わらないので、どの領域でも、表面から入る量と、中で使う量が等しくなります。領域として、原点を中心とする半径 $r$ の球をとります。

    $r <= a$ なら、球の全体が体の中です。使う量は、体積に $q$ をかけた $4 pi r^3 q \/ 3$ です。$r >= a$ なら、使うのは半径 $a$ の体の部分だけなので、$r$ によらず $4 pi a^3 q \/ 3$ です。これが、球面を通って内向きに入る量です。

    $c$ は $r$ だけで決まるので、$bold(j) = -D nabla c$ は $r$ の向きだけを向き、大きさも $r$ だけで決まります。入る量を球面の面積 $4 pi r^2$ で割ると
    $ abs(bold(j)) = (q r) / 3 quad (r <= a), quad abs(bold(j)) = (q a^3) / (3 r^2) quad (r >= a) $
    です。体の中では $r$ に比例してふえ、水の中では距離の2乗に反比例して減ります。体の表面で、いちばん大きな値 $q a \/ 3$ になります（図1の左）。

    流線は、どの向きからも中心へまっすぐ向かう半直線です。濃さの等高面は、中心を同じくする球面で、流線と垂直に交わります。$abs(bold(j)) = D abs(nabla c)$ なので、同じ濃さの差ごとに等高面を描くと、流れの強い体の表面の近くで、間隔がいちばんせまくなります（図1の右）。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [流れの密度の大きさ], [流線と等高面（断面）],
      )
    }, [左：$abs(bold(j))$ は体の表面でいちばん大きい。右：流線（橙）は中心へ向かう。等高面（青の破線と、体の表面の太い円）は、同じ濃さの差ごとに描いた球面で、体の表面の近くでいちばん混み合う。])

    #kotae[入る量は、中で使う量とつり合い、$r <= a$ で $4 pi r^3 q \/ 3$、$r >= a$ で $4 pi a^3 q \/ 3$。\ $abs(bold(j))$ は $r = a$ で最大の $q a \/ 3$。流線は中心へ向かう半直線、等高面は同心の球面。]

    #strong[(3)]　流れは内向きなので、濃さは外へ行くほど高くなります。$nabla c = (dif c \/ upright(d) r) hat(bold(r))$ なので、$D dif c \/ upright(d) r = abs(bold(j))$ です。

    #strong[水の中]（$r >= a$）。(2) の式を $D$ で割ると
    $ (dif c) / (dif r) = (q a^3) / (3 D r^2) $
    です。$1 \/ r^2$ の原始関数は $-1 \/ r$ です。遠くで $c -> c_infinity$ となるように定数を決めると、次の式になります。
    $ c = c_infinity - (q a^3) / (3 D r) $

    #strong[体の中]（$r <= a$）。$dif c \/ upright(d) r = q r \/ (3 D)$ を積分して、$c = c_0 + q r^2 \/ (6 D)$ です（$c_0$ は中心の濃さ）。体の表面 $r = a$ で、水の中の式の値 $c_infinity - q a^2 \/ (3 D)$ とつながるので
    $ c_0 = c_infinity - (q a^2) / (3 D) - (q a^2) / (6 D) = c_infinity - (q a^2) / (2 D) $
    です。これで、体の中の式も示せました。表面では $dif c \/ upright(d) r$ も、どちらの式でも $q a \/ (3 D)$ です。濃さも流れも、切れ目なくつながっています。

    #strong[ラプラシアン。] $nabla^2 c$ は、$nabla c = (dif c \/ upright(d) r) hat(bold(r))$ の発散なので、球対称な場の発散の式が使えます。
    $ nabla^2 c = 1 / r^2 dif / (dif r) (r^2 (dif c) / (dif r)) $
    かっこの中は、水の中では一定の $q a^3 \/ (3 D)$ なので、微分すると0になり、$nabla^2 c = 0$ です。体の中では $q r^3 \/ (3 D)$ で、微分すると $q r^2 \/ D$ なので、$r^2$ で割って $nabla^2 c = q \/ D$ です。どちらも、問題文の式で時間微分を0としたものと合います。

    #kotae[流れを $D$ で割って積分し、遠くの濃さと、表面でのつながりで定数を決めると、問題の2つの式になる。水の中で $nabla^2 c = 0$、体の中で $nabla^2 c = q \/ D$。]

    #strong[(4)]　体の中の濃さは、中心でいちばん低く、$c_0 = c_infinity - q a^2 \/ (2 D)$ です。濃さは負になれないので、中心まで酸素が届くのは $c_0 >= 0$ のとき、つまり $a^2 <= 2 D c_infinity \/ q$ のときです。
    $ a_"max" = sqrt((2 D c_infinity) / q) = sqrt((2 times 2.0 times 10^(-9) times 0.25) / 0.020) = sqrt(5.0 times 10^(-8)) approx 2.2 times 10^(-4) "m" $
    0.22 mm です。$a = a_"max"$ のとき、体の表面の濃さは $c_infinity \/ 3$ まで下がっています（図2）。

    #zu([2], fig2, [濃さのグラフ。$a = a_"max"$（赤）では、中心で $c = 0$、体の表面で $c_infinity \/ 3$ になる。$a$ が小さいと（青の破線）、体の中まで濃さが高いまま。])

    #strong[上限がある理由。] 体が1秒に使う量は、体積に比例するので、$a^3$ に比例します。いっぽう、体の表面の濃さを $c_s$ とすると、水の中の濃さは $c_infinity - (c_infinity - c_s) a \/ r$ の形なので、表面から入る量は
    $ 4 pi a^2 dot D (c_infinity - c_s) / a = 4 pi D a (c_infinity - c_s) $
    です。$c_s$ を0まで下げても、水が届けられる量は $4 pi D a c_infinity$ をこえません。これは $a$ の1乗に比例します。表面積は $a^2$ に比例してふえるのに、濃さの坂が $1 \/ a$ に比例してゆるやかになるからです。

    体を大きくすると、使う量は $a^3$ で、届く量は $a$ でふえるので、ある大きさから先は、必ず足りなくなります。

    #kotae[$a_"max" = sqrt(2 D c_infinity \/ q) approx 0.22$~mm。使う量は $a^3$ に、水が届けられる量は $a$ に比例するので、大きくなると足りなくなる。]

    #strong[(5)]　$I = 4 pi a^3 q \/ 3$ を使うと、水の中の濃さは
    $ c = c_infinity - I / (4 pi D r) $
    です。$I$ を一定に保って $a -> 0$ とすると、この式が、原点を除くすべての点で成り立ちます。

    酸素が使われる場所は、原点の1点に縮みます。原点を中に含むどんな領域でも、使う量の合計は $I$ のままで、含まない領域では0です。この性質をもつ「1 m³ あたりの使う量」は $I delta^3 (bold(r))$ です。体の中の式 $D nabla^2 c = q$ の $q$ をこれに置きかえて、全空間で
    $ D nabla^2 c = I delta^3 (bold(r)) $
    と書けます。$c$ の式に、$nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ を使っても、同じ式になります。原点のごく近くでは $c$ が負になってしまうので、これは、離れたところから見たときの書き方です。

    #strong[平面を通る量：面積分。] 生き物から平面に下ろした垂線の足から、平面の上の距離を $s$ とします。そこでの流れは、大きさ $I \/ (4 pi (s^2 + d^2))$ で、生き物へ向かいます。平面に垂直な成分は、これに $d \/ sqrt(s^2 + d^2)$ をかけたものです。半径 $s$、幅 $dif s$ の輪の面積 $2 pi s dif s$ をかけて足すと、次のようになります。
    $ integral_0^infinity (I d) / (4 pi (s^2 + d^2)^(3\/2)) 2 pi s dif s = (I d) / 2 [-1 / sqrt(s^2 + d^2)]_0^infinity = I / 2 $

    #strong[平面を通る量：立体角。] 流れは、大きさ $I \/ (4 pi r^2)$ で原点へ向かう逆2乗の場です。面を通る量は、$I \/ (4 pi)$ に、原点から見た面の立体角をかけたものです。限りなく広い平面は、原点から見て、ちょうど半分の向きをおおうので、立体角は $2 pi$ です。通る量は $I \/ (4 pi) times 2 pi = I \/ 2$ です。残りの半分は、平面と反対の側から入ってきます。

    #kotae[使う場所が原点の1点に縮み、合計は $I$ のままなので、$D nabla^2 c = I delta^3 (bold(r))$。平面を通る量は、面積分でも、立体角 $2 pi$ からも $I \/ 2$（$d$ によらない）。]

    #strong[(6)]　1匹だけのときの、中心から距離 $r$（$r >= a$）での濃さの下がりは $I \/ (4 pi D r)$ です。片方の生き物の表面では、自分による下がりは
    $ I / (4 pi D a) = (q a^2) / (3 D) $
    です。もう1匹の中心までの距離は、表面の場所によって $d - a$ から $d + a$ まで変わりますが、$d$ とみなしてかまいません。違いは、下がり全体に対して $(a \/ d)^2$ ほどの大きさにしかならないからです。もう1匹による下がりは、およそ
    $ I / (4 pi D d) = (q a^2) / (3 D) dot a / d $
    です。合計の下がりは、1匹だけのときの $1 + a \/ d$ 倍です。$d = 10 a$ なら、10%だけ余分に下がります。

    #strong[まん中の平面。] 平面の上の点 Q は、2匹の中心から同じ距離にあります。それぞれの生き物へ向かう流れ $bold(j)_1$、$bold(j)_2$ は、大きさが同じで、平面について対称な向きを向きます。平面に垂直な成分は、大きさが同じで逆向きなので、足すと0です（図3）。

    #zu([3], fig3, [2匹のまん中の平面の上の点 Q での流れ。2匹へ向かう流れ（橙）を足すと、面に垂直な成分が打ち消し合い、面に沿った流れ（赤）だけが残る。])

    だから、この平面に、酸素を通さない壁を置いても、流れは変わりません。壁から距離 $ell_0$ のところにいる1匹のまわりの濃さは、$2 ell_0$ 離れた2匹がいるときの、片側と同じになります。体の表面の下がりは $1 + a \/ (2 ell_0)$ 倍です。壁のそばでは、壁の側から酸素が来ないので、広い水の中にいるときより、体のまわりの酸素が薄くなります。

    #kotae[$1 + a \/ d$ 倍（$d = 10 a$ で10%の増加）。まん中の平面では垂直な成分が打ち消し合う。\ 壁から距離 $ell_0$ にいる1匹は、$2 ell_0$ 離れた2匹の片方と同じで、下がりは $1 + a \/ (2 ell_0)$ 倍。]

    #strong[(7)]　#strong[球。] 体の中の流れは (2) と同じなので、濃さは $c = c_0 + q r^2 \/ (6 D)$ の形です。表面で $c = c_infinity$ なので $c_0 = c_infinity - q a^2 \/ (6 D)$ です。これが0以上であることから、半径の上限は
    $ sqrt((6 D c_infinity) / q) = sqrt(1.5 times 10^(-7)) approx 3.9 times 10^(-4) "m" = 0.39 "mm" $
    です。(4) の $sqrt(3)$ 倍です。水の中で濃さが下がる分がなくなりますが、体の中での下がりは残るので、上限はなくなりません。

    #strong[平たい体。] 厚さの向きに $z$ 軸をとり、まん中を $z = 0$、表面を $z = plus.minus ell$ とします。広いので、$c$ は $z$ だけで決まり、体の中の式は $D thin upright(d)^2 c \/ upright(d) z^2 = q$ です。上下は対称なので、$z = 0$ で $dif c \/ upright(d) z = 0$ です。2回積分して、表面で $c = c_infinity$ とすると
    $ c = c_infinity - q / (2 D) (ell^2 - z^2) $
    です。まん中 $z = 0$ で0以上であることから、$ell$ の上限は $sqrt(2 D c_infinity \/ q) approx 0.22$~mm です。

    #strong[うすい体なら足りる理由。] この条件に出てくるのは、厚さの半分 $ell$ だけで、体の広さは出てきません。体を横に広げると、使う量も、酸素の入る面積も、同じ割合でふえるからです。どの場所も、表面から $ell$ より深くないので、酸素は短い道のりで届きます。

    #kotae[球の半径の上限は $sqrt(6 D c_infinity \/ q) approx 0.39$~mm、平たい体の $ell$ の上限は $sqrt(2 D c_infinity \/ q) approx 0.22$~mm。\ 横に広げても、使う量と入る面積が同じ割合でふえ、表面からの深さは変わらないから。]

    #strong[(8)]　体の中の $c$ が従う式には、拡散方程式と同じ形の項があります。だから、長さ $L$ だけ行きわたる時間は、$L^2 \/ D$ で見積もれます。$L = a_"max"$ では、$a_"max"^2 = 2 D c_infinity \/ q$ なので
    $ a_"max"^2 / D = (2 c_infinity) / q = (2 times 0.25) / 0.020 = 25 "s" $
    です。$L = 10$~cm では
    $ L^2 / D = 0.10^2 / (2.0 times 10^(-9)) = 5.0 times 10^6 "s" $
    で、およそ58日です。

    体にためた酸素だけでもつ時間は、$c_infinity \/ q = 0.25 \/ 0.020 = 12.5$~s です。半径 $a_"max"$ の生き物では、届く時間と使いきる時間が同じくらいの大きさです。10 cm の体では、届くまでに58日かかるのに、十数秒で使いきってしまいます。

    拡散の時間は、距離の2乗でふえます。流れに乗せて運ぶなら、時間は距離に比例してふえるだけです。たとえば、速さ 0.10 m/s の液体の流れは、10 cm を 1 s で運びます。だから大きな動物は、血液の流れで酸素を体のすみずみの近くまで運び、最後の短い距離だけを拡散にまかせます。

    #kotae[$a_"max"^2 \/ D = 25$~s、10 cm では $5.0 times 10^6$~s（約58日）。\ ためた酸素は 12.5 s で使いきるので、大きな体では拡散が間に合わず、流れで近くまで運ぶ必要がある。]
  ]
  #verify(
    unit: [$D c_infinity$ は mol/(m·s)、$q$ は mol/(m³·s) なので、$D c_infinity \/ q$ は m²、その平方根は m です。$q a \/ 3$ は mol/(m²·s) で、流れの密度の単位です。],
    limit: [$q -> 0$（酸素を使わない）では、濃さはどこでも $c_infinity$、$a_"max" -> infinity$ です。(3) の体の中の式は、$r = a$ で水の中の式の値 $c_infinity - q a^2 \/ (3 D)$ に一致し、(6) は $d -> infinity$ で1匹のときに戻ります。],
    number: [(4) を別の道で確かめます。$a = a_"max"$ では、使う量は $4 pi a^3 q \/ 3$ で、$q a^2 = 2 D c_infinity$ を入れると $8 pi D a c_infinity \/ 3$ です。水が届けられる量の上限 $4 pi D a c_infinity$ の $2 \/ 3$ にあたり、表面の濃さが $c_infinity \/ 3$ 残っていることと合います。],
  )
  #pitfall[
    #slip([(2) で、$r <= a$ でも体全体の量 $4 pi a^3 q \/ 3$ が入るとする], [半径 $r$ の球の中で使う量だけが入ります。この誤りでは $abs(bold(j)) = q a^3 \/ (3 r^2)$ が体の中でも続きます。], [中心に近づくと流れが限りなく強くなり、中心の濃さが $-infinity$ になることで気づけます。])
    #slip([(4) で、体の表面の濃さが0になるところを上限とする], [濃さは、表面より中心のほうが低いので、表面が0になるより前に、中心が0になります。この誤りでは、上限が $sqrt(3 D c_infinity \/ q)$、およそ 0.27 mm と大きすぎる値になります。], [その半径で中心の濃さを計算すると、$c_infinity - 1.5 c_infinity = -0.5 c_infinity$ と負になります。])
    #slip([(7) で、水をかき混ぜれば、いくらでも大きくなれるとする], [かき混ぜると、水の中での濃さの下がり $q a^2 \/ (3 D)$ はなくなりますが、体の中での下がり $q a^2 \/ (6 D)$ は残ります。], [2つの下がりを分けて書いておくと、どちらが消えたのかがわかります。上限は $sqrt(3)$ 倍になるだけです。])
  ]
  #further[
    $D nabla^2 c = I delta^3 (bold(r))$ は、点電荷のまわりの静電ポテンシャルの式と同じ形で、第17巻第9節「ポアソン方程式」で主役になります。まん中の平面を壁に置きかえる見方は、第18巻第5節「鏡像法」で、本格的な道具になります。
  ]
]
