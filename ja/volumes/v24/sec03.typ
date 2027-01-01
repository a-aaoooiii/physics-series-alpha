#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：ガラス（左、n1 = 1.5）から空気（右、n2 = 1）への境目で、臨界角より大きい入射角 45° の光が全反射する。
// 右は、ある時刻のエバネッセント波の山（x が一定の横線）。右へ行くほど薄くなり、振幅は e^{−κz} で減る。
// 縮尺：境目にそった山の間隔 2π/k_x = 1.0。このとき 1/κ = (1.061/0.354)/(2π) ≈ 0.48。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.9
  let W = 2.5
  let th1 = 45deg
  let sp = 1.0
  let dd = 0.48
  let wl(body, col, bg: white) = box(fill: bg, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  rect((-W, -H), (0, H), fill: c.blue-l, stroke: none)
  // エバネッセント波の山
  for Y in (-0.4, 0.6, 1.6) {
    for i in range(12) {
      let x0 = i * 0.2
      let a = calc.exp(-(x0 + 0.1) / dd)
      line((x0, Y), (x0 + 0.2, Y), stroke: (paint: c.blue.transparentize((1 - a) * 100%), thickness: 1.4pt))
    }
  }
  arr((0.28, -0.25), (0.28, 0.42), color: c.blue, w: 0.8pt, s: 0.4)
  content((0.4, 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[進む向き])
  // 振幅の減り方
  let y0 = -1.65
  line((0, y0), (W, y0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.05, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  curve(X => (X, y0 + 0.75 * calc.exp(-X / dd)), 0, W - 0.1, n: 80, stroke: (paint: c.orange, thickness: 1.0pt))
  line((dd, y0), (dd, y0 + 0.75 / calc.e), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((dd, y0 - 0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$1 \/ kappa$])
  content((0.62, y0 + 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[振幅 $prop ee^(-kappa z)$])
  // 境目と法線
  line((0, -H), (0, H), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-W, 0), (0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 入射と反射
  let L = 2.3
  let ci = calc.cos(th1)
  let si = calc.sin(th1)
  arr((-L * ci, -L * si), (-0.5 * L * ci, -0.5 * L * si), color: c.red, w: 1.1pt, s: 0.5)
  line((-0.5 * L * ci, -0.5 * L * si), (0, 0), stroke: (paint: c.red, thickness: 1.1pt))
  arr((0, 0), (-L * ci, L * si), color: c.red, w: 1.1pt, s: 0.5)
  let st = (paint: c.ink, thickness: 0.6pt)
  arc((0, 0), start: 180deg, stop: 180deg + th1, radius: 0.62, anchor: "origin", stroke: st)
  content((-0.98 * calc.cos(th1 / 2), -0.98 * calc.sin(th1 / 2)), wl([$theta_1$], c.ink, bg: c.blue-l))
  content((-L * ci - 0.05, -L * si), anchor: "east", lab(size: 8pt, fill: c.red)[入射波])
  content((-L * ci - 0.05, L * si), anchor: "east", lab(size: 8pt, fill: c.red)[反射波])
  content((-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[ガラス（$n_1 = 1.5$）])
  content((W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[空気（$n_2 = 1$）])
})

#opener(no: 3, title: [ブルースター角と全反射], subtitle: [p 偏光が反射しない角と、光がすべてはね返る角])

#goals(time: [80〜100分],
  [p 偏光の反射率が0になる入射角（#strong[ブルースター角]）$tan theta_"B" = n_2 \/ n_1$ を導き、その角で反射した光が s 偏光だけになることを説明できる],
  [屈折率の小さい物質へ出る光で、臨界角 $sin theta_"c" = n_2 \/ n_1$ をこえると#strong[全反射]が起こり、反射率が1になることを示せる],
  [全反射のとき、境目の向こう側にできる#strong[エバネッセント波]の形を求め、しみこむ深さを見積もれる],
)

#prereq[第1・2節（スネルの法則、フレネルの式、反射率）、第23巻第3〜5節（偏光、自然光、物質中の波動方程式）、第3巻第7・10節（複素表示、複素表示の時間平均）、第2巻第6節（複素数の絶対値）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

釣り人がかける偏光サングラスは、水面のぎらぎらした反射を消して、水の中を見やすくします。一方、プールにもぐって水面を見上げると、真上の丸い範囲だけに空が見え、そのまわりの水面は、鏡のように水の中を映します。

どちらも、第2節のフレネルの式の特別な場合です。この節では、p 偏光がまったく反射しない角と、光がすべて反射する場合を調べます。

すべて反射するときにも、境目の向こう側には、ふしぎな形の場が残ります。

#recall(src: [第1・2節、第23巻第3〜5節、第3巻第7・10節、第2巻第6節])[
  - フレネルの式（第2節）：屈折率 $n_1$ の物質から $n_2$ の物質へ入射角 $theta_1$ で当たる光（屈折角 $theta_2$）の反射の振幅の比は
    $ r_"s" = (n_1 cos theta_1 - n_2 cos theta_2) / (n_1 cos theta_1 + n_2 cos theta_2), quad r_"p" = (n_2 cos theta_1 - n_1 cos theta_2) / (n_2 cos theta_1 + n_1 cos theta_2) $
    で、反射率は $R = abs(r)^2$ です。導くのに使ったのは、$omega bold(B) = bold(k) times bold(E)$、$omega bold(D) = -bold(k) times bold(H)$ と境界条件だけで、$cos theta_2$ は屈折波の $k_(2 z) \/ (n_2 k_0)$ として入りました（$k_0 = omega \/ c$）。
  - スネルの法則（第1節）：屈折角は $n_1 sin theta_1 = n_2 sin theta_2$ で決まります。入射波・反射波・屈折波は、波数の境目にそった成分 $k_x = n_1 k_0 sin theta_1$ が同じです。
  - 自然光（第23巻第3・4節）：偏光の向きがでたらめに変わる光で、s と p の成分を同じ強さで含みます。偏光板を通すと、強度は半分になります。
  - 物質中の波動方程式（第23巻第5節）：$partial^2 bold(E) \/ partial t^2 = (c \/ n)^2 nabla^2 bold(E)$ です。
  - 複素数の絶対値（第2巻第6節）：$a$ と $b$ が実数なら、$a + ii b$ と $a - ii b$ の絶対値は、どちらも $sqrt(a^2 + b^2)$ です。
  - 複素表示の時間平均（第3巻第10節）：$x = op("Re")[A ee^(-ii omega t)]$、$y = op("Re")[B ee^(-ii omega t)]$ の積の時間平均は $chevron.l x y chevron.r = (1 \/ 2) op("Re")[A overline(B)]$ です。
]

#part[反射しない角]

#block(breakable:false)[
#step(1, [p 偏光が反射しない条件])[
  $r_"p" = 0$ になるのは、分子が0、つまり
  $ n_2 cos theta_1 = n_1 cos theta_2 $
  のときです。この式とスネルの法則 $n_1 sin theta_1 = n_2 sin theta_2$ から $theta_2$ を消します。
  $ cos theta_2 = n_2 / n_1 cos theta_1, quad sin theta_2 = n_1 / n_2 sin theta_1 $
  なので、$sin^2 theta_2 + cos^2 theta_2 = 1$ に入れて
  $ n_1^2 / n_2^2 sin^2 theta_1 + n_2^2 / n_1^2 (1 - sin^2 theta_1) = 1 $
  です。両辺に $n_1^2 n_2^2$ をかけ、$sin^2 theta_1$ の項を左辺に集めると
  $ (n_1^4 - n_2^4) sin^2 theta_1 = n_1^2 n_2^2 - n_2^4 $
  です。左辺の係数は $(n_1^2 - n_2^2)(n_1^2 + n_2^2)$、右辺は $n_2^2 (n_1^2 - n_2^2)$ なので、$n_1 != n_2$ なら $n_1^2 - n_2^2$ で割って
  $ sin^2 theta_1 = n_2^2 / (n_1^2 + n_2^2), quad cos^2 theta_1 = n_1^2 / (n_1^2 + n_2^2), quad tan theta_1 = n_2 / n_1 $
  です。このとき
  $ cos theta_2 = n_2 / n_1 cos theta_1 = n_2 / sqrt(n_1^2 + n_2^2) = sin theta_1 $
  なので、$theta_1 + theta_2 = 90 degree$ です。反射波と屈折波の進む向きが、ちょうど直角になります。
]
]

#definition(title: [定義　ブルースター角])[
  p 偏光の反射率が0になる入射角 $theta_"B"$
  $ tan theta_"B" = n_2 / n_1 $
  を、#strong[ブルースター角]（Brewster's angle）と呼びます。屈折角は $90 degree - theta_"B"$ です。
]

#readeq[
  - #strong[意味]：ブルースター角で当たった光は、s 偏光の成分だけが反射します。s 偏光の反射率は0になりません。
  - #strong[符号]：$r_"p"$ は $theta_"B"$ を境に符号が変わります。空気からガラスでは、$theta_1 < theta_"B"$ で正、$theta_1 > theta_"B"$ で負です。
  - #strong[単位]：$tan theta_"B"$ は屈折率の比で、単位をもちません。
  - #strong[確かめ]：空気から屈折率1.50のガラスに入るときは $theta_"B" approx 56.3 degree$ です。図2.2でも、ここでp偏光の反射率が0になります。確認問題2.3の正接の式には90°を直接代入できません。角の和を90°に近づけると、分母の絶対値が限りなく大きくなります。
  - #strong[向き]：逆向き（ガラスから空気へ）のブルースター角は $tan theta = n_1 \/ n_2$ の角で、$90 degree - theta_"B"$（ガラスと空気なら $33.7 degree$）です。
]

#block(breakable:false)[
#step(2, [反射光は偏光する])[
  自然光がブルースター角で当たると、反射光には s 偏光の成分しかありません。反射光は、電場が入射面に垂直な直線偏光です。

  ガラス（$n = 1.5$）では、$theta_"B" = 56.3 degree$、$theta_2 = 33.7 degree$ なので、確認問題2.3 の形から
  $ r_"s" = -sin(56.3 degree - 33.7 degree) / (sin 90 degree) approx -0.385, quad R_"s" approx 0.148 $
  です。自然光の半分が s 偏光なので、入ってきた光の約 7.4% が、s 偏光として反射します。ブルースター角から少しずれた角でも、反射光は s 偏光をずっと多く含みます（図2.2）。
]
]

#example("read-7",split:false,title: [水面の反射と偏光サングラス])[
  空気から水（$n = 1.33$）へのブルースター角は、$tan theta_"B" = 1.33$ から $theta_"B" approx 53.1 degree$ です。地平線から $90 degree - 53.1 degree = 36.9 degree$ の高さの太陽の光が、水面ではね返って目に入るとき、その光は s 偏光だけです。

  入射面は鉛直な面なので、反射光の電場は水平に振動しています。

  理想的な偏光サングラスは、水平に振動する反射光を遮ります。水中から来る光が自然光なら、その強度の半分を通します。
]

#part[全反射]

#step(3, [臨界角])[
  こんどは、屈折率の大きい物質から小さい物質へ出る光（$n_1 > n_2$）を考えます。スネルの法則 $sin theta_2 = (n_1 \/ n_2) sin theta_1$ の右辺は、$theta_1$ を大きくすると1をこえることがあります。屈折角 $theta_2$ があるのは
  $ sin theta_1 <= n_2 / n_1 $
  のときだけです。等号の角 $theta_"c"$（#strong[臨界角]、critical angle）では $theta_2 = 90 degree$ で、屈折波は境目をすれすれに進みます。

  この角に近づくと $cos theta_2 -> 0$ なので、フレネルの式から $r_"s" -> 1$、$r_"p" -> 1$ で、反射率は1に近づきます。
]

