#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：アの力と、反時計回りの長方形の道。横 0.10〜0.30 m、縦 0〜0.50 m（図の中では 1 目盛り 0.10 m を 1.25 cm、縦は 0.10 m を 0.72 cm）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.72)
  xy-axes(x0: 0, x1: 3.9, y0: 0, y1: 5.4, sx: sx, sy: sy, xt: (), yt: (), xl: [$x$（m）], yl: [$y$（m）])
  for (k, l) in ((1, [0.10]), (3, [0.30])) { content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, l)) }
  content((-0.12, 5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[0.50])
  for k in (0.5, 1.2, 1.6, 2, 2.4, 2.8) { // 辺（k = 1、3）の上に置くと、青い線に隠れる
    for j in (0.5, 2.2, 3.9) { arr((k * sx, (j - 0.12 * k) * sy), (k * sx, (j - 0.12 * k) * sy + 0.32 * k), color: c.orange, w: 1pt, s: 0.42) }
  }
  let (a, b, t) = (1 * sx, 3 * sx, 5 * sy)
  let st = (paint: c.blue, thickness: 1.6pt)
  rect((a, 0), (b, t), stroke: st)
  let mk(p, q) = line(p, q, stroke: st, mark: (end: "stealth", fill: c.blue, scale: 0.7))
  mk((a, 0), (a + 1.45, 0))
  mk((b, 0), (b, 2.55))
  mk((b, t), (b - 1.45, t))
  mk((a, t), (a, 1.35))
  content((b + 0.2, 1.8), anchor: "west", lab(fill: c.red)[右の辺：$+3.0$~J])
  content((-0.75, 1.8), anchor: "east", lab(fill: c.red)[左の辺：$-1.0$~J])
  content(((a + b) / 2, t + 0.2), anchor: "south", lab(fill: c.sub)[上の辺：0 J])
  content(((a + b) / 2, -0.42), anchor: "north", lab(fill: c.sub)[下の辺：0 J])
})

#solution([10], level: "kihon", title: [矢印の図だけで、保存力でないと見抜く], aim: [1周の仕事が0でない道を、図から自分で見つけること。力の強さが「力の向きに沿って」変わるか「横に」変わるかの違いを読むこと。], fuda: "4-10, 4-9", back: [第10節の保存力の定義と必要条件、第9節の線積分の向きと符号])[
  #plan[保存力なら、どんな閉じた道でも1周の仕事は0です。だから、0にならない道が1つでも見つかれば、保存力ではないと言えます。長方形の道なら、力に垂直な2つの辺では仕事が0なので、残りの2つの辺だけを比べれば済みます。強さの違うところを、上りと下りに選びます。]
  #solve[
    #strong[(1)]　図2のような長方形をとります。上と下の辺では、進む向きが力と垂直なので、仕事は0です。右の辺は力の向きに進むので正の仕事、左の辺は力と逆向きに進むので負の仕事になります。

    左右の辺の長さは同じですが、力は右の辺のほうが強いので、正の仕事のほうが大きくなります。だから、1周の仕事は0にならず、正です。1周の仕事が0にならない閉じた道があるので、アの力は保存力ではありません。

    数値の例では、右の辺（$x = 0.30$）の力の大きさは $20 times 0.30 = 6.0$~N、左の辺（$x = 0.10$）では $20 times 0.10 = 2.0$~N です。どちらの辺の上でも力は一定なので、下、右、上、左の辺の順に足すと、次のようになります。
    $ W = 0 + 6.0 times 0.50 + 0 - 2.0 times 0.50 = 3.0 - 1.0 = 2.0 "J" $
    #kotae[強い力に沿って上り、弱い力に逆らって下るので、1周の仕事は正。\ だから、アの力は保存力ではない。数値の例では $W = 2.0$~J。]

    #strong[(2)]　$bold(F) = -nabla U$ となる $U$ を探します。イでは $-partial U \/ partial x = c x$、$-partial U \/ partial y = c y$ なので、それぞれ $x$、$y$ で積分して
    $ U = -1 / 2 c (x^2 + y^2) $
    とすればよく、たしかに $-nabla U = (c x, c y, 0)$ です。ウでは $-partial U \/ partial x = c x$ だけなので、$U = -(1 \/ 2) c x^2$ とすると、$-nabla U = (c x, 0, 0)$ です。$bold(F) = -nabla U$ と書けるので、どちらも保存力です。

    アとウは、力の強さが変わる向きが違います。ウでは、力の向き（$x$ の向き）に沿って進むと強さが変わります。長方形の道を1周すると、左右の辺は力に垂直なので、仕事は0です。下の辺と上の辺では、同じ強さの力を、一方は力の向きに、もう一方は逆向きにたどるので、仕事は打ち消し合います。

    アでは、力の向き（$y$ の向き）に対して横へ動くと、強さが変わります。上る辺と下る辺で力の強さが違うので、打ち消し合いません。
    #kotae[イは $U = -(1 \/ 2) c (x^2 + y^2)$、ウは $U = -(1 \/ 2) c x^2$。\ ウは力の向きに沿って強さが変わり、アは力の向きの横へ動くと強さが変わる。]

    #strong[(3)]　保存力なら、次の3つの等式が成り立ちます。
    $ (partial F_x) / (partial y) = (partial F_y) / (partial x), quad (partial F_y) / (partial z) = (partial F_z) / (partial y), quad (partial F_z) / (partial x) = (partial F_x) / (partial z) $
    いまは、どこでも $F_x = F_z = 0$ なので、その偏微分も0です。1つ目と2つ目の等式から
    $ (partial F_y) / (partial x) = 0, quad (partial F_y) / (partial z) = 0 $
    が、どこでも成り立ちます。$x$ だけを動かしても、$z$ だけを動かしても $F_y$ は変わらないので、$F_y$ は $y$ だけで決まります。
    #kotae[$partial F_y \/ partial x = partial F_x \/ partial y = 0$、$partial F_y \/ partial z = partial F_z \/ partial y = 0$ だから。]
  ]
  #zu([2], fig-k10a, [アの力（橙）と、反時計回りの長方形の道（青）。力は右の辺で強く、左の辺で弱いので、2つの仕事は打ち消し合わない。])
  #verify(
    unit: [$c x$ の単位は（N/m）×（m）で N、それに辺の長さ（m）をかけると J です。],
    limit: [長方形の横の幅を0に近づけると、右と左の辺が重なり、同じ道を行って戻るだけになるので、1周の仕事は0に近づくはずです。横の幅を $d$、縦の長さを $L$ とすると、仕事は $c d L$ で、たしかに0に近づきます。数値の例では $20 times 0.20 times 0.50 = 2.0$~J です。],
  )
  #pitfall[
    - 「アの矢印はどれも平行で、回っていないから保存力」→見るのは、矢印が回っているかどうかではなく、1周の仕事です。→長方形の道を1つ描いて、左右の辺を比べれば気づけます。式でも、$partial F_y \/ partial x = c$ と $partial F_x \/ partial y = 0$ が等しくありません。
    - 左の辺も力が上向きだからと、$3.0 + 1.0 = 4.0$~J と足す→左の辺では下へ進むので、力と進む向きが逆で、仕事は負です。→足し算だと、横の幅を0に近づけても仕事が0に近づかないので、おかしいと気づけます。
  ]
  #further[アの力の1周の仕事 $c d L$ は、$c$ と長方形の面積の積です。道で囲んだ面積に比例するこの量は、$partial F_y \/ partial x - partial F_x \/ partial y$ と深く結びついています。第16巻第1節「循環」から、この結びつきを調べていきます。]
]
