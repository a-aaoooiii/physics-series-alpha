#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：ヤングの実験（縮尺は正しくない）。光（赤）が1つのスリット S0 を通り、そこから広がる波（青の円弧）が
// 2つのスリット S1・S2（間隔 d）に届く。S1・S2 から点 P への道（橙）。右は、スクリーンの上の強さ（cos² の縞）。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 0
  let x1 = 1.3
  let x2 = 5.6
  let H = 1.6
  let dd = 0.5
  let yP = 1.15
  let wl(body, col) = box(fill: white, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  let wall = (paint: c.ink, thickness: 2pt)
  for yy in (-0.55, 0, 0.55) { arr((-1.25, yy), (-0.3, yy), color: c.red, w: 0.8pt, s: 0.4) }
  line((x0, -H), (x0, -0.07), stroke: wall)
  line((x0, 0.07), (x0, H), stroke: wall)
  line((x1, -H), (x1, -dd - 0.07), stroke: wall)
  line((x1, -dd + 0.07), (x1, dd - 0.07), stroke: wall)
  line((x1, dd + 0.07), (x1, H), stroke: wall)
  line((x2, -H), (x2, H), stroke: (paint: c.sub, thickness: 1.2pt))
  for rr in (0.42, 0.84) {
    arc((x0, 0), start: -48deg, stop: 48deg, radius: rr, anchor: "origin", stroke: (paint: c.blue, thickness: 0.5pt))
  }
  line((x1, dd), (x2, yP), stroke: (paint: c.orange, thickness: 0.8pt))
  line((x1, -dd), (x2, yP), stroke: (paint: c.orange, thickness: 0.8pt))
  line((x1, 0), (x2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((x1, 0), (x2, yP), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let th = calc.atan(yP / (x2 - x1))
  arc((x1, 0), start: 0deg, stop: th, radius: 1.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((x1 + 1.22, 0.16), lab(size: 8pt)[$theta$])
  // スクリーンの上の強さ
  let fr = 0.55
  curve(yy => (x2 + 0.06 + 0.55 * calc.pow(calc.cos(calc.pi * yy / fr), 2), yy), -H, H, n: 220, stroke: (paint: c.blue, thickness: 0.9pt))
  // 文字
  content((x0 - 0.12, 0.12), anchor: "south-east", lab(size: 8pt)[$upright(S)_0$])
  content((x1 - 0.12, dd + 0.12), anchor: "south-east", lab(size: 8pt)[$upright(S)_1$])
  content((x1 - 0.12, -dd - 0.12), anchor: "north-east", lab(size: 8pt)[$upright(S)_2$])
  circle((x2, yP), radius: 0.05, fill: c.orange, stroke: none)
  content((x2 - 0.1, yP + 0.08), anchor: "south-east", wl([P], c.orange))
  line((x1 + 0.3, -dd), (x1 + 0.3, dd), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((x1 + 0.16, 0.29), lab(size: 8pt)[$d$])
  line((x1, -H - 0.25), (x2, -H - 0.25), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content(((x1 + x2) / 2, -H - 0.3), anchor: "north", lab(size: 8pt)[$L$])
  line((x2 - 0.25, 0), (x2 - 0.25, yP), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((x2 - 0.32, 0.45), anchor: "east", wl([$y$], c.ink))
  content((x2 + 0.35, H + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[強さ])
})

// 図4.2：薄い膜での2つの反射（見やすいように斜めに描いた）。上から空気（n0）、膜（屈折率 n、厚さ d）、ガラス（ns）。
// 光1 は膜の上の面で、光2 は下の面で反射し、平行に出ていく。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.2
  let d = 1.1
  let hA = 1.3
  let a = 24deg
  let n = 1.45
  let b = calc.asin(calc.sin(a) / n)
  rect((0, -d), (W, 0), fill: c.blue-l, stroke: none)
  rect((0, -d - 0.7), (W, -d), fill: c.gray-l, stroke: none)
  line((0, 0), (W, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, -d), (W, -d), stroke: (paint: c.ink, thickness: 0.8pt))
  let xA = 0.9
  let P1 = (xA + hA * calc.tan(a), 0)
  let P2 = (P1.at(0) + d * calc.tan(b), -d)
  let P3 = (P2.at(0) + d * calc.tan(b), 0)
  let rs = (paint: c.red, thickness: 1.0pt)
  arr((xA, hA), ((xA + P1.at(0)) / 2, hA / 2), color: c.red, w: 1.0pt, s: 0.45)
  line(((xA + P1.at(0)) / 2, hA / 2), P1, stroke: rs)
  arr(P1, (P1.at(0) + hA * calc.tan(a), hA), color: c.red, w: 1.0pt, s: 0.45)
  line(P1, P2, stroke: rs)
  line(P2, P3, stroke: rs)
  arr(P3, (P3.at(0) + hA * calc.tan(a), hA), color: c.red, w: 1.0pt, s: 0.45)
  content((P1.at(0) + hA * calc.tan(a) + 0.02, hA + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[1])
  content((P3.at(0) + hA * calc.tan(a) + 0.02, hA + 0.04), anchor: "south", lab(size: 8pt, fill: c.red)[2])
  content((xA - 0.05, hA), anchor: "east", lab(size: 8pt, fill: c.red)[入射])
  line((W - 0.35, 0), (W - 0.35, -d), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((W - 0.43, -d / 2), anchor: "east", lab(size: 8pt)[$d$])
  content((W - 0.05, 0.08), anchor: "south-east", lab(size: 8pt)[空気（$n_0$）])
  content((3.4, -d / 2), lab(size: 8pt)[膜（屈折率 $n$）])
  content((3.4, -d - 0.35), lab(size: 8pt)[ガラス（$n_"s"$）])
})

#opener(no: 4, title: [光の干渉], subtitle: [1つの光を2つに分けて重ねると、明暗の縞が現れる])

#goals(time: [80〜100分],
  [同じ向きに偏光した2つの光を重ねた強度 $I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$ を導き、#strong[光の干渉]が見えるための条件（1つの光源から分けた光で、道のりの差が波の列の長さより短いこと）を説明できる],
  [2つのスリットによる干渉の縞の間隔 $lambda L \/ d$ を求め、光の波長を測る方法を説明できる],
  [反射で電場の向きが逆になるかどうか（第2節）に注意して、#strong[薄膜干渉]の強め合う条件と弱め合う条件を求め、反射防止膜の厚さを計算できる],
)

#prereq[第2節（垂直に当たる光の反射）、第11巻第11節（干渉）、第23巻第3・4節（偏光、強度）、第10巻第10節（続く時間と振動数の広がり）、第3巻第10節（複素表示の時間平均）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

しゃぼん玉や、水たまりに浮いた油の膜は、虹のような色に輝きます。カメラのレンズをのぞきこむと、表面がうっすら紫や緑に色づいて見えます。

どちらも、2つの面で反射した光が重なり、色によって強め合ったり弱め合ったりする、光の干渉です。

第11巻第11節では、2つの波源からの波が重なって、強め合う場所と弱め合う場所が並ぶことを見ました。

ところが、2つの電球の光を重ねても、縞は見えません。この節では、光の干渉が見える条件を調べ、2つのスリットと薄い膜による干渉を計算します。

#recall(src: [第2節、第11巻第11節、第23巻第3・4節、第10巻第10節、第3巻第10節])[
  - 干渉（第11巻第11節）：同じ角振動数の2つの波が重なると、位相の差に応じて強め合う場所と弱め合う場所が並びます。2つの波源から点までの道のりの差が $m lambda$（$m$ は整数）なら強め合い、$(m + 1 \/ 2) lambda$ なら弱め合います。遠くでは、間隔 $d$ の2つの波源について、強め合う向きは $d sin theta = m lambda$ です。角振動数が違う2つの波の干渉の項は、平均すると消えます。
  - 強度（第23巻第4節）：真空の中の光の強度は $I = c epsilon_0 chevron.l abs(bold(E))^2 chevron.r$ で、電場の複素振幅 $tilde(bold(E))$ を使うと $I = c epsilon_0 abs(tilde(bold(E)))^2 \/ 2$ です。
  - 複素表示の時間平均（第3巻第10節）：$x = op("Re")[A ee^(-ii omega t)]$、$y = op("Re")[B ee^(-ii omega t)]$ なら $chevron.l x y chevron.r = (1 \/ 2) op("Re")[A overline(B)]$ です。
  - 続く時間と振動数の広がり（第10巻第10節）：時間 $T$ だけ続く振動は、振動数に $1 \/ T$ くらいの広がりをもちます。2つをかけた値は、1と同じくらいの大きさです。
  - 垂直に当たる光の反射（第2節）：屈折率 $n_1$ の物質から $n_2$ の物質に当たる光の、電場の反射の振幅の比は $(n_1 - n_2) \/ (n_1 + n_2)$ です。
]

#part[光を重ねる]

#step(1, [2つの光の強度])[
  同じ角振動数 $omega$ の2つの光が、真空中でほぼ同じ向きに進み、ある点で重なるとします。その点での電場の複素振幅を $tilde(bold(E))_1$、$tilde(bold(E))_2$ とすると、重ねた電場の複素振幅は $tilde(bold(E))_1 + tilde(bold(E))_2$ で、強度は
  $ I = (c epsilon_0) / 2 (tilde(bold(E))_1 + tilde(bold(E))_2) dot overline((tilde(bold(E))_1 + tilde(bold(E))_2)) = I_1 + I_2 + c epsilon_0 op("Re")[tilde(bold(E))_1 dot overline(tilde(bold(E))_2)] $
  です（$I_1 = c epsilon_0 abs(tilde(bold(E))_1)^2 \/ 2$、$I_2$ も同じ）。2つの光が、同じ向き $bold(e)$ の直線偏光で
  $ tilde(bold(E))_1 = a_1 ee^(ii phi_1) bold(e), quad tilde(bold(E))_2 = a_2 ee^(ii phi_2) bold(e) quad (a_1, a_2 > 0) $
  なら、$op("Re")[tilde(bold(E))_1 dot overline(tilde(bold(E))_2)] = a_1 a_2 cos(phi_1 - phi_2)$ です。$c epsilon_0 a_1 a_2 = 2 sqrt(I_1 I_2)$ なので
  $ I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi, quad Delta phi = phi_1 - phi_2 $
  です。偏光の向きが互いに垂直なら、$tilde(bold(E))_1 dot overline(tilde(bold(E))_2) = 0$ で、強度はいつも $I_1 + I_2$ です。
]

#definition(title: [定義　光の干渉])[
  同じ角振動数の2つの光を重ねた強度が、2つの強度の和 $I_1 + I_2$ からずれ、位相の差 $Delta phi$ によって
  $ I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi $
  と変わることを、#strong[光の干渉]（interference of light）と呼びます（同じ向きの直線偏光のとき）。
]

#readeq[
  - #strong[意味]：$Delta phi = 2 pi m$（$m$ は整数）で最も明るく $(sqrt(I_1) + sqrt(I_2))^2$、$Delta phi = (2 m + 1) pi$ で最も暗く $(sqrt(I_1) - sqrt(I_2))^2$ になります。
  - #strong[符号]：$cos Delta phi > 0$ の場所では強め合い、$cos Delta phi < 0$ の場所では弱め合います。
  - #strong[単位]：どの項も強度で、W/m² です。
  - #strong[確かめ]：$I_1 = I_2 = I_0$ なら、$1 + cos Delta phi = 2 cos^2 (Delta phi \/ 2)$ から $I = 4 I_0 cos^2 (Delta phi \/ 2)$ で、第11巻第11節の形に戻ります。$cos Delta phi$ の平均は0なので、明るい場所と暗い場所をならすと $I_1 + I_2$ です。干渉は、エネルギーを場所ごとに分けなおすだけで、ふやしも減らしもしません。
]

#step(2, [光の波の列])[
  ふつうの光源（電球や太陽）では、たくさんの原子が、ばらばらの時刻に光を出します。ある点の電場は、位相がほぼそろった振動が短い時間 $tau$ だけ続き、次は別の位相になる、ということをくり返します。

  光の振動数の広がりを $Delta f$ とすると、第10巻第10節から、$tau$ は $1 \/ Delta f$ くらいです。位相がそろって続く部分の長さ
  $ ell approx c tau approx c / (Delta f) $
  を、#strong[光の波の列の長さ]（coherence length）と呼びます。可干渉距離やコヒーレンス長と呼ぶ本もあります。

  2つの電球の光を重ねると、$Delta phi$ は時間 $tau$ ごとにでたらめに変わります。目や測定器は、$tau$ よりずっと長い時間の平均を見るので、$cos Delta phi$ の平均は0で、強度は $I_1 + I_2$ です。

  干渉を見るには、1つの光源の光を2つに分けて、ふたたび重ねます。2つの光の位相は同じように変わるので、$Delta phi$ は、通った道のりの差だけで決まります。

  ただし、道のりの差が $ell$ より長いと、別の波の列どうしが重なってしまうので、干渉は見えなくなります。

  白い光（波長 400〜700 nm）では $Delta f approx 3 times 10^14$~Hz なので、$ell approx 1$~μm しかありません。振動数の広がりを 1 MHz まで小さくしたレーザーでは、$ell approx 300$~m です。
]

#stuck[
  #qa(
    [1つの光を2つに分けても、それぞれの位相がでたらめに変わるのは同じです。なぜ干渉が見えるのですか。],
    [でたらめに変わっても、2つの光は同じ源から来たので、同じ変わり方をします。2つの道のりの差が $ell$ より短ければ、重なる点では、光源を出た時刻の差が短く、2つの光はほぼ同じ波の列に属します。そのため、位相の差 $Delta phi$ は時間とともに変わらず、道のりの差だけで決まります。],
  )
]

#block(breakable:false)[
#step(3, [2つのスリット])[
  1つの細いスリット $upright(S)_0$ を通った光を、間隔 $d$ の2つの細いスリット $upright(S)_1$、$upright(S)_2$ に当てます（図4.1）。

  2つのすき間から等距離にある $upright(S)_0$ から広がる波は、$upright(S)_1$ と $upright(S)_2$ に同じ位相で届くので、2つのスリットは、同じ位相で振動する2つの波源になります。

  距離 $L$ 離れたスクリーンの点 P が、2つのスリットの中点から見て角 $theta$ の向きにあるとき、$L$ が $d$ よりずっと大きければ、道のりの差は $d sin theta$ です（第11巻第11節）。明るい縞は
  $ d sin theta = m lambda quad (m = 0, plus.minus 1, plus.minus 2, dots) $
  の向きに並びます。スクリーンの中心からの距離 $y = L tan theta$ は、角が小さいとき $L theta approx L sin theta$ なので、明るい縞の間隔は
  $ Delta y = (lambda L) / d $
  です。
]
]

  #zu("4.1", fig41, [ヤングの実験の模式図です。$upright(S)_0$ から出た光が、間隔 $d$ の2つのスリットに同じ位相で届きます。右の青い線は距離 $L$ のスクリーン上の強度です。明るい縞の間隔は $lambda L \/ d$ です。])