#block(breakable:false)[
#step(4, [臨界角をこえると])[
  $theta_1 > theta_"c"$ のときも、第1節ステップ2 の議論から、物質2 の場は境目にそって $ee^(ii (k_x x - omega t))$ の形で変わり、$k_x = n_1 k_0 sin theta_1$ です。

  物質2 の中の場 $ee^(ii (k_x x + k_(2 z) z - omega t))$ を波動方程式に入れると、2回の微分で $-(k_x^2 + k_(2 z)^2)$ と $-omega^2$ が出るので（$k_(2 z)$ が複素数でも同じです）
  $ k_x^2 + k_(2 z)^2 = n_2^2 k_0^2 $
  でなければなりません。いまは $k_x > n_2 k_0$ なので
  $ k_(2 z)^2 = n_2^2 k_0^2 - n_1^2 k_0^2 sin^2 theta_1 < 0 $
  で、$k_(2 z)$ は純虚数です。$kappa = k_0 sqrt(n_1^2 sin^2 theta_1 - n_2^2) > 0$ とおくと、$k_(2 z) = plus.minus ii kappa$ です。$k_(2 z) = -ii kappa$ の符号を選ぶと、$ee^(ii k_(2 z) z) = ee^(kappa z)$ は $z$ とともに限りなく大きくなり、場をつくる源のない物質2 の中ではありえません。

  そこで $k_(2 z) = ii kappa$ をとると、物質2 の中の場は
  $ tilde(bold(E))_2 ee^(-kappa z) ee^(ii (k_x x - omega t)) $
  です。境目にそって $+x$ の向きに進み、境目から離れると指数関数で減る波です（図3.1）。
]
]

