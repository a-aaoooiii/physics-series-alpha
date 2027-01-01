#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：断面の磁化電流（橙）。内側の面と内部で上へ、上の面で外へ、外側の面で下へ、下の面で内へ。左右の切り口で鏡のように同じ
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, h) = (0.95, 2.95, 1.7)
  for s in (-1, 1) {
    rect((s * a, 0), (s * b, h), fill: c.gray-l, stroke: none)
    let ar(p, q, w) = arr((s * p.at(0), p.at(1)), (s * q.at(0), q.at(1)), color: c.orange, w: w, s: 0.55)
    ar((a, 0), (a, h), 2.0pt)
    ar((a, h), (b, h), 2.0pt)
    ar((b, h), (b, 0), 2.0pt)
    ar((b, 0), (a, 0), 2.0pt)
    for x in (a + 0.5, a + 1.0, a + 1.5) { ar((x, 0.25), (x, h - 0.25), 0.9pt) }
  }
  line((0, -0.4), (0, h + 0.7), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, h + 0.66), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content(((a + b) / 2, h + 0.18), anchor: "south", lab(size: 8pt)[上の面 $M_0$（外へ）])
  content(((a + b) / 2, -0.24), anchor: "north", lab(size: 8pt)[下の面 $M_0$（内へ）])
  content((b + 0.25, h / 2), anchor: "west", lab(size: 8pt)[外側の面\ $M_0$（下へ）])
  content((-b - 0.2, h / 2), anchor: "east", lab(size: 8pt)[内部 $M_0 \/ s$\ （上へ）])
  line((-b - 0.15, h / 2), (-a - 1.55, h / 2), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.12, -0.62), anchor: "north-east", lab(size: 8pt)[内側の面 $M_0$（上へ）])
  line((-0.75, -0.57), (-a + 0.04, 0.45), stroke: (paint: c.sub, thickness: 0.5pt))
})

