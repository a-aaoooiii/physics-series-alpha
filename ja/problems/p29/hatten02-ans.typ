#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：K の軸（灰の破線）と、時計回りに ε = 18.9° 回った S″ の軸（青）。橙の矢印は、S が動く向きの逆（K で (0.60, 0.64)、S″ で (0.36, 0.80) の向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let e = calc.atan2(35, 12)
  let L = 2.9
  let st = (paint: c.sub, thickness: 0.9pt, dash: "dashed")
  line((-0.4, 0), (L, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.4), (0, L), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[K の $x$ 軸])
  content((-0.08, L), anchor: "east", lab(size: 8pt, fill: c.sub)[K の $y$ 軸])
  let rot(a, l) = (l * calc.cos(a), l * calc.sin(a))
  arr(rot(180deg - e, 0.4), rot(-e, L), color: c.blue, w: 1.1pt)
  arr(rot(270deg - e, 0.4), rot(90deg - e, L), color: c.blue, w: 1.1pt)
  content((L * calc.cos(e) + 0.08, -L * calc.sin(e)), anchor: "west", lab(size: 8pt, fill: c.blue)[$x''$ 軸])
  content((L * calc.sin(e) + 0.04, L * calc.cos(e) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$y''$ 軸])
  // 矢印 u の向き
  let a = calc.atan2(0.60, 0.64)
  arr((0, 0), rot(a, 2.5), color: c.orange, w: 1.4pt)
  content((2.5 * calc.cos(a) + 0.1, 2.5 * calc.sin(a) + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[S の速度の逆向き])
  // 角
  arc((0, 0), start: -e, stop: 0deg, radius: 1.9, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", fill: c.ink, scale: 0.35))
  content((2.08 * calc.cos(e / 2), -2.08 * calc.sin(e / 2)), anchor: "west", lab(size: 8pt)[$epsilon$])
  arc((0, 0), start: 0deg, stop: a, radius: 1.25, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt))
  content((1.32 * calc.cos(20deg), 1.32 * calc.sin(20deg)), anchor: "west", lab(size: 8pt, fill: c.sub)[$47 degree$])
  arc((0, 0), start: -e, stop: a, radius: 0.75, anchor: "origin", stroke: (paint: c.blue, thickness: 0.7pt))
  content((0.72 * calc.cos(-e) - 0.05, -0.72 * calc.sin(e) - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$66 degree$])
})

