#import "/template/companion.typ": *

#solution([9], level: "kihon", title: [ポテンシャルの名札を読む], aim: [ポテンシャルの見かけではなく、場を計算して同じかどうかを見分けること。ゲージの条件が保たれるかどうかを、$chi$ が満たす式で判断すること。], fuda: "21-7", back: [第7節のゲージ変換、クーロンゲージ、ローレンツゲージ])[
  #plan[電場には、$phi$ の傾きと $bold(A)$ の時間変化の両方が入るので、必ず2つを足してから比べます。

  (3) では、$bold(A)$ の差から $chi$ の $z$ での微分が、$phi$ の差から $chi$ の $t$ での微分がわかります。(a) は両方の条件を満たすので、変換で足される量が0かどうかを見れば、条件が保たれるかどうかがわかります。]
  #solve[
    #strong[(1)]　どの組も、$A_z$ だけがあって、それは $x$ と $y$ によらないので、$op("rot") bold(A) = bold(0)$ です。磁場はすべて0です。電場は $z$ 成分だけで、$E_z = -partial phi \/ partial z - partial A_z \/ partial t$ です。
    $ ("a") &: quad E_0 / 2 + E_0 / 2 = E_0 \
      ("b"), ("c"), ("d") &: quad E_0 + 0 = E_0 \
      ("e") &: quad E_0 + E_0 = 2 E_0 $
    (b) と (c) の $A_z$ は時間によらず、(c) と (d) の $phi$ の $kappa t$ は場所によらないので、電場には現れません。(e) は、$phi$ だけでも $bold(A)$ だけでも $E_0$ になるものを、両方入れてしまったものです。
    #kotae[(a)〜(d) は $E_z = E_0$、(e) だけが $E_z = 2 E_0$ で、違う場を表す（磁場はすべて0）。]

    #strong[(2)]　$op("div") bold(A) = partial A_z \/ partial z$ と、$(1 \/ c^2) partial phi \/ partial t$ を計算します。
    #align(center, table(columns: (auto, auto, auto, auto, auto), align: center + horizon, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.sub,
      [組], [$op("div") bold(A)$], [$op("div") bold(A) + (1 \/ c^2) partial phi \/ partial t$], [クーロン\ ゲージ], [ローレンツ\ ゲージ],
      [(a)], [$0$], [$0$], [満たす], [満たす],
      [(b)], [$beta$], [$beta$], [満たさない], [満たさない],
      [(c)], [$-kappa \/ c^2$], [$-kappa \/ c^2 + kappa \/ c^2 = 0$], [満たさない], [満たす],
      [(d)], [$0$], [$kappa \/ c^2$], [満たす], [満たさない],
    ))
    #kotae[クーロンゲージは (a) と (d)、ローレンツゲージは (a) と (c) が満たす。]

    #strong[(3)]　(a) の $phi$ と $A_z$ から始めるので、移る先を $phi'$、$A'_z$ とすると、$chi$ は
    $ (partial chi) / (partial z) = A'_z + (E_0 t) / 2, quad (partial chi) / (partial t) = -(E_0 z) / 2 - phi' $
    を満たします。(b) なら $partial chi \/ partial z = beta z + E_0 t \/ 2$、$partial chi \/ partial t = E_0 z \/ 2$ です。$partial chi \/ partial z$ を $z$ で積分すると
    $ chi = (E_0 z t) / 2 + (beta z^2) / 2 + f(t) $
    です。$f(t)$ は、$z$ によらない関数です。これを $t$ で微分して、$partial chi \/ partial t = E_0 z \/ 2$ と比べると、$f'(t) = 0$ なので、$f = 0$ としてかまいません。(c) と (d) では、$partial chi \/ partial t = E_0 z \/ 2 - kappa t$ なので、$f = -kappa t^2 \/ 2$ になります。まとめると、次のとおりです。
    $ ("b") &: quad chi = (E_0 z t) / 2 + (beta z^2) / 2 \
      ("c") &: quad chi = (E_0 z t) / 2 - (kappa t^2) / 2 - (kappa z^2) / (2 c^2) \
      ("d") &: quad chi = (E_0 z t) / 2 - (kappa t^2) / 2 $

    2つの量を計算します。$E_0 z t \/ 2$ は、$z$ で2回微分しても $t$ で2回微分しても0なので、ほかの項だけを微分します。
    #align(center, table(columns: (auto, auto, auto), align: center + horizon, inset: (x: 12pt, y: 5pt), stroke: 0.5pt + c.sub,
      [移る先], [$nabla^2 chi$], [$nabla^2 chi - (1 \/ c^2) partial^2 chi \/ partial t^2$],
      [(b)], [$beta$], [$beta$],
      [(c)], [$-kappa \/ c^2$], [$-kappa \/ c^2 + kappa \/ c^2 = 0$],
      [(d)], [$0$], [$kappa \/ c^2$],
    ))

    ゲージ変換をすると、$op("div") bold(A)$ には $nabla^2 chi$ が足されます。$op("div") bold(A) + (1 \/ c^2) partial phi \/ partial t$ には、$phi$ の変化 $-partial chi \/ partial t$ の分も入るので、$nabla^2 chi - (1 \/ c^2) partial^2 chi \/ partial t^2$ が足されます。(a) では、どちらの量も0でした。だから、この表の値が、そのまま移った先の (2) の値になります。

    つまり、表の1つめの量が0ならクーロンゲージの条件が保たれ、2つめの量が0ならローレンツゲージの条件が保たれます。0でなければ、壊れます。(c) は、$z^2$ の項と $t^2$ の項が打ち消し合って、ローレンツゲージの条件だけを保ちます。(d) は、$z^2$ の項がないので、クーロンゲージの条件だけを保ちます。(b) は、$z^2$ の項だけがあるので、両方を壊します。
    #kotae[$chi$ は、$E_0 z t \/ 2$ に、(b) $beta z^2 \/ 2$、(c) $-kappa t^2 \/ 2 - kappa z^2 \/ (2 c^2)$、(d) $-kappa t^2 \/ 2$ を足したもの。\ 1つめの量が0ならクーロン、2つめの量が0ならローレンツの条件が保たれる。]
  ]
  #verify(
    unit: [$kappa t$ は $phi$ の一部なので、$kappa$ の単位は V/s です。$kappa z \/ c^2$ の単位は $("V/s") times "m" \/ ("m"^2\/"s"^2) = "V·s/m"$ で、$bold(A)$ の単位と同じです。],
    limit: [$kappa$ を0に近づけると、(c) と (d) は、どちらも $phi = -E_0 z$、$bold(A) = bold(0)$ という、見慣れた形になります。このとき表の値はすべて0で、2つの条件を両方とも満たします。$beta$ を0に近づけた (b) も、同じ形です。],
    other: [(a) から (e) へ移る $chi$ を探してみます。(3) と同じ式から $partial chi \/ partial z = -E_0 t \/ 2$、$partial chi \/ partial t = E_0 z \/ 2$ です。前の式を $t$ で微分すると $-E_0 \/ 2$、あとの式を $z$ で微分すると $E_0 \/ 2$ で、食い違います。このような $chi$ はないので、(e) は、たしかに違う場を表しています。],
  )
  #pitfall[
    - 電場を $-nabla phi$ だけで計算する→$bold(A)$ が時間とともに変わるときは、$-partial bold(A) \/ partial t$ も足します。→(a) が $E_0 \/ 2$、(b)〜(e) が $E_0$ になり、(a) を仲間はずれにしてしまいます。(3) で (a) から (b) へ移る $chi$ が見つかることは、2つが同じ場だという証拠なので、そこで気づけます。
    - (c) と (d) の $chi$ を、$partial chi \/ partial z$ だけから決めて、$-kappa t^2 \/ 2$ を落とす→$z$ で積分したときの「定数」は、$t$ の関数でもかまいません。→この $chi$ で $phi$ を変換すると $phi' = -E_0 z$ になり、$kappa t$ が出てこないので、気づけます。
  ]
  #further[(a) から (c) へは、ローレンツゲージの条件を保ったまま移れました。条件を1つ課しても、$nabla^2 chi - (1 \/ c^2) partial^2 chi \/ partial t^2 = 0$ を満たす $chi$ の分だけ、選び方が残るからです。この条件が、$z$ と $c t$ を対等に扱う形をしている理由は、第31巻第2節「4元ポテンシャル」でわかります。]
]