#zu("3.1", fig31, [左のガラスから右の空気へ、臨界角 $41.8 degree$ をこえる入射角 $45 degree$ で当たる光は全反射します。右の横線は境目に沿って進むエバネッセント波の山です。下の曲線のように、境目から離れるほど振幅が小さくなります。])

#definition(title: [定義　全反射とエバネッセント波])[
  $n_1 > n_2$ のとき、$sin theta_"c" = n_2 \/ n_1$ で決まる角 $theta_"c"$（臨界角）より大きい入射角で当たった光が、すべて反射することを#strong[全反射]（total internal reflection）と呼びます。

  そのとき境目の向こう側にできる、境目にそって進み、境目から離れると
  $ ee^(-kappa z), quad kappa = k_0 sqrt(n_1^2 sin^2 theta_1 - n_2^2) $
  で減る場を、#strong[エバネッセント波]（evanescent wave）と呼びます。
]

#readeq[
  - #strong[意味]：振幅は、境目から $1 \/ kappa$ 離れるごとに $1 \/ ee$ 倍になります。光の波長くらいの深さまでしか、しみこみません。
  - #strong[単位]：根号の中は単位をもたないので、$kappa$ は $k_0$ と同じ 1/m で、$1 \/ kappa$ は長さです。
  - #strong[確かめ]：$theta_1 -> theta_"c"$ では $n_1 sin theta_1 -> n_2$ で $kappa -> 0$ となり、場は減らずに境目をすれすれに進む屈折波（ステップ3）につながります。
  - #strong[記号]：この $kappa$ は 1/m の単位をもつ減り方の定数で、第23巻第6節の複素屈折率の虚部 $kappa$（単位なし）とは別のものです。
]