#solution([2], level: "hatten", title: [直角な2つの速さ：順番を変えると、何が変わるか], display: [直角な2つの速さ：\ 順番を変えると、何が変わるか], aim: [2つのローレンツ変換を続けたものを行列の積として計算し、速さ・速度の向き・軸の向きを分けて読みとること。], fuda: "29-3, 29-6, 29-7, 8-2", back: [第3節の変換の行列、第7節の速度の合成（横の成分）、第6節の「変換の行列の転置」を使う計算、第8巻の行列の積と回転行列])[
  #plan[
    速度そのものは、速度の合成の式で出ます。どの順番でも成り立つ性質は、変換を行列で書くと見えます。2つの変換の行列はどちらも対称なので、積の順番を変えたものは、もとの積の転置です。転置しても変わらない成分が何を表すかを考えます。

    軸の向きは、1本の同じ矢印（S の速度）を、S″ と K の両方で測って比べます。成分が違えば、違いは軸の向きから来ています。成分のつくる角が、回った角 $epsilon$ です。(3) は、その角の余弦を $gamma$ だけで書き直します。
  ]
  #solve[
    #strong[(1)]　「$x$ が先」では、S″ の原点は、S′ で速度 $(0, beta_2 c)$ で動きます。S′ は S に対して $x$ の向きに $beta_1 c$ で動くので、速度の合成の式に、$u'_x = 0$、$u'_y = beta_2 c$、$V = beta_1 c$ を入れます。「$y$ が先」では、$x$ と $y$ の役割が入れかわります。S で測った S″ の速度は、順に次のとおりです。
    $ (beta_1 c, beta_2 / gamma_1 c), quad (beta_1 / gamma_2 c, beta_2 c) $

    $beta_1 = 0.60$、$beta_2 = 0.80$ では $gamma_1 = 5 \/ 4$、$gamma_2 = 5 \/ 3$ です。「$x$ が先」は $(0.60, 0.64) c$、「$y$ が先」は $(0.36, 0.80) c$ となり、向きが違います。速さの2乗は、$0.60^2 + 0.64^2 = 0.7696$ と $0.36^2 + 0.80^2 = 0.7696$ で、同じです。

    どんな $beta_1$、$beta_2$ でも速さが同じことを示します。$(c t, x, y)$ をたてに並べると、$x$ の向きの変換と $y$ の向きの変換は、次の行列です。
    $ X = mat(row-gap: #0.5em, column-gap: #0.9em, gamma_1, -gamma_1 beta_1, 0; -gamma_1 beta_1, gamma_1, 0; 0, 0, 1), quad Y = mat(row-gap: #0.5em, column-gap: #0.9em, gamma_2, 0, -gamma_2 beta_2; 0, 1, 0; -gamma_2 beta_2, 0, gamma_2) $

    先に行う変換が右に来るので、「$x$ が先」は $Y X$、「$y$ が先」は $X Y$ です。転置の規則 $(A B)^upright(T) = B^upright(T) A^upright(T)$ を使い、$X$ と $Y$ がどちらも対称なことに注意すると、次のようになります。
    $ (Y X)^upright(T) = X^upright(T) Y^upright(T) = X Y $
    2つの順番の行列は、たがいに転置です。

    転置しても、対角の成分は変わりません。そこで、左上の成分の意味を考えます。S の原点に止まった時計が時間 $Delta t$ をあけて2回刻むと、差は $(c Delta t, 0, 0)$ です。これに行列をかけると、S″ での時間の差は、左上の成分に $Delta t$ をかけたものになります。

    S″ では、この時計は S と同じ速度で動いています。時間の遅れの式から、左上の成分は、S と S″ の相対的な速さで決まるローレンツ因子 $gamma$ です。2つの順番で左上の成分が同じなので、$gamma$ が同じで、速さも同じです。

    $Y X$ をかけ算で求めると、左上の成分は $gamma_1 gamma_2$ です。
    $ Y X = mat(row-gap: #0.5em, column-gap: #0.9em, gamma_1 gamma_2, -gamma_1 gamma_2 beta_1, -gamma_2 beta_2; -gamma_1 beta_1, gamma_1, 0; -gamma_1 gamma_2 beta_2, gamma_1 gamma_2 beta_1 beta_2, gamma_2) $
    数値では $gamma = gamma_1 gamma_2 = 25 \/ 12$ で、速さは $c sqrt(1 - (12 \/ 25)^2) = c sqrt(0.7696) approx 0.88 c$ です。

    #kotae[「$x$ が先」は $(0.60, 0.64) c$、「$y$ が先」は $(0.36, 0.80) c$。向きは違うが、速さはどちらも $0.88 c$。\
    2つの行列はたがいに転置なので、左上の成分 $gamma = gamma_1 gamma_2$ が等しく、速さはいつも同じ。]

    #strong[(2)]　S の原点に止まった時計の差 $(c Delta t, 0, 0)$ に $Y X$ をかけると、第1列に $c Delta t$ をかけたものになります。S″ で測った S の速度は、位置の差を時間の差で割って求めます。
    $ ((-gamma_1 beta_1) / (gamma_1 gamma_2) c, (-gamma_1 gamma_2 beta_2) / (gamma_1 gamma_2) c) = (-beta_1 / gamma_2 c, -beta_2 c) = (-0.36, -0.80) c $

    いっぽう、K で測った S の速度は $-bold(u) = (-0.60, -0.64) c$ です。K と S″ は同じ速度で動いているので、たがいに止まっています。時刻の刻みも、物の長さも同じに測るので、違ってよいのは軸の向きだけです。同じ1本の矢印（S の速度）の成分が違うのですから、2つの系の軸は平行ではありません。

    回った角は、2組の成分がつくる角です。符号をどちらも逆にした $(0.60, 0.64)$ と $(0.36, 0.80)$ で、内積を、長さの2乗 $0.7696$ で割ります。
    $ cos epsilon = (0.60 times 0.36 + 0.64 times 0.80) / 0.7696 = 0.728 / 0.7696 = 35 / 37 $

    向きを図1で読みます。S の速度の逆向きの矢印は、K の $x$ 軸からは $47 degree$（$tan$ が $16 \/ 15$）、S″ の $x''$ 軸からは $66 degree$（$tan$ が $20 \/ 9$）の向きにあります。同じ矢印までの角が S″ のほうで大きいのは、$x''$ 軸が、$x$ 軸より時計回りの側にあるからです。

    #zu([1], fig1, [K の軸（灰色の破線）と S″ の軸（青）。どちらの系でも同じ1本の矢印（橙）が、K では $(0.60, 0.64)$、S″ では $(0.36, 0.80)$ の向きに測られる。S″ の軸は、時計回りに $epsilon$ だけ回っている。])

    #kotae[S″ で測った S の速度は $(-0.36, -0.80) c$ で、$-bold(u)$ と違うので、軸は平行ではない。S″ の軸は、K の軸から時計回りに回っていて、$cos epsilon = 35 \/ 37$（$epsilon approx 19 degree$）。]

    #strong[(3)]　(2) の計算を文字で行います。$c$ で割った2組の成分は $(beta_1, beta_2 \/ gamma_1)$ と $(beta_1 \/ gamma_2, beta_2)$ で、長さの2乗は $1 - 1 \/ (gamma_1^2 gamma_2^2)$ です。
    $ cos epsilon = (beta_1^2 \/ gamma_2 + beta_2^2 \/ gamma_1) / (1 - 1 \/ (gamma_1^2 gamma_2^2)) $

    $beta_1^2 = (gamma_1^2 - 1) \/ gamma_1^2$、$beta_2^2 = (gamma_2^2 - 1) \/ gamma_2^2$ を入れ、分母と分子に $gamma_1^2 gamma_2^2$ をかけます。分子は、$gamma_1 + gamma_2$ でくくれます。
    $ cos epsilon &= (gamma_2 (gamma_1^2 - 1) + gamma_1 (gamma_2^2 - 1)) / (gamma_1^2 gamma_2^2 - 1) \
      &= (gamma_1 gamma_2 (gamma_1 + gamma_2) - (gamma_1 + gamma_2)) / (gamma_1^2 gamma_2^2 - 1) \
      &= ((gamma_1 + gamma_2) (gamma_1 gamma_2 - 1)) / ((gamma_1 gamma_2 + 1) (gamma_1 gamma_2 - 1)) = (gamma_1 + gamma_2) / (1 + gamma_1 gamma_2) $

    $beta_1$、$beta_2$ が小さいときは、$cos epsilon$ がほとんど1なので、1との差を計算します。通分すると、分子は因数分解できます。
    $ 1 - cos epsilon = (1 + gamma_1 gamma_2 - gamma_1 - gamma_2) / (1 + gamma_1 gamma_2) = ((gamma_1 - 1) (gamma_2 - 1)) / (1 + gamma_1 gamma_2) $
    左辺はおよそ $epsilon^2 \/ 2$ です。右辺は、$gamma_1 - 1 approx beta_1^2 \/ 2$、$gamma_2 - 1 approx beta_2^2 \/ 2$ で、分母はほぼ2なので、およそ $beta_1^2 beta_2^2 \/ 8$ です。したがって $epsilon approx beta_1 beta_2 \/ 2$ です。

    軸が回るわけを、$Y X$ の第3行で見ます。S の $x$ 軸の上で、S の時刻0に起きるできごと（$c t = 0$、$y = 0$）を変換すると、次のようになります。
    $ y'' = gamma_1 gamma_2 beta_1 beta_2 x $
    S の $x$ 軸の上に並んだできごとが、$x$ に比例して $y''$ の向きへずれます。

    このずれのもとは、「同時」の違いです。S で同時のできごとは、S′ では時刻が $c t' = -gamma_1 beta_1 x$ と、$x$ によって違います。S″ は S′ に対して $y'$ の向きに動くので、時刻が違えば、$y''$ の値も $-gamma_2 beta_2 c t'$ だけ違ってきます。$x$ の向きの変換で生まれた時刻のずれが、$y$ の向きの変換で、位置のずれに変わるのです。

    ただし、軸を平行に保つ K への変換でも、$x$ と $y$ はまざります。位置のうち、$bold(u)$ に平行な成分だけが $gamma$ 倍になるからです。$bold(u)$ の向きの単位ベクトルを $(n_x, n_y)$ とすると、$x$ が $y$ 座標に入る割合も、$y$ が $x$ 座標に入る割合も $(gamma - 1) n_x n_y$ で、遅いときはどちらもおよそ $beta_1 beta_2 \/ 2$ です。

    S″ では、$x$ が $y''$ に入る割合が、遅いときにおよそ $beta_1 beta_2$ で、$y$ が $x''$ に入る割合は0です（$Y X$ の第2行の右端）。K のつりあったまざり方と比べると、$beta_1 beta_2 \/ 2$ ずつ、逆向きに違います。この違いが、軸の回転 $epsilon approx beta_1 beta_2 \/ 2$ です。

    ガリレイ変換では、どの系でも時刻が同じなので、時刻のずれが生まれません。2つの変換を続けても $x'' = x - beta_1 c t$、$y'' = y - beta_2 c t$ で、$x$ と $y$ はまざらず、軸は回りません。

    #kotae[$cos epsilon = (gamma_1 + gamma_2) \/ (1 + gamma_1 gamma_2)$。遅いときは $epsilon approx beta_1 beta_2 \/ 2$。\
    1つめの変換で生まれる同時のずれが、2つめの変換で横の位置のずれに変わるから。ガリレイ変換では、どの系でも時刻が同じなので、軸は回らない。]
  ]
  #verify(
    limit: [$beta_2 -> 0$ とすると $gamma_2 -> 1$ で、$cos epsilon -> (gamma_1 + 1) \/ (1 + gamma_1) = 1$ となり、変換が1つなら軸は回りません。両方が光の速さに近づくと $cos epsilon -> 0$ で、$epsilon$ は $90 degree$ に近づきます。],
    number: [$gamma_1 = 5 \/ 4$、$gamma_2 = 5 \/ 3$ を (3) の式に入れると、分子は $35 \/ 12$、分母は $1 + 25 \/ 12 = 37 \/ 12$ で、$cos epsilon = 35 \/ 37$ となり、(2) と一致します。],
    other-label: [相対性],
    other: [S″ で測った S の速さは $c sqrt(0.36^2 + 0.80^2) = c sqrt(0.7696)$ で、S で測った S″ の速さと同じです。軸の向きが違っても、2つの系のたがいの速さは等しくなっています。],
  )
  #pitfall[
    #slip([(1) で、S″ の速度を、2つの速度をそのまま足した $(0.60, 0.80) c$ とする], [S で測ると、S′ での横の動きには $gamma_1$ 倍の時間がかかるので、横の成分は $1 \/ gamma_1$ 倍になります。], [速さが $c sqrt(0.36 + 0.64) = c$ となり、光より遅いものを合成したのに、ちょうど光の速さになってしまいます。])
    #slip([「$x$ が先」の行列を $X Y$ とする], [列ベクトルには、右の行列から順にかかります。先に行う $X$ が右です。], [S で測った速度が $(0.36, 0.80) c$ になります。「$x$ が先」では、S″ は S′ に対して $x'$ の向きに動かないので、S で測った $x$ 成分は、S′ と同じ $0.60 c$ のはずです。])
    #slip([(2) で、成分が反時計回りに変わったから、軸も反時計回りに回ったとする], [矢印は1本で、動いたのは測る側の軸です。軸が時計回りに回ると、成分は反時計回りに変わります。], [$cos epsilon = 35 \/ 37$、$sin epsilon = 12 \/ 37$ で、K の成分 $(0.60, 0.64)$ を直してみます。軸が時計回りなら $x''$ 成分は $(35 times 0.60 - 12 times 0.64) \/ 37 = 0.36$ で合いますが、反時計回りなら約 $0.78$ になり、合いません。])
  ]
  #further[
    速度の向きが少しずつ変わる運動では、この小さな回転 $beta_1 beta_2 \/ 2$ が、つぎつぎに積み重なります。円を描く電子の軸が回るこの効果は、第43巻第5節「スピン軌道相互作用」で、エネルギーの式に $1 \/ 2$ をつける役をします。
  ]
]