#example("read-9",split:false,title: [レーザー光の縞])[
  波長 $633$~nm のレーザー光を、間隔 $d = 0.25$~mm の2つのスリットに当てて、$L = 2.0$~m 離れたスクリーンに映します。縞の間隔は
  $ Delta y = (633 times 10^(-9) times 2.0) / (0.25 times 10^(-3)) approx 5.1 times 10^(-3) "m" $
  で、約 $5$~mm です。目に見えないほど短い光の波長が、mm の縞の間隔として測れます。19世紀のはじめにヤングが行ったこの種の実験は、光が波であることの強い証拠になりました。
]

#part[薄い膜での干渉]

#step(4, [反射で電場の向きが逆になるかどうか])[
  第2節から、垂直に当たる光の電場の反射の振幅の比は $(n_1 - n_2) \/ (n_1 + n_2)$ です。屈折率の大きい物質ではね返るとき（$n_2 > n_1$）は負で、電場の向きが逆になります。

  これは、位相が $pi$ ずれることと同じです。屈折率の小さい物質ではね返るとき（$n_2 < n_1$）は正で、位相はずれません。角が小さい斜めの光でも、同じです。
]

#block(breakable:false)[
#step(5, [膜の上の面と下の面での反射])[
  厚さ $d$、屈折率 $n$ の薄い膜があり、上は屈折率 $n_0$ の物質、下は屈折率 $n_"s"$ の物質です（図4.2）。

  光がほぼ垂直に当たると、膜の上の面で反射した光1 と、膜に入って下の面で反射し、戻ってきた光2 が重なります。

  光2 は、膜の中を往復の $2 d$ だけ余分に進みます。膜の中の波長は $lambda_0 \/ n$（$lambda_0$ は真空の中の波長）なので、余分に進む位相は
  $ 2 pi (2 d) / (lambda_0 \/ n) = 2 pi (2 n d) / lambda_0 $
  です。これに、2つの反射の位相のずれ（ステップ4）の差を加えたものが、光1 と光2 の位相の差 $Delta phi$ です。

  ここでは両面とも反射の振幅の比の絶対値が小さいとします。膜の中でさらに往復する光は、反射するたびに弱くなるので省きます。

  空気の中のしゃぼん膜（$n_0 = n_"s" = 1$）では、上の面の反射は向きが逆になり、下の面（膜から空気へ）の反射は逆になりません。

  そのため $Delta phi = 2 pi (2 n d) \/ lambda_0 - pi$ で
  $ 2 n d = (m + 1 / 2) lambda_0 quad "（強め合う）", quad 2 n d = m lambda_0 quad "（弱め合う）" $
  です（$m$ は 0 以上の整数）。白い光を当てると、膜の厚さに応じて強め合う色が違うので、色がついて見えます。
]
]

