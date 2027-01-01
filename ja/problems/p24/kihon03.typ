#import "/template/companion.typ": *
// 本編との違い：図2.2 は、入射角が 90° に近づくと反射率が1に近づくことを図で見せるだけ。到達テスト1 は 60° の値を計算する。ここは面とのなす角を小さい量として1次の近似で反射率の傾きを出し、屈折率によらず1になる理由を、弦のつなぎ目と並べて説明する。
#problem([3], level: "kihon", title: [すれすれの角度で見ると、どんな面も鏡になる], fuda: "24-2, 2-1", time: [20分], types: ([見積もり], [説明]))[
  低い太陽の光は、静かな水面でまぶしく光ります。空気（屈折率1）から、屈折率 $n$（$n > 1$）の物質の平らな面に、すれすれの角度で光が当たる場合を調べなさい。光の進む向きと面のなす角を $phi$（ラジアン）とすると、入射角は $theta_1 = 90 degree - phi$ です。屈折角を $theta_2$ とすると、反射の振幅の比は
  $ r_upright(s) = (cos theta_1 - n cos theta_2) / (cos theta_1 + n cos theta_2), quad r_upright(p) = (n cos theta_1 - cos theta_2) / (n cos theta_1 + cos theta_2) $
  です（電場が入射面に垂直な s 偏光は電場の比、入射面の中にある p 偏光は磁場の強さの比）。反射率は $R_upright(s) = r_upright(s)^2$、$R_upright(p) = r_upright(p)^2$ です。$phi$ は小さいとし、$phi$ の1次の項まで残します（2次以上の項は落とします）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$cos theta_1 approx phi$ と $n cos theta_2 approx sqrt(n^2 - 1)$ を示しなさい。それを使って、次の式を示しなさい。
    $ R_upright(s) approx 1 - (4 phi) / sqrt(n^2 - 1), quad R_upright(p) approx 1 - (4 n^2 phi) / sqrt(n^2 - 1) $],
    [(2)　水（$n = 4 \/ 3$）の面に $phi = 0.020$~rad（約 $1.1 degree$）で当たるとき、$R_upright(s)$ と $R_upright(p)$ を見積もりなさい。s 偏光と p 偏光を同じ強さで含む自然光では、反射率はいくらですか（$sqrt(7) approx 2.65$ を使ってよい）。],
    [(3)　$phi -> 0$ では、$n$ がいくつでも（$n > 1$ なら）反射率は1に近づきます。その理由を、弦のつなぎ目と比べて説明しなさい。インピーダンス $Z_1$ の弦から $Z_2$ の弦へ進む波では、反射波と入射波の、点の速度の振幅の比は $(Z_1 - Z_2) \/ (Z_1 + Z_2)$ です。また、自然光がすれすれの角度ではね返ると、反射光にはどちらの偏光が多く含まれますか。],
  )
]