#block(breakable:false)[
#step(5, [すべてが反射する])[
  フレネルの式を導くのに使ったのは、$omega bold(B) = bold(k) times bold(E)$、$omega bold(D) = -bold(k) times bold(H)$ と境界条件だけでした。どちらも場の微分を $ii bold(k)$ と $-ii omega$ に置きかえただけの式なので、$bold(k)_2$ の成分が複素数でも、同じ計算がそのまま成り立ちます。

  $cos theta_2$ の代わりに $k_(2 z) \/ (n_2 k_0) = ii kappa \/ (n_2 k_0)$ を入れると
  $ r_"s" = (n_1 cos theta_1 - ii kappa \/ k_0) / (n_1 cos theta_1 + ii kappa \/ k_0), quad r_"p" = (n_2 cos theta_1 - ii n_1 kappa \/ (n_2 k_0)) / (n_2 cos theta_1 + ii n_1 kappa \/ (n_2 k_0)) $
  です。どちらも、分子と分母が $a - ii b$ と $a + ii b$（$a$、$b$ は実数）の形なので、絶対値が等しく、$abs(r_"s") = abs(r_"p") = 1$ です。

  反射率は1で、光はすべて反射します。反射で変わるのは位相だけで、その変わり方は s と p で違います。

  物質2 にはエバネッセント波があるのに、エネルギーは向こう側へ流れていきません。エネルギーの流れの境目に垂直な成分は、時間平均すると0になります（確認問題3.3）。
]
]

#example("read-8",split:false,title: [プリズムと光ファイバー])[
  ガラス（$n = 1.50$）から空気への臨界角は、$sin theta_"c" = 1 \/ 1.50$ から $theta_"c" approx 41.8 degree$ です。双眼鏡の中の直角プリズムでは、光が斜めの面に $45 degree$ で当たり、全反射で向きを $90 degree$ 変えます。$45 degree$ では
  $ kappa = k_0 sqrt(1.50^2 times 0.500 - 1) = k_0 sqrt(0.125) approx 0.354 k_0 $
  で、真空の中の波長 $600$~nm の光のしみこむ深さは $1 \/ kappa = lambda_0 \/ (2 pi times 0.354) approx 270$~nm です。

  光ファイバーは、屈折率 1.46 の細いガラスの芯を、屈折率 1.44 のガラスで包んだものです。

  芯と外側の境目の臨界角は、$sin theta_"c" = 1.44 \/ 1.46$ から約 $80.5 degree$ です。芯の軸と $9.5 degree$ より小さい角をなして進む光は、境目でくり返し全反射して、芯の中を遠くまで運ばれます。
]

#misread[
  「全反射では、光は境目の向こう側に少しも入らない」は誤りです。向こう側には、波長くらいの深さまでエバネッセント波があります。

  ただ、エネルギーは時間平均で向こうへ流れないので、反射率は1です。ガラスの境目から、波長より近いところに別のガラスを置くと、エバネッセント波がそのガラスに届き、光の一部が、すき間を通りぬけて進みます。
]