#zu("4.2", fig42, [光1は膜の上の面で、光2は下の面で反射し、同じ向きに出て重なります。2つの道筋を区別できるように、斜めに描いています。])

#definition(title: [定義　薄膜干渉])[
  厚さ $d$、屈折率 $n$ の薄い膜の、上の面と下の面で反射した光が重なり、強め合ったり弱め合ったりすることを、#strong[薄膜干渉]（thin-film interference）と呼びます。

  光がほぼ垂直に当たるとき、2つの光の位相の差は、往復の道のりによる
  $ 2 pi (2 n d) / lambda_0 $
  に、2つの反射の位相のずれの差（0 か $pi$）を加えたものです。
]

#example("read-10",split:false,title: [レンズの反射防止膜])[
  ガラス（$n_"s" = 1.52$）のレンズの表面に、屈折率 $n = 1.38$ のフッ化マグネシウムの薄い膜をつけます。空気から膜へ、膜からガラスへと、どちらの反射でも屈折率が大きくなるので、2つの反射はどちらも電場の向きが逆になり、ずれの差は0です。

  弱め合うのは $2 n d = lambda_0 \/ 2$ のときで、目に感じやすい $lambda_0 = 550$~nm の光に合わせると、いちばん薄い膜は
  $ d = lambda_0 / (4 n) = 550 / (4 times 1.38) approx 100 "nm" $
  です。反射の振幅の比は、上の面と下の面で
  $ (1 - 1.38) / 2.38 approx -0.1597, quad (1.38 - 1.52) / 2.90 approx -0.0483 $
  です。光2 は、往復で位相が $pi$ ずれて戻るので、膜の出入りでかかる2つの透過の振幅の比の積をほぼ1とすると、合成した振幅の比は
  $ -0.1597 - (-0.0483) approx -0.111 $
  で、反射率は $0.111^2 approx 0.012$ です。膜がないときの反射率は約 0.043（第2節の式で $n_2 = 1.52$ とした値）なので、その3分の1以下になります。

  550 nm から離れた赤や青の光は少し反射するので、レンズの表面は紫がかって見えます。
]

