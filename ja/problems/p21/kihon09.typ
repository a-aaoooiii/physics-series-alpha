#import "/template/companion.typ": *
// 本編との違い：例題「ローレンツゲージで残る自由度」・確認問題7.1 は、2組のポテンシャルを結ぶ χ を1つ求める。ここは5組を場で見分け（違う場が1組まじっている）、2つのゲージの条件で分類し、条件が保たれるか壊れるかを χ の式から説明する。
#problem([9], level: "kihon", title: [ポテンシャルの名札を読む], fuda: "21-7", time: [20分], types: ([説明],))[
  次の表は、5組のポテンシャルです。どれも $A_x = A_y = 0$ で、$E_0$、$beta$、$kappa$ は0でない定数、$c$ は光の速さです。電荷も電流もない場所の、一様な電場 $bold(E) = (0, 0, E_0)$、$bold(B) = bold(0)$ を表すつもりで作りましたが、1組だけ、違う場を表すものがまじっています。

  #align(center, table(columns: (auto, auto, auto), align: (center, left, left), inset: (x: 12pt, y: 5pt), stroke: 0.5pt + c.sub,
    [組], [$phi$], [$A_z$],
    [(a)], [$-E_0 z \/ 2$], [$-E_0 t \/ 2$],
    [(b)], [$-E_0 z$], [$beta z$],
    [(c)], [$-E_0 z + kappa t$], [$-kappa z \/ c^2$],
    [(d)], [$-E_0 z + kappa t$], [$0$],
    [(e)], [$-E_0 z$], [$-E_0 t$],
  ))

  電場と磁場は $bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$ で求まります。クーロンゲージの条件は $op("div") bold(A) = 0$、ローレンツゲージの条件は $op("div") bold(A) + (1 \/ c^2) partial phi \/ partial t = 0$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　5組の電場と磁場を求め、違う場を表すものを見つけなさい。],
    [(2)　残りの4組について、クーロンゲージの条件とローレンツゲージの条件を満たすかどうかを調べ、表にまとめなさい。],
    [(3)　(a) から (b)、(c)、(d) のそれぞれへ移るゲージ変換 $bold(A)' = bold(A) + nabla chi$、$phi' = phi - partial chi \/ partial t$ の $chi$ を求めなさい。また、それぞれの $chi$ について
      $ nabla^2 chi, quad nabla^2 chi - 1 / c^2 (partial^2 chi) / (partial t^2) $
      を計算し、その値を使って、(2) の表で条件が保たれたり壊れたりする理由を説明しなさい。],
  )
]
