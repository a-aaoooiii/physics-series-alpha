#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：目に届く光の道すじ。縦を大きくのばした（横 1 cm = 30 m、縦 2.0 cm = 1.2 m）。
// 熱い層の中では屈折率の2乗が高さの1次式で変わるとして、道すじを放物線で描く（層の厚さは大きく描いてある）。
// 傾き m の光が層に入って下がる深さは m² に比例し、傾き mc（φm にあたる）のとき、ちょうど路面まで下がる。
#let fig-road = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.0
  let lay = 0.22
  let mc = 0.4
  let X = 10.2
  // 熱い層と路面
  rect((-0.4, 0), (X, lay), fill: c.orange-l, stroke: none)
  rect((-0.4, -0.16), (X, 0), fill: c.gray-l, stroke: none)
  line((-0.4, 0), (X, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  let path(m, col, xend) = {
    let dep = lay * calc.pow(m / mc, 2)
    let x1 = (H - lay) / m
    let xc = x1 + 2 * dep / m
    let x2 = xc + 2 * dep / m
    let st = (paint: col, thickness: 1.1pt)
    // 空の側から層まで（矢印は目へ向かう向き）
    let xm = (xend + x2) / 2
    let y(x) = lay + m * (x - x2)
    arr((xend, y(xend)), (xm, y(xm)), color: col, w: 1.1pt, s: 0.45)
    line((xm, y(xm)), (x2, lay), stroke: st)
    curve(x => (x, lay - dep + calc.pow(m * (x - xc), 2) / (4 * dep)), x1, x2, n: 40, stroke: st)
    let xk = 0.45 * x1
    arr((x1, lay), (xk, H - m * xk), color: col, w: 1.1pt, s: 0.45)
    line((xk, H - m * xk), (0, H), stroke: st)
  }
  // 路面に届く角（φ > φm）：路面そのものが見える
  line((0, H), (H / 0.95, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  // 目がまっすぐさかのぼった向き
  line((4.45, 0.22), (5.4, -0.16), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  path(0.25, c.green, X)
  path(mc, c.blue, X)
  // 目と高さ
  circle((0, H), radius: 0.09, fill: c.ink, stroke: none)
  content((0, H + 0.14), anchor: "south", lab(size: 8pt)[目])
  line((-0.22, 0), (-0.22, H), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.3, H / 2), anchor: "east", lab(size: 8pt)[1.2 m])
  // 水平の線と角 φm
  line((0, H), (2.7, H), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((2.78, H), anchor: "west", lab(size: 8pt, fill: c.sub)[水平])
  arc((0, H), start: 0deg, stop: -calc.atan(mc), radius: 1.9, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.98, H - 0.2), anchor: "west", lab(size: 8.5pt)[$phi_upright(m)$])
  // 横の目盛り
  let yb = -0.42
  line((0, yb), (5.0, yb), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2.5, yb - 0.05), anchor: "north", lab(size: 8pt)[約 150 m：路面そのものが見える])
  arr((5.0, yb), (X, yb), color: c.ink, w: 0.5pt, s: 0.35)
  content((7.6, yb - 0.05), anchor: "north", lab(size: 8pt)[ここから先は、空の光が見える])
  // 文字
  content((8.35, 1.62), anchor: "south-east", lab(size: 8pt, fill: c.blue)[空からの光])
  content((X + 0.08, lay / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[熱い層])
})

#solution([1], level: "hyojun", title: [熱い道路の逃げ水], aim: [屈折率が少しずつ変わるところを、うすい層の重なりとみて、スネルの法則をくり返し使うこと。ごく小さい角の光が、上へもどる条件を見積もること。], fuda: "24-1, 24-3, 2-8", back: [第1節のスネルの法則、第3節の臨界角と全反射、第2巻第8節の小角近似])[
  #plan[
    空気の中には、光がはね返る面はありません。それでも、水平な層に分けて、となりどうしの境目でスネルの法則を使うと、「どの層でも変わらない量」$n sin theta$ が見つかります。下へ行くほど $n$ は小さくなるので、$sin theta$ は大きくなり、光は水平に近づきます。$sin theta$ が1になるところが、いちばん低い点です。そこの屈折率が、路面での値より大きいかどうかを調べます。
  ]
  #solve[
    #strong[(1)]　となり合う2つの層の屈折率を $n_1$、$n_2$、光が鉛直となす角を $theta_1$、$theta_2$ とします。層の境目は水平なので、境目の法線は鉛直です。つまり $theta_1$ と $theta_2$ は、ちょうど入射角と屈折角になっています。スネルの法則から
    $ n_1 sin theta_1 = n_2 sin theta_2 $
    です。次の境目でも、その次の境目でも同じことが言えます。等しい値が順に受けつがれていくので、$n sin theta$ はどの層でも同じです。層をいくらうすくしても変わらないので、屈折率がなめらかに変わるときにも成り立ちます。
    #kotae[水平な境目ごとにスネルの法則が成り立つので、$n sin theta$ は全部の層で等しい。]

    #strong[(2)]　熱い層より上では、光は水平から角 $phi$ だけ下を向いています。鉛直からの角は $theta = 90 degree - phi$ なので、(1) の変わらない値は
    $ n_upright(e) sin(90 degree - phi) = n_upright(e) cos phi $
    です。光が熱い層に入ると、下へ行くほど $n$ が小さくなり、そのぶん $sin theta$ が大きくなります。光が水平になるのは $sin theta = 1$ のところで、その高さの屈折率は $n_upright(e) cos phi$ です。

    それより低いところでは $n < n_upright(e) cos phi$ なので、$sin theta = n_upright(e) cos phi \/ n$ が1をこえてしまい、下へ進む光はありません。うすい層で言えば、光は、次の層との境目に臨界角より大きい角で当たって、全反射します。はね返った光は上へ向かい、もとの高さにもどれば、また水平と角 $phi$ をなして進みます。

    したがって、路面に届く前にもどれるのは、水平になる屈折率 $n_upright(e) cos phi$ が、路面での値 $n_upright(r)$ より大きいときです（等しいときは、ちょうど路面にふれる境目です）。
    $ n_upright(e) cos phi >= n_upright(r) quad "つまり" quad cos phi >= n_upright(r) / n_upright(e) = 1 - (Delta n) / n_upright(e) $

    角が小さいので、小角近似 $cos phi approx 1 - phi^2 \/ 2$ を使います。両辺の1を消して符号を変えると、不等号の向きが逆になり
    $ phi^2 / 2 <= (Delta n) / n_upright(e) quad "より" quad phi <= sqrt((2 Delta n) / n_upright(e)) $
    です。$n_upright(e)$ は1とほとんど同じなので、分母の $n_upright(e)$ を1とします。
    $ phi_upright(m) approx sqrt(2 Delta n) = sqrt(6.4 times 10^(-5)) = 8.0 times 10^(-3) "rad" $
    度に直すと、$8.0 times 10^(-3) times 57.3 degree approx 0.46 degree$ です。満月の見かけの大きさ（約 $0.5 degree$）より小さい角です。
    #kotae[条件は $cos phi >= n_upright(r) \/ n_upright(e)$。最大の角は $phi_upright(m) approx sqrt(2 Delta n) = 8.0 times 10^(-3)$~rad（約 $0.46 degree$）。]

    #strong[(3)]　熱い層の厚さは数 cm で、目の高さ 1.2 m よりずっと小さいので、目から路面の近くまで、光の道はまっすぐとみてかまいません。目の真下から距離 $D$ の路面を見る向きは、水平から $tan phi = h \/ D$ だけ下です。角が小さいので $phi approx h \/ D$ です。

    上へもどってきた光が目に届くのは、$phi <= phi_upright(m)$ の向きだけです。距離に直すと
    $ D >= h / phi_upright(m) = 1.2 / (8.0 times 10^(-3)) = 150 "m" $
    です。これより近い路面を見る向きは、角が $phi_upright(m)$ より大きいので、路面そのものからの光が見えます。

    この条件を決めているのは、屈折率の差と目の高さだけです。車が進んでも、どちらも変わりません。見える場所の手前の端は、いつも目の 150 m 先にあるので、追いかけると、そのぶん先へ動きます。
    #kotae[約 150 m より先。見えるかどうかは角 $phi_upright(m)$ で決まり、$h$ と $Delta n$ が同じなら、進んでも距離は変わらない。]

    #strong[(4)]　(2) と (3) から、道すじは図1のようになります。空から斜めに下りてきた光は、熱い層の中で水平になり、上へもどって目に届きます。角 $phi$ が小さい光ほど、水平になる屈折率 $n_upright(e) cos phi$ が $n_upright(e)$ に近いので、層の浅いところ（高いところ）でもどります。

    目は、届いた光をまっすぐさかのぼった先に、光のもとがあると感じます。さかのぼった先は路面の方向です。そこから空の明るい光が届くので、空を映している水たまりがあるように見えるのです。

    夕方に $Delta n$ が $1 \/ 4$ になると、その平方根に比例する $phi_upright(m)$ は $1 \/ 2$ になり、$4.0 times 10^(-3)$~rad です。距離 $D = h \/ phi_upright(m)$ は2倍です。
    $ D = 1.2 / (4.0 times 10^(-3)) = 300 "m" $
    #kotae[空からの光が、路面の方向から目に届くため、水たまりが空を映しているように見える（図1）。夕方は約 300 m より先。]
  ]
  #zu([1], fig-road, [目に届く光の道すじ（縦と、熱い層の厚さを大きくのばして描いた）。青は $phi = phi_upright(m)$ の光で、路面すれすれでもどる。緑は、もっと水平に近い光。灰の破線の向きには、路面そのものが見える。青の点線は、目が光をまっすぐさかのぼった向き。])
  #verify(
    unit: [$Delta n$ は単位のない数なので、$sqrt(2 Delta n)$ も単位のない数で、rad で測った角になります。$D = h \/ phi_upright(m)$ は、m を単位のない数で割るので m です。],
    limit: [$Delta n -> 0$ では $phi_upright(m) -> 0$、$D -> infinity$ です。路面の空気が熱くなければ、どこまで見ても逃げ水は見えません。],
    number: [熱い層をひとまとめにして、屈折率 $n_upright(e)$ と $n_upright(r)$ の1つの境目とみなしてみます。臨界角は $sin theta_upright(c) = n_upright(r) \/ n_upright(e) approx 0.999968$ から約 $89.54 degree$ です。水平からの角にすると $90 degree - 89.54 degree = 0.46 degree$ で、(2) と合います。],
  )
  #pitfall[
    #slip([$phi$ を入射角とみて、$n_upright(e) sin phi = n_upright(r)$ とする], [スネルの法則の角は、境目の法線（ここでは鉛直）から測ります。$phi$ は水平から測った角です。], [$phi approx 89.5 degree$ になり、(3) で $D approx 1$~cm と出ます。足もとの路面が空を映すことになり、見た目と合いません。])
    #slip([$cos phi approx 1 - phi^2$ とし、$phi_upright(m) approx sqrt(Delta n)$ とする], [$cos phi$ の展開の2次の項は $phi^2 \/ 2$ です。], [$phi_upright(m) approx 5.7 times 10^(-3)$~rad、$D approx 212$~m になります。大きさはもっともらしいので、(2) の「示しなさい」の式と比べて気づきます。(4) の「2倍」は、この誤りがあっても同じ答えになります。])
  ]
  #further[
    しゃがんで目の高さを半分の 0.60 m にすると、逃げ水は約 75 m 先から見えます。高さを変えると、見える場所が動くのです。反対に、下の空気のほうが冷たい海の上では、光は下へ曲がります。そのため、遠くの船が、ほんとうの位置より高く浮いて見えることがあります。
  ]
]