#misread[
  「反射防止膜で反射光が打ち消されると、そのぶんの光のエネルギーは消えてしまう」は誤りです。境目でのエネルギーの分かれ方は $R + T = 1$ で、反射が減ったぶん、通りぬける光がふえます。

  干渉は、光のエネルギーを、反射と透過のあいだや、明るい場所と暗い場所のあいだで分けなおすだけです。
]

#stuck[
  #qa(
    [ステップ5で、膜の中の道のりの差 $2 d$ に、屈折率 $n$ をかけるのはなぜですか。],
    [膜の中では、光の波長が $lambda_0 \/ n$ に縮みます。同じ $2 d$ を進んでも、膜の中では真空の中より $n$ 倍多くの波が入るので、位相も $n$ 倍進みます。$2 n d$ は「真空の中なら、同じ位相だけ進むのに必要な長さ」で、これを真空の中の波長 $lambda_0$ と比べれば、位相の差がわかります。],
  )
]

#summary[1つの光を分けて重ねると、強度は $I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$ になります。\ 薄い膜では、往復の $2 n d$ と反射での向きの反転で、強め合う波長が決まります。]

#exercise("E4-0", [暗い縞に残る光],kind:[例題])[
真空で波長540~nmの光を2つに分け、同じ向きの直線偏光のまま、ほぼ平行に重ねます。観測点で片方ずつ測った強度は9.0~W/m²と4.0~W/m²です。

