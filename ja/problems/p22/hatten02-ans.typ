#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 上側を求めるときの置きかえ、右 下側を求めるときの置きかえ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.1
  let hh = 1.0
  let ax(ox) = {
    line((ox - w, 0), (ox + w, 0), stroke: (paint: c.ink, thickness: 0.9pt))
    content((ox + w + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z = 0$])
  }
  let pt(p, col, dashed) = circle(p, radius: 0.09, fill: if dashed { white } else { col }, stroke: (paint: col, thickness: 1pt))
  // 左
  rect((-w, 0), (w, 1.75), fill: c.blue.lighten(88%), stroke: none)
  rect((-w, -1.75), (w, 0), fill: c.gray-l, stroke: none)
  ax(0)
  line((0, 0), (0, hh), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (0, -hh), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  pt((0, hh), c.red, false)
  pt((0, -hh), c.red, true)
  content((0.16, hh), anchor: "west", lab(size: 8.5pt, fill: c.red)[$q$])
  content((0.16, -hh), anchor: "west", lab(size: 8.5pt, fill: c.red)[見かけの $q'$])
  content((-0.1, 0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  content((-0.1, -0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  content((-w + 0.1, 1.5), anchor: "west", lab(size: 8pt, fill: c.blue)[求めるところ（$epsilon_1$）])
  content((-w + 0.1, -1.5), anchor: "west", lab(size: 8pt, fill: c.sub)[ここも $epsilon_1$ とみなす])
  // 右
  let ox = 6.1
  rect((ox - w, 0), (ox + w, 1.75), fill: c.gray-l, stroke: none)
  rect((ox - w, -1.75), (ox + w, 0), fill: c.green.lighten(85%), stroke: none)
  ax(ox)
  line((ox, 0), (ox, hh), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  pt((ox, hh), c.red, true)
  content((ox + 0.16, hh), anchor: "west", lab(size: 8.5pt, fill: c.red)[見かけの $q''$])
  content((ox - 0.1, 0.5), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  content((ox - w + 0.1, 1.5), anchor: "west", lab(size: 8pt, fill: c.sub)[ここも $epsilon_2$ とみなす])
  content((ox - w + 0.1, -1.5), anchor: "west", lab(size: 8pt, fill: c.green)[求めるところ（$epsilon_2$）])
})

// 図2：水面に現れる分極電荷。左 水の中の陽イオン（水面に正）、右 空気の中の陽イオン（水面に負）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.1
  let mark(ox, s) = {
    // 分極電荷の濃さは h/(s²+h²)^(3/2) に比例。中央ほど密に並べる
    for x in (-1.45, -0.85, -0.42, 0, 0.42, 0.85, 1.45) {
      let col = if s > 0 { c.red } else { c.blue }
      content((ox + x, if s > 0 { -0.14 } else { -0.14 }), anchor: "center", text(size: 9pt, weight: "bold", fill: col, if s > 0 [$+$] else [$-$]))
    }
  }
  let base(ox) = {
    rect((ox - w, -1.45), (ox + w, 0), fill: c.blue.lighten(85%), stroke: none)
    line((ox - w, 0), (ox + w, 0), stroke: (paint: c.blue, thickness: 0.9pt))
    content((ox - w + 0.1, -1.25), anchor: "west", lab(size: 8pt, fill: c.blue)[水])
    content((ox - w + 0.1, 0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[空気])
  }
  let ion(p) = {
    circle(p, radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 1pt))
    content(p, anchor: "center", text(size: 8pt, fill: c.red)[$+$])
  }
  base(0)
  mark(0, 1)
  ion((0, -0.78))
  arr((0, -0.94), (0, -1.38), color: c.orange, w: 1.3pt, s: 0.45)
  content((0.12, -1.2), anchor: "west", lab(size: 8pt, fill: c.orange)[押しもどす力])
  content((0, 1.25), anchor: "south", lab(size: 8.5pt)[(a) 水の中])
  let ox = 6.1
  base(ox)
  mark(ox, -1)
  ion((ox, 0.78))
  arr((ox, 0.62), (ox, 0.14), color: c.orange, w: 1.3pt, s: 0.45)
  content((ox + 0.12, 0.38), anchor: "west", lab(size: 8pt, fill: c.orange)[引く力])
  content((ox, 1.25), anchor: "south", lab(size: 8.5pt)[(b) 空気の中])
})

#solution([2], level: "hatten", title: [イオンは水面に近づけるか：誘電体の境目と像], aim: [誘電体どうしの境目の場を、領域ごとの像と境界条件で決めること。力の向きを、エネルギーと分極電荷の2通りで読むこと。], fuda: "22-2, 22-4, 22-5, 18-5", back: [第4節の境界条件（電場）と解の一意性の示し方、第5節の自由な電荷を運ぶ仕事、第2節の分極電荷、第18巻第5節の鏡像法])[
  #plan[
    与えられた形が、上側と下側の方程式をどちらも満たすことを先に確かめます。残るのは、境目の2つの条件です。$q$、$q'$、$q''$ は、境目の上のどの点からも同じ距離だけ離れているので、2つの条件は $q'$ と $q''$ の連立1次方程式になります。

    (2) で $q$ を増やす仕事のうち、境目があるために加わるのは、$q'$ のポテンシャルに逆らう分です。力は、そのエネルギーを $h$ で微分して求めます。

    (3) では、イオンのいる側を「上側（$epsilon_1$）」と読みかえます。
  ]
  #solve[
    #strong[(1)]　$z$ 軸からの距離を $s = sqrt(x^2 + y^2)$ とします。与えられた形（図1）を式で書くと、上側（$z > 0$）のポテンシャル $phi_1$ と、下側（$z < 0$）のポテンシャル $phi_2$ は、次のようになります。
    $ phi_1 = 1 / (4 pi epsilon_1) (q / sqrt(s^2 + (z - h)^2) + q' / sqrt(s^2 + (z + h)^2)), quad phi_2 = 1 / (4 pi epsilon_2) q'' / sqrt(s^2 + (z - h)^2) $

    #zu([1], fig1, [左：上側を求めるときの置きかえ。$q'$ は、求めるところの外（下側）にある。右：下側を求めるときの置きかえ。$q''$ も、求めるところの外（上側）にある。])

    #strong[方程式]　上側にある自由な電荷は、点 $(0, 0, h)$ の $q$ だけです。$phi_1$ の第1項は、誘電率 $epsilon_1$ の中の点電荷 $q$ のポテンシャルです。第2項は、上側に源がないので、ラプラス方程式を満たします。下側には自由な電荷がなく、$phi_2$ の源も下側にはないので、$phi_2$ はラプラス方程式を満たします。どちらも、無限遠で0になります。

    #strong[境目の条件]　$z = 0$ では、3つの平方根がすべて $sqrt(s^2 + h^2)$ になります。電場の接線成分がつながる条件は、ポテンシャルがつながること（$phi_1 = phi_2$）と同じです。
    $ (q + q') / epsilon_1 = q'' / epsilon_2 $
    境目に自由な電荷がないので、$bold(D)$ の法線成分、つまり $-epsilon partial phi \/ partial z$ もつながります。$z$ で微分すると
    $ - partial / (partial z) 1 / sqrt(s^2 + (z minus.plus h)^2) = (z minus.plus h) / (s^2 + (z minus.plus h)^2)^(3 \/ 2) $
    で、$z = 0$ では $minus.plus h \/ (s^2 + h^2)^(3 \/ 2)$ です。これを使うと、条件は
    $ (-q h + q' h) / (4 pi (s^2 + h^2)^(3 \/ 2)) = (-q'' h) / (4 pi (s^2 + h^2)^(3 \/ 2)), quad "つまり" quad q - q' = q'' $
    です。どちらの条件からも $s$ が消えました。だから、$q'$ と $q''$ をうまく選べば、境目のすべての点で、条件が同時に満たされます。

    #strong[連立を解く]　2つめの式の $q''$ を1つめに入れ、両辺に $epsilon_1 epsilon_2$ をかけます。
    $ epsilon_2 (q + q') = epsilon_1 (q - q'), quad (epsilon_1 + epsilon_2) q' = (epsilon_1 - epsilon_2) q $
    これを解いて、見かけの電荷が決まります。
    $ q' = (epsilon_1 - epsilon_2) / (epsilon_1 + epsilon_2) q, quad q'' = q - q' = (2 epsilon_2) / (epsilon_1 + epsilon_2) q $

    #strong[ほかに解はないこと]　条件を満たす解が2つあったとし、差を $u$ とします。$u$ は、上側でも下側でもラプラス方程式を満たし、境目で $u$ も $epsilon partial u \/ partial z$ もつながり、無限遠で0です。$nabla^2 u = 0$ なので、公式 $op("div")(u nabla u) = |nabla u|^2 + u nabla^2 u$ の右辺は $|nabla u|^2$ だけになります。これを $epsilon_1$ 倍して上側で、$epsilon_2$ 倍して下側で積分し、足し合わせます。

    ガウスの定理で左辺は面の積分になります。境目の上の2つの項は、$u epsilon partial u \/ partial z$ が等しく、外向きの法線が逆なので、打ち消し合います。遠くの半径 $R$ の球面の上では、$u$ は $1 \/ R$、$nabla u$ は $1 \/ R^2$ 程度なので、面積 $R^2$ をかけても0に近づきます。残るのは
    $ epsilon_1 integral_(z > 0) |nabla u|^2 dif V + epsilon_2 integral_(z < 0) |nabla u|^2 dif V = 0 $
    です。どちらの積分も負にならないので $nabla u = bold(0)$ で、無限遠で0なので $u = 0$ です。見つけた形が、ただ1つの答えです。

    #kotae[境目の2つの条件 $(q + q') \/ epsilon_1 = q'' \/ epsilon_2$、$q - q' = q''$ が、$s$ によらず満たせる。\ $q' = (epsilon_1 - epsilon_2) q \/ (epsilon_1 + epsilon_2)$、$q'' = 2 epsilon_2 q \/ (epsilon_1 + epsilon_2)$。]

    #strong[(2)]　点 $(0, 0, h)$ の電荷が、途中の値 $lambda q$（$lambda$ は0から1まで増える数）のとき、(1) の式は $q$ を $lambda q$ にかえたものなので、像も $lambda q'$ です。この点のポテンシャルのうち、電荷自身がつくる分は、境目がないときと同じです。境目があるために加わるのは、距離 $2 h$ だけ離れた像 $lambda q'$ のポテンシャル $lambda q' \/ (4 pi epsilon_1 (2 h))$ です。

    自由な電荷を $q dif lambda$ だけ増やす仕事は、その場所のポテンシャルに $q dif lambda$ をかけたものです。境目がないときとの差だけを、$lambda = 0$ から1まで足すと
    $ U(h) = integral_0^1 lambda q' / (4 pi epsilon_1 (2 h)) q dif lambda = 1 / 2 dot (q q') / (8 pi epsilon_1 h) = (q q') / (16 pi epsilon_1 h) = q^2 / (16 pi epsilon_1 h) dot (epsilon_1 - epsilon_2) / (epsilon_1 + epsilon_2) $
    です。係数の $1 \/ 2$ は、像が、はじめから $q'$ なのではなく、$q$ といっしょに増えていくことから出ます。電荷自身の分は $h$ によらないので、力には関係しません。

    自由な電荷を一定にして $h$ を変えるので、力の $z$ 成分は $-upright(d) U \/ upright(d) h$ です。
    $ F_z = - (dif U) / (dif h) = (q q') / (16 pi epsilon_1 h^2) = (q q') / (4 pi epsilon_1 (2 h)^2) $
    $F_z > 0$ なら、境目から押しもどされます。$q q' = q^2 (epsilon_1 - epsilon_2) \/ (epsilon_1 + epsilon_2)$ なので、向きは誘電率の大小だけで決まり、$q$ の符号にはよりません。電荷のいる側の誘電率が大きければ（$epsilon_1 > epsilon_2$）押しもどされ、小さければ（$epsilon_1 < epsilon_2$）境目に引かれます。どちらでも、誘電率の大きいほうへ力がはたらきます。

    $epsilon_2 -> infinity$ とすると、$q' -> -q$ なので
    $ F_z -> - q^2 / (4 pi epsilon_1 (2 h)^2) $
    です。また、下側では $phi_2 = q'' \/ (4 pi epsilon_2 sqrt(s^2 + (z - h)^2))$ で、$q'' -> 2 q$ なので、$phi_2 -> 0$ です。下側が接地した導体で、その平面の前に $q$ があるときの、像 $-q$ から受ける引力と同じです（上側が真空なら $epsilon_1 = epsilon_0$）。

    #kotae[$U(h) = q q' \/ (16 pi epsilon_1 h) = (q^2 \/ (16 pi epsilon_1 h)) dot (epsilon_1 - epsilon_2) \/ (epsilon_1 + epsilon_2)$。\ 向きは誘電率の大小だけで決まり、誘電率の大きいほうへ力を受ける。$epsilon_2 -> infinity$ で、導体の平面に引かれる力 $q^2 \/ (4 pi epsilon_1 (2 h)^2)$ に戻る。]

    #strong[(3)]　イオンのいる側を、(1)、(2) の「上側」と読みかえます。(a) では $epsilon_1 = 80 epsilon_0$、$epsilon_2 = epsilon_0$ なので
    $ q' = (80 - 1) / (80 + 1) e = 79 / 81 e approx 0.975 e $
    です。$U = q q' \/ (16 pi epsilon_1 h)$ を、$e^2 \/ (4 pi epsilon_0)$ を使って書くと
    $ U = 1 / 80 dot e^2 / (4 pi epsilon_0) dot 79 / 81 dot 1 / (4 h) = 1 / 80 times (1.44 times 0.975) / (4 times 0.30) approx +0.015 "eV" $
    です。(b) では $epsilon_1 = epsilon_0$、$epsilon_2 = 80 epsilon_0$ で、$q' = -(79 \/ 81) e$ です。
    $ U = - e^2 / (4 pi epsilon_0) dot 79 / 81 dot 1 / (4 h) = - (1.44 times 0.975) / (4 times 0.30) approx -1.2 "eV" $
    水の中のイオンは水面から遠ざかる向きの、空気の中のイオンは水面へ近づく向きの力を受けます。イオンは、どちらの側からも水の奥のほうへ向かう力を受けるのです。

    #strong[分極電荷で見る]　水面に自由な電荷はないので、分極電荷の面電荷密度 $sigma_upright(b)$ は、電場の法線成分の跳びの $epsilon_0$ 倍です。(1) の計算で使った $z = 0$ での値から
    $ sigma_upright(b) = epsilon_0 (E_(1 z) - E_(2 z)) = (epsilon_0 h) / (4 pi (s^2 + h^2)^(3 \/ 2)) (q'' / epsilon_2 - (q - q') / epsilon_1) $
    です。$q - q' = q''$ なので、かっこの中は $q'' (epsilon_1 - epsilon_2) \/ (epsilon_1 epsilon_2)$ です。$q'' = 2 epsilon_2 q \/ (epsilon_1 + epsilon_2)$ を入れると、$2 q' \/ epsilon_1$ になります。
    $ sigma_upright(b) = epsilon_0 / epsilon_1 q' h / (2 pi (s^2 + h^2)^(3 \/ 2)) $
    符号は $q'$ と同じです。

    (a) では、水の分子が陽イオンの電場にそって向きをそろえます。電場は陽イオンから外向きなので、分極は水面で水の外を向き、水面に正の分極電荷が現れます。空気の側には、これを打ち消す分極がありません。陽イオンは、同じ符号の電荷に押しもどされます（図2の左）。

    (b) では、陽イオンの電場は水面から水の中へ入ります。分極は水の内側を向くので、水面には負の分極電荷が現れ、陽イオンを引きつけます（図2の右）。陰イオンでは、電場も分極も逆向きになり、水面の分極電荷の符号も逆になります。電荷も分極電荷も符号が変わるので、力の向きは陽イオンと同じです。

    #zu([2], fig2, [水面に現れる分極電荷。(a) 水の中の陽イオンは、水面に同じ符号の分極電荷を生み、押しもどされる。(b) 空気の中の陽イオンは、水面に逆の符号の分極電荷を生み、引きつけられる。])

    0.30 nm は水の分子の大きさくらいなので、水を一様な誘電体とみるこの計算は、粗い見積もりです。

    #kotae[(a) $+0.015$~eV、(b) $-1.2$~eV。\ (a) では水面にイオンと同じ符号の分極電荷が現れて押しもどされ、(b) では逆の符号の分極電荷が現れて引かれる。陰イオンでも、力の向きは同じ。]
  ]
  #verify(
    unit: [$q q' \/ (epsilon_1 h)$ の単位は $"C"^2 \/ ("C"^2 "/(N·m"^2")" times "m") = "N·m" = "J"$ で、エネルギーです。],
    limit: [$epsilon_1 = epsilon_2$（境目がない）とすると、$q' = 0$、$q'' = q$、$U = 0$、$sigma_upright(b) = 0$ で、一様な誘電体の中の点電荷に戻ります。$h -> infinity$ では $U -> 0$ で、遠い境目の影響は消えます。],
    number: [$sigma_upright(b)$ を平面全体で足すと、$integral_0^infinity 2 pi s h dif s \/ (2 pi (s^2 + h^2)^(3 \/ 2)) = 1$ から、合計は $epsilon_0 q' \/ epsilon_1$ です。(a) では $0.975 e \/ 80 approx 0.012 e$ です。この電荷が、像の位置から真空の中のクーロンの法則で $q$ を押すとすると、力は $q (epsilon_0 q' \/ epsilon_1) \/ (4 pi epsilon_0 (2 h)^2)$ で、(2) の $F_z$ と一致します。],
  )
  #pitfall[
    - (1) で、$bold(D)$ ではなく $bold(E)$ の法線成分をつなげる誤り：条件が $(q - q') \/ epsilon_1 = q'' \/ epsilon_2$ になり、もう1つの条件と合わせると $q' = 0$ です。境目があっても上側の場が変わらないことになります。$epsilon_2 -> infinity$ で導体の像 $-q$ に戻らないので、気づけます。
    - (2) で、像のポテンシャルに $q$ をかけただけで、$1 \/ 2$ を忘れる誤り：$U$ が2倍の $q q' \/ (8 pi epsilon_1 h)$ になり、(3) の答えは $+0.029$~eV と $-2.3$~eV になります。$h$ で微分した力が、像から受けるクーロン力の2倍になることで気づけます。
    - (3) の (a) で、イオンのいる水を $epsilon_2$ の側に置いたまま計算する誤り：$epsilon_1 = epsilon_0$ を使うことになり、水の中のイオンの答えが $-1.2$~eV になります。(1) で $q$ がどちら側にあったかを見直すと気づけます。
  ]
  #further[
    $U$ は $q^2$ に比例するので、電気量が $2 e$ のイオンでは4倍です。水の中の 0.30 nm では約 0.059 eV で、室温の分子1個の熱運動のエネルギー（約 0.04 eV）をこえます。塩水の水面のすぐ下でイオンが少なくなることの、いちばん簡単な説明です。
  ]
]