#solution([7], level: "kihon", title: [輪の形の磁石：磁場はどこにあるか], aim: [磁化電流を内部と表面のすべてで求めて、電流が閉じることを確かめること。$bold(H)$ が0になるために必要な条件を、回転と発散の両方から言えること。], fuda: "22-6, 22-7, 19-8", back: [第6節の磁化電流、第7節の「自由な電流がないとき」とよくある誤解、第19巻第8節のトロイダルコイル])[
  #plan[磁化の大きさは一定ですが、向き $bold(e)_phi$ は場所で変わります。だから、内部の磁化電流が0とは限らず、回転の式で計算します。磁場は、電流の分布がトロイダルコイルと同じ対称性をもつことを使い、輪にそった円のアンペールの法則で求めます。

  (4) は、場を決めるのが「渦」と「湧き出し」の2つであることを思い出し、どちらも0かどうかを調べます。]
  #solve[
    #strong[(1)]　内部の磁化電流は $bold(J)_upright(b) = op("rot") bold(M)$ です。回転の式で $F(s) = M_0$ とすると
    $ bold(J)_upright(b) = 1 / s (dif) / (dif s) (s M_0) bold(e)_z = M_0 / s bold(e)_z $
    で、上向きに流れ、軸に近いほど強くなります。

    表面の磁化電流は $bold(K)_upright(b) = bold(M) times hat(bold(n))$ で、$hat(bold(n))$ は磁石から外へ向かう法線です。4つの面で、順に計算します。
    - 内側の面（$hat(bold(n)) = -bold(e)_s$）：$M_0 bold(e)_phi times (-bold(e)_s) = M_0 bold(e)_s times bold(e)_phi = M_0 bold(e)_z$（上向き）
    - 外側の面（$hat(bold(n)) = bold(e)_s$）：$M_0 bold(e)_phi times bold(e)_s = -M_0 bold(e)_z$（下向き）
    - 上の面（$hat(bold(n)) = bold(e)_z$）：$M_0 bold(e)_phi times bold(e)_z = M_0 bold(e)_s$（軸から外へ）
    - 下の面（$hat(bold(n)) = -bold(e)_z$）：$-M_0 bold(e)_s$（軸へ向かって内へ）
    #zu([2], fig-k07a, [断面での磁化電流。内側の面と内部を上り、上の面を外へ、外側の面を下り、下の面を通ってもどる。])
    #kotae[内部 $(M_0 \/ s) bold(e)_z$。内側の面 $M_0 bold(e)_z$、外側の面 $-M_0 bold(e)_z$、上の面 $M_0 bold(e)_s$、下の面 $-M_0 bold(e)_s$（図2）。]

    #strong[(2)]　面を流れる電流は、面密度に、流れに垂直な幅をかけたものです。内側の面の幅は、1周の長さ $2 pi a$ なので、電流は $2 pi a M_0$ です。内部の電流は、半径 $s$、幅 $dif s$ の輪（面積 $2 pi s dif s$）に分けて足します。
    $ integral_a^b M_0 / s times 2 pi s dif s = 2 pi M_0 integral_a^b dif s = 2 pi (b - a) M_0 $
    上向きの合計は $2 pi a M_0 + 2 pi (b - a) M_0 = 2 pi b M_0$ です。外側の面の下向きの電流も、幅 $2 pi b$ に $M_0$ をかけた $2 pi b M_0$ なので、等しくなります。
    #kotae[どちらも $2 pi b M_0$。上った電流は、すべて外側の面を下ってもどる。]

    #strong[(3)]　電流は、$z$ 軸を含む平面の中だけを流れ、$z$ 軸のまわりのどの向きでも同じです。トロイダルコイルと同じ対称性なので、磁場は $bold(e)_phi$ の向きで、$z$ 軸を中心とする円の上では、大きさがどこでも同じです。

    高さが磁石の中（$0 < z < h$）にある、半径 $s$ の円をとります。円を縁とする円板を、上向きに通る電流は、$a < s < b$ なら $2 pi a M_0 + 2 pi (s - a) M_0 = 2 pi s M_0$ です。アンペールの法則から
    $ B times 2 pi s = mu_0 times 2 pi s M_0, quad B = mu_0 M_0 $
    です。$s < a$ では、円板を通る電流がないので $B = 0$ です。$s > b$ では、上向きの $2 pi b M_0$ と下向きの $2 pi b M_0$ が打ち消し合い、やはり $B = 0$ です。磁石より上や下にある円では、円板を通る電流がないので、$B = 0$ です。
    #kotae[磁石の中は、どこでも $mu_0 M_0 bold(e)_phi = mu_0 bold(M)$。外は、穴の中も含めて $bold(0)$。]

    #strong[(4)]　$bold(H) = bold(B) \/ mu_0 - bold(M)$ なので、中では $bold(M) - bold(M) = bold(0)$、外では $bold(0) - bold(0) = bold(0)$ です。

    自由な電流がないので、$bold(H)$ には渦がありません（$op("rot") bold(H) = bold(0)$）。けれども、それだけでは足りません。$op("div") bold(B) = 0$ から $op("div") bold(H) = -op("div") bold(M)$ なので、$bold(M)$ が湧き出したり途切れたりする場所があると、そこから $bold(H)$ が生まれます。

    棒磁石では、両端の面で磁化が途切れ、$bold(M) dot hat(bold(n))$ が0ではないので、端の面から $bold(H)$ が湧き出します。輪の形の磁石では、磁化が輪にそってぐるりと閉じています。どの面でも $bold(M)$ は面に平行で $bold(M) dot hat(bold(n)) = 0$、内部でも $op("div") bold(M) = 0$ です。渦も湧き出しもなく、遠くで0に近づく場は、どこでも0です。
    #kotae[$bold(B) \/ mu_0 - bold(M)$ は、中でも外でも $bold(0)$。\ $bold(M)$ が閉じていて、内部で $op("div") bold(M) = 0$、どの表面でも $bold(M) dot hat(bold(n)) = 0$ だから。]
  ]
  #verify(
    unit: [$bold(J)_upright(b) = M_0 \/ s$ は A/m を m で割った $"A/m"^2$ で、電流密度の単位です。],
    limit: [厚さ $b - a$ と高さを変えずに、輪をとても大きくすると、輪の一部は、長さの向きに一様に磁化した、まっすぐな長い棒と同じになります。中の磁場は $mu_0 M_0$、外は0で、一様に磁化した長い円柱の結果と一致します。このとき、内部の電流 $M_0 \/ s$ は0に近づきます。],
  )
  #pitfall[
    #slip([磁化の大きさが一定なので、内部の磁化電流は0だとする], [$op("rot") bold(M) = bold(0)$ になるのは、向きも含めて一様なときです。輪では、向き $bold(e)_phi$ が場所ごとに変わります。], [上向きの $2 pi a M_0$ と下向きの $2 pi b M_0$ が合わなくなり、(2) で気づけます。気づかずに (3) へ進むと、磁石の外にも $mu_0 (a - b) M_0 \/ s$ の磁場が残ってしまいます。])
    #slip([「自由な電流がないから $bold(H) = bold(0)$」とだけ答える], [$bold(H)$ は、渦だけでなく、湧き出しでも決まります。], [輪の磁石では、答えの $bold(H) = bold(0)$ が同じになるので、気づけません。同じ理由を棒磁石や、一様に磁化した球（中の $bold(H)$ は $-bold(M) \/ 3$）に当てはめると、合わないことがわかります。])
  ]
  #further[この輪を1か所だけ切って、せまいすき間をあけると、すき間の両側の面で磁化が途切れ、$bold(H)$ が湧き出します。$bold(B)$ の法線成分はつながるので、すき間には、ほぼ $mu_0 M_0$ の磁場が現れます。閉じた輪が隠していた磁場を、すき間から取り出したことになります。]
]