初めは同位相です。一方の道のりを少しずつ延ばすと、何nm延ばしたときに初めて最も暗くなりますか。

そのときの強度も求めてください。振幅は変わらず、位相の差は道のりの差だけで決まります。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  屈折率1の空気中で、中心間隔0.20~mmの細いスリット2本に単色の平面波を垂直に当て、$1.50$~m 離れたスクリーンに縞を映すと、明るい縞の間隔は $4.5$~mm でした。正面付近の縞を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　光の波長を求めなさい。],
    [(2)　スリットからスクリーンまでを、すべて水（$n = 1.33$）で満たすと、縞の間隔はいくらになりますか。],
  )
]

#exercise("s4.2", [4.2])[
  空気の中に、屈折率 1.33、厚さ $500$~nm のしゃぼん膜があり、白い光がほぼ垂直に当たっています。空気の屈折率と各物質の比透磁率は1です。白い光の波の列の長さは約1~μmとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　反射光で強め合う、目に見える光（400〜700 nm）の波長を求めなさい。弱め合う波長も求めなさい。],
    [(2)　膜がこわれる直前には、膜はとても薄くなり（厚さが波長よりずっと小さい）、反射光で見ると黒く見えます。その理由を説明しなさい。],
    [(3)　膜が厚くなり、厚さが $5$~μm ほどになると、反射光に色がつかず、白っぽく見えます。その理由を、光の波の列の長さを使って説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  半径 $R$ の球面をもつ平凸レンズを、球面を下にして平らなガラス板に接するように置き、真上から真空波長 $lambda$ の光を当てて、反射光を見ます。レンズとガラス板のあいだには、空気の薄いすき間があります。空気の屈折率は1、両方のガラスの屈折率は1.52、比透磁率はすべて1です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　接点から距離 $r$（$r$ は $R$ よりずっと小さい）のところの、すき間の厚さ $d$ が、ほぼ $r^2 \/ (2 R)$ であることを示しなさい。],
    [(2)　暗い輪の半径が $r_m = sqrt(m lambda R)$（$m = 0, 1, 2, dots$）であることを示しなさい。中心は明るいですか、暗いですか。],
    [(3)　$R = 1.0$~m、$lambda = 589$~nm のとき、$m = 1$ と $m = 10$ の暗い輪の半径を求めなさい。],
    [(4)　このレンズ（屈折率 1.52）の平らな面に、屈折率 1.38 の膜をつけて、波長 589 nm の光の反射を弱めます。いちばん薄い膜の厚さを求めなさい。],
  )
]

