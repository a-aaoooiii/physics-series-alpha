#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：円錐の側面でのはね返り。側面は水平から α、はね返った向きは水平から 2α
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 30deg
  let u = (calc.cos(al), calc.sin(al))
  let tip = (0, 0)
  let L = 4.4
  let E = (L * u.at(0), L * u.at(1))
  line((-2.2, 0), (5.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(tip, E, (E.at(0), 0), close: true, fill: c.gray-l, stroke: none)
  line(tip, E, stroke: (paint: c.ink, thickness: 1.1pt))
  // 当たる点 Q
  let s = 2.3
  let Q = (s * u.at(0), s * u.at(1))
  arr((-2.0, Q.at(1)), Q, color: c.orange, w: 1.3pt)
  line(Q, (Q.at(0) + 2.6, Q.at(1)), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  arr(Q, (Q.at(0) + 2.1 * calc.cos(2 * al), Q.at(1) + 2.1 * calc.sin(2 * al)), color: c.blue, w: 1.3pt)
  // 角
  arc(tip, start: 0deg, stop: al, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.92 * calc.cos(al / 2), 0.92 * calc.sin(al / 2)), lab[$alpha$])
  arc(Q, start: 0deg, stop: al, radius: 0.85, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((Q.at(0) + 1.07 * calc.cos(al / 2), Q.at(1) + 1.07 * calc.sin(al / 2)), lab[$alpha$])
  arc(Q, start: al, stop: 2 * al, radius: 0.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((Q.at(0) + 1.17 * calc.cos(1.5 * al), Q.at(1) + 1.17 * calc.sin(1.5 * al)), lab[$alpha$])
  arc(Q, start: 180deg, stop: 180deg + al, radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((Q.at(0) - 1.02 * calc.cos(al / 2), Q.at(1) - 1.02 * calc.sin(al / 2)), lab[$alpha$])
  arc(Q, start: 0deg, stop: 2 * al, radius: 1.75, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((Q.at(0) + 1.87 * calc.cos(12deg), Q.at(1) + 1.87 * calc.sin(12deg)), anchor: "west", lab(fill: c.red)[$theta = 2 alpha$])
  circle(Q, radius: 0.06, fill: c.ink, stroke: none)
  content((Q.at(0) + 0.05, Q.at(1) - 0.12), anchor: "north-west", lab(size: 8pt)[Q])
  // 衝突径数
  line((-1.6, 0), (-1.6, Q.at(1)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.7, Q.at(1) / 2), anchor: "east", lab(fill: c.sub)[$b$])
  content((4.9, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[軸])
})

// 図3：b-θ グラフ。球 θ = 2 arccos(b/a)（b = 0 で 180°）、円錐（α = 30°）θ = 60°
#let fig-k10b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.2, 3.6 / 180)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (1.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 200 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$b$])
  content((0, 200 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$])
  for (k, t) in ((60, [$60 degree$]), (90, [$90 degree$]), (180, [$180 degree$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let bh = 1 / calc.sqrt(2)
  line((0, 90 * sy), (bh * sx, 90 * sy), (bh * sx, 0), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  for (k, t) in ((bh, [$a \/ sqrt(2)$]), (1, [$a$])) { content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  // 球
  curve(q => (calc.cos(q) * sx, 2 * q / 1deg * sy), 0deg, 90deg, n: 100, stroke: (paint: c.blue, thickness: 1.4pt))
  // 円錐
  line((0.012 * sx, 60 * sy), (sx, 60 * sy), stroke: (paint: c.orange, thickness: 1.5pt, dash: "dash-dotted"))
  // b > a では θ = 0
  line((sx, 0), (1.35 * sx, 0), stroke: (paint: c.ink, thickness: 1.8pt))
  content((1.05 * sx, 0.1), anchor: "south-west", lab(size: 8pt)[当たらない])
  content((0.4 * sx, 146 * sy), anchor: "west", lab(fill: c.blue)[球])
  content((0.05 * sx, 60 * sy - 0.1), anchor: "north-west", lab(fill: c.orange)[円錐（$alpha = 30 degree$）])
  circle((bh * sx, 90 * sy), radius: 0.065, fill: c.green, stroke: none)
})

#solution([10], level: "kihon", title: [同じ影をもつ、とがった的と丸い的], aim: [衝突径数と散乱角の関係は的の形で決まること、散乱断面積だけでは形がわからないことを、2つの的を比べて読むこと。], fuda: "7-9", back: [第9節の衝突径数と散乱角、剛体球による散乱、散乱断面積])[
  #plan[円錐の側面は、どこでも軸と同じ角をなすので、粒子はどこに当たっても、同じ角で面に入ります。球では、当たる場所で面の傾きが変わります。(3) は、粒子が衝突径数の#strong[面積]に比例して散らばることを使って、「$90 degree$ をこえる割合」を数えます。]
  #solve[
    #strong[(1)]　粒子は軸に平行に進んでくるので、当たる点 Q で、進む向きと側面のなす角は、軸と側面のなす角 $alpha$ に等しくなります（図2）。

    はね返るとき、面に沿った成分は変わらず、面に垂直な成分は向きだけが逆になります。だから、はね返ったあとの速度も、面と同じ角 $alpha$ をなして、面から離れていきます。はじめの向きから面の向きまでが $alpha$、面の向きからはね返った向きまでがもう $alpha$ なので、向きは合わせて $2 alpha$ 変わります。

    側面の傾きは、どこでも同じです。この説明には Q の場所を使っていないので、衝突径数が $0 < b < a$ のどの値でも、散乱角は同じです。はね返った粒子は、面から離れる向きに進むので、もう一度当たることはありません。
    #kotae[どこに当たっても、粒子は面と角 $alpha$ で入り、角 $alpha$ で出るので、$theta = 2 alpha$（図2）。]
    #zu([2], fig-k10a, [円錐の側面でのはね返り。粒子は面と角 $alpha$ をなして入り、同じ角 $alpha$ をなして出るので、向きは $2 alpha$ 変わる。])

    #strong[(2)]　どちらの的でも、軸から $a$ より近いところを進む粒子はすべて当たり、遠いところを進む粒子は当たりません。半径 $a$ の円を通る粒子だけが散乱されるので、単位時間に散乱される数は $J pi a^2$、散乱断面積はどちらも $pi a^2$ です。

    グラフは図3です。$alpha = 30 degree$ の円錐では、$0 < b < a$ で $theta = 60 degree$ の水平な線です。球では、$b = 0$ で $180 degree$、$b = a \/ 2$ で $120 degree$、$b = a$ で $0$ と、なめらかに下がります。
    #kotae[どちらも $pi a^2$。グラフは図3。]
    #zu([3], fig-k10b, [衝突径数と散乱角の関係。球（青の実線）は当たる場所で散乱角が変わり、円錐（橙の一点鎖線）は変わらない。緑は、球で $theta = 90 degree$ になる $b = a \/ sqrt(2)$。])

    #strong[(3)]　円錐では、当たった粒子が全部、同じ角 $2 alpha$ に出ます。Y は全部が $60 degree$ に出たので円錐で、$2 alpha = 60 degree$ から $alpha = 30 degree$ です。

    X が球で合っているかを確かめます。球で散乱角が $90 degree$ をこえるのは
    $ b < a cos 45 degree = a / sqrt(2) $
    の粒子です。一様なビームでは、粒子の数は通る面積に比例します。半径 $a \/ sqrt(2)$ の円の面積は $pi a^2 \/ 2$ で、影の面積 $pi a^2$ のちょうど半分なので、記録と合います。円錐では、$90 degree$ をこえる割合は0か全部のどちらかなので、半分にはなりません。

    散乱された粒子の数は $J pi a^2$ で、的の影の面積だけで決まります。形が違っても影が同じなら、同じ数になります。形の違いは、どの角に、どれだけ散らばるかに現れます。
    #kotae[X は球、Y は半頂角 $30 degree$ の円錐。数は影の面積だけで決まるので、影が同じ2つの的を区別できない。]
  ]
  #verify(
    limit: [$alpha$ を $90 degree$ に近づけると、円錐はビームに垂直な平らな円板になり、$theta = 2 alpha$ は $180 degree$ に近づいて、まっすぐはね返ります。$alpha$ を0に近づけると、細い針の側面をかすめることになり、向きはほとんど変わりません。],
    number: [球で散乱角が $60 degree$ をこえるのは $b < a cos 30 degree$ のときで、割合は $cos^2 30 degree = 3 \/ 4$ です。$60 degree$ から $90 degree$ のあいだには $3 \/ 4 - 1 \/ 2 = 1 \/ 4$ が出ます。球では粒子がいろいろな角に分かれ、「全部が $60 degree$」にはならないことが、数でもわかります。],
  )
  #pitfall[
    - 円錐の散乱角を $alpha$ とする→面の向きまで $alpha$ 回ったあと、面から離れる分の $alpha$ が、もう1回あります。→$alpha$ が $90 degree$ に近い、平らな的では、まっすぐもどるので $180 degree$ のはずです。$alpha$ のままだと $90 degree$ になり、合わないので気づけます。
    - (3) の割合を、長さの比 $b \/ a = 1 \/ sqrt(2)$ で数えて、およそ 71% とする→一様なビームでは、粒子の数は、長さではなく面積に比例します。→球の答えが記録の「半分」と合わなくなるので、気づけます。
  ]
  #further[球のように、$b$ が大きいほど $theta$ が小さくなる的では、数えた割合から図3のグラフを逆に描けます。$theta$ をこえて散乱された粒子の割合が $P$ なら、面積の比から $b = a sqrt(P)$ だからです（$90 degree$ なら $P = 1 \/ 2$、$b = a \/ sqrt(2)$）。せまい角の範囲ごとに数える形にしたものが、第7巻第10節「ラザフォード散乱」の微分断面積です。]
]