#stuck[
  #qa(
    [ステップ4で、物質2 の場が $ee^(ii (k_x x - omega t))$ の形で、$k_x$ が入射波と同じになるのはなぜですか。],
    [第1節ステップ2 の議論は、屈折波が実際にどんな形かによらず、境目の上で位相がそろうことだけを使っていました。そのため、屈折角がなくなっても、物質2 の場の境目にそった波数と角振動数は、入射波と同じです。変わるのは、$z$ の向きの形が、振動から指数関数の減少になることだけです。],
  )
]

#summary[$tan theta_"B" = n_2 \/ n_1$ では p 偏光が反射しません。$n_1 > n_2$ で臨界角をこえると光はすべて反射し、向こう側には $ee^(-kappa z)$ で減るエバネッセント波が残ります。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  空気（$n = 1.00$）と水（$n = 1.33$）の境目について、次の問いに答えなさい。どちらも透明で比透磁率は1です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　空気から水へ当たる光のブルースター角と、そのときの屈折角を求め、和が $90 degree$ であることを確かめなさい。],
    [(2)　水の中から水面に当たる光のブルースター角と、臨界角を求めなさい。どちらが大きいですか。],
  )
]

#exercise("s3.2", [3.2])[
  屈折率 $n_1$ の円柱形の芯を、屈折率 $n_2<n_1$ の物質で包みます。屈折率1の空気から、軸に垂直な端面へ、軸となす角 $alpha>0$ で光を入れます。光は軸を含む平面内を進み、芯の側面に当たります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　芯と外側の境目で全反射が起こる条件が、$sin alpha < sqrt(n_1^2 - n_2^2)$ であることを示しなさい。],
    [(2)　$n_1 = 1.46$、$n_2 = 1.44$ のとき、$alpha$ の上限を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  ガラス（$n_1$）から空気（$n_2 = 1$）への境目で、s 偏光の光が全反射します。境目を $z=0$、空気を $z>0$、入射面を $x z$ 平面とし、入射角を $theta_1$、真空の波数を $k_0=omega \/ c$ とします。空気の中の電場は、$k_x = n_1 k_0 sin theta_1$ として $bold(E) = op("Re")[E_0 ee^(-kappa z) ee^(ii (k_x x - omega t))] bold(e)_y$ です（$E_0$ は正、$kappa>0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega tilde(bold(B)) = bold(k) times tilde(bold(E))$（$bold(k) = (k_x, 0, ii kappa)$）から、磁場の複素振幅を求めなさい。],
    [(2)　ポインティングベクトル $bold(S) = bold(E) times bold(H)$ の $z$ 成分の時間平均が0で、$x$ 成分の時間平均が正であることを示しなさい（空気の中では $bold(H) = bold(B) \/ mu_0$）。],
    [(3)　$n_1 = 1.50$、$theta_1 = 60 degree$、真空の中の波長 $600$~nm のとき、しみこむ深さ $1 \/ kappa$ を求めなさい。],
  )
]

#deepdive[
  ブルースター角で反射が消える理由は、物質の中で振動する電子が、振動の向きには電磁波を出さないことからも説明できます。

  p 偏光の屈折波では電子が反射の向きにそって振動するので、反射波が生まれません。振動する電荷が出す電磁波の向きは、第28巻第3節「双極子放射の場」で導きます。

  また、すき間をエバネッセント波が通りぬける現象は、量子力学で粒子が壁を通りぬける現象と同じ形の式で書け、第39巻第2節「トンネル効果」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ブルースター角 $tan theta_"B" = n_2 \/ n_1$ を導き、反射光が s 偏光だけになると説明できる], [ステップ1・2、定義、式を読む、#study-ref("read-7")[解説例「水面の反射と偏光サングラス」]、確認問題3.1]),
  ([臨界角をこえると全反射が起こり、反射率が1になることを示せる], [ステップ3・5、#study-ref("read-8")[解説例「プリズムと光ファイバー」]、確認問題3.1〜3.3]),
  ([エバネッセント波の形を求め、しみこむ深さを見積もれる], [ステップ4、図3.1、定義、よくある誤解、手が止まりやすいところ、確認問題3.3]),
)

#nextsec([第4節　光の干渉])[
  ここまでは、1つの境目での反射と屈折を見てきました。薄い膜のように境目が2つあると、2つの面で反射した光が重なり、強め合ったり弱め合ったりします。次の節では、光の干渉を調べます。
]
]