#deepdive[
  光を2つの腕に分けて、鏡で戻して重ねる装置（マイケルソン干渉計）では、腕の長さのわずかな違いを、光の波長の何分の1という精度で読みとれます。

  長さ 4 km の腕をもつこの装置で、2015年に重力波を初めて直接とらえました。そのしくみは、第49巻第7節「重力波の放射と検出」で扱います。

  また、電子を1個ずつ2つのスリットに通しても、干渉の縞が現れます。その意味は、第38巻第2節「確率解釈」で考えます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2つの光を重ねた強度の式を導き、光の干渉が見える条件を説明できる], [ステップ1・2、定義、式を読む、手が止まりやすいところ（1つ目）、よくある誤解、確認問題4.2]),
  ([2つのスリットによる縞の間隔 $lambda L \/ d$ を求め、波長を測れる], [ステップ3、図4.1、#study-ref("read-9")[解説例「レーザー光の縞」]、確認問題4.1]),
  ([反射での向きの反転に注意して、薄膜干渉の条件を求め、反射防止膜の厚さを計算できる], [ステップ4・5、図4.2、定義、#study-ref("read-10")[解説例「レンズの反射防止膜」]、手が止まりやすいところ（2つ目）、確認問題4.2・4.3]),
)

#nextsec([第5節　回折])[
  2つのスリットでは、2つの点から出る波を重ねました。すき間に幅があると、すき間のどの点からも波が出て、それらがすべて重なります。

  次の節では、すき間を通った光の広がり（回折）を、フーリエ変換で計算します。
]
]
