#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：幅 a のスリットの回折の強さ I/I(0) = (sin β/β)²。横軸は u = a sinθ/λ（= β/π）。
// 0 になるのは u = ±1, ±2, …。2番目の山の高さは 0.047。
#let sincsq(u) = if calc.abs(u) < 1e-6 { 1.0 } else { calc.pow(calc.sin(calc.pi * u) / (calc.pi * u), 2) }
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.8
  let sy = 2.4
  xy-axes(x0: -3.3, x1: 3.3, y0: 0, y1: 1, sx: sx, sy: sy, xt: (-3, -2, -1, 1, 2, 3), yt: (), xl: [$a sin theta \/ lambda$], yl: [$I \/ I(0)$])
  line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.32, sy), anchor: "east", frame: "rect", fill: white, stroke: none, padding: 0.02, lab(size: 8pt, fill: c.sub)[$1$])
  fplot(sincsq, -3.3, 3.3, sx: sx, sy: sy, n: 300, stroke: (paint: c.blue, thickness: 1.0pt))
  content((1.43 * sx + 0.05, 0.047 * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[0.047])
})

// 図5.2：幅 a、間隔 d = 3a の2つのスリットの強さ。青が強さ (sin β/β)² cos²(πd sinθ/λ)、灰の破線が1つのスリットの形（包む線）。
// 横軸は u = a sinθ/λ。d sinθ = 3λ（u = 1）の明るい線は、包む線の0と重なって欠ける。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 2.4
  xy-axes(x0: -2.2, x1: 2.2, y0: 0, y1: 1, sx: sx, sy: sy, xt: (-2, -1, 1, 2), yt: (), xl: [$a sin theta \/ lambda$], yl: [$I \/ I(0)$])
  fplot(sincsq, -2.2, 2.2, sx: sx, sy: sy, n: 300, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  fplot(u => sincsq(u) * calc.pow(calc.cos(3 * calc.pi * u), 2), -2.2, 2.2, sx: sx, sy: sy, n: 500, stroke: (paint: c.blue, thickness: 1.0pt))
  // 縦軸の目盛り「1」は、破線と重ならないよう、曲線のあとに白い地を敷いて置く
  line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.32, sy), anchor: "east", frame: "rect", fill: white, stroke: none, padding: 0.02, lab(size: 8pt, fill: c.sub)[$1$])
})

#opener(no: 5, title: [回折], subtitle: [すき間を通った光の広がりは、すき間の形のフーリエ変換で決まる])

#goals(time: [80〜100分],
  [すき間の各点から出る波を重ねる見方で、遠くでの光の振幅が、すき間の形のフーリエ変換で表されること（#strong[フラウンホーファー回折]）を導き、それが使える条件を説明できる],
  [幅 $a$ のスリットの#strong[回折]による強度 $I(0)(sin beta \/ beta)^2$ を求め、光が広がる角 $lambda \/ a$ を見積もれる],
  [幅のある2つのスリットの強度が、1つのスリットの形と、2つの波源の干渉の縞の積になることを示せる],
)

#prereq[第4節（光の干渉、2つのスリット）、第10巻第5・6節（フーリエ変換、四角い山、ずらす性質）、第11巻第10節（球面波）、第2巻第4節（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

レーザー光を、幅が 0.1 mm ほどの細いすき間に通して、2 m 先の壁に映すと、光の帯の幅は 0.1 mm ではなく、数 cm に広がります。

帯の両側には、暗いところと明るいところが交互に並びます。光がまっすぐ進むのは、すき間が広いときの近似です。

第4節の2つのスリットでは、2つの点から出る波を重ねました。この節では、すき間に幅があり、すき間のどの点からも波が出るとして、それらをすべて重ねます。

足し合わせは積分になり、その積分は、第10巻のフーリエ変換そのものです。

#recall(src: [第4節、第10巻第5・6節、第11巻第10節、第2巻第4節])[
  - 球面波（第11巻第10節）：1点から広がる波は $(A \/ r) cos(k r - omega t)$ の形で、遠い点ほど、振動が時間 $k r \/ omega$ だけ遅れて届きます。
  - フーリエ変換（第10巻第5節）：$x$ の関数 $f(x)$ から $tilde(f)(k) = integral_(-infinity)^infinity f(x) ee^(-ii k x) dif x$ を作ることです。幅 $2 b$ の四角い山（$abs(x) < b$ で1、ほかで0）では $tilde(f)(k) = 2 sin(k b) \/ k$ で、狭い山ほど広い範囲の $k$ を含みます。
  - ずらす性質（第10巻第6節）：$f(x - x_0)$ のフーリエ変換は $ee^(-ii k x_0) tilde(f)(k)$ です。
  - 2つのスリット（第4節）：間隔 $d$ の2つの細いスリットでは、遠くの強度は $cos^2 (pi d sin theta \/ lambda)$ に比例し、明るい線は $d sin theta = m lambda$ の向きに並びます。
  - テイラー展開（第2巻第4節）：$epsilon$ が小さいとき、$sqrt(1 + epsilon) approx 1 + epsilon \/ 2 - epsilon^2 \/ 8$ です。
]

#part[すき間の各点からの波を重ねる]

#step(1, [すき間の各点を波源とみる])[
  幅 $a$ のスリットに、平面波の光が垂直に当たります。スリットは $y$ の向きに長いので、$y$ の向きの広がりは考えず、$x z$ 面の中で考えます。

  スリットの位置を $z = 0$、$-a \/ 2 < x < a \/ 2$ とします。

  すき間を通った光は、次の見方で求めます。すき間の各点が、そこに届いた光と同じ位相で振動する波源になり、そこから広がる波が重なって先の光をつくる、という見方です（ホイヘンスの原理）。

  これは近似ですが、すき間が波長よりずっと広く、まっすぐ進む向きからの角が小さいときに、よく成り立ちます。
]

#block(breakable:false)[
#step(2, [遠くでの位相])[
  スリットの中心から距離 $R$、$z$ 軸と角 $theta$ をなす向きの点 P $= (R sin theta, R cos theta)$ を考えます。スリットの点 $(x, 0)$ から P までの距離 $r(x)$ は
  $ r(x)^2 = (R sin theta - x)^2 + (R cos theta)^2 = R^2 - 2 x R sin theta + x^2 $
  です。$epsilon = -2 x sin theta \/ R + x^2 \/ R^2$ とおくと $r(x) = R sqrt(1 + epsilon)$ です。$x$ は $R$ よりずっと小さいので、$sqrt(1 + epsilon) approx 1 + epsilon \/ 2 - epsilon^2 \/ 8$ で $x$ の2乗の項まで展開します。

  $epsilon^2 \/ 8$ からは $x^2 sin^2 theta \/ (2 R^2)$ だけが残るので
  $ r(x) approx R - x sin theta + (x^2 (1 - sin^2 theta)) / (2 R) = R - x sin theta + (x^2 cos^2 theta) / (2 R) $
  です。どの点からの波も、P まで進む距離はほぼ $R$ なので、振幅の大きさは共通です。違うのは位相 $k r(x)$ だけです。

  最後の項の位相は、すき間の端 $x = plus.minus a \/ 2$ でも $k a^2 \/ (8 R)$ 以下です。これが1よりずっと小さいとき、つまり
  $ a^2 / (lambda R) << 1 $
  のとき、この項を落として $k r(x) approx k R - k x sin theta$ としてかまいません。
]
]

#step(3, [フーリエ変換になる])[
  すき間の点 $x$ に届いた光の振幅を $A(x)$ とします（すき間の外では0）。P での電場は、各点からの波を重ねた
  $ E(theta) prop ee^(ii k R) integral_(-infinity)^infinity A(x) ee^(-ii k x sin theta) dif x = ee^(ii k R) tilde(A)(k_x), quad k_x = k sin theta $
  です。積分は、すき間の形 $A(x)$ のフーリエ変換を、波数 $k_x = k sin theta$ で求めたものです。強度は $abs(tilde(A)(k sin theta))^2$ に比例します。
]

#definition(title: [定義　回折とフラウンホーファー回折])[
  すき間や障害物を通った波が、まっすぐ進む範囲の外へも広がることを、#strong[回折]（diffraction）と呼びます。

  すき間から十分遠く（$a^2 \/ (lambda R) << 1$）で見た回折を#strong[フラウンホーファー回折]（Fraunhofer diffraction）と呼び、角 $theta$ の向きの振幅は、すき間の形のフーリエ変換 $tilde(A)(k sin theta)$ に比例します。
]

#readeq[
  - #strong[意味]：$k_x = k sin theta$ は、角 $theta$ の向きに進む平面波の波数ベクトルの $x$ 成分です。すき間を通った光を、いろいろな向きに進む平面波に分けると、向き $theta$ の成分の振幅が $tilde(A)(k sin theta)$ になると読めます。
  - #strong[単位]：$k_x$ の単位は 1/m です。すき間の振幅 $A(x)$ に単位がなければ、$tilde(A)$ の単位は m です。強度は比 $I(theta) \/ I(0)$ で使うので、単位は気にしなくてかまいません。
  - #strong[確かめ]：すき間がとても広いと（$a -> infinity$）、$tilde(A)$ は $k_x = 0$ のごく近くにだけ値をもち、光は $theta = 0$ の向きにまっすぐ進みます。
]

#stuck[
  #qa(
    [ステップ1で、すき間の各点を波源とみなしてよいのはなぜですか。],
    [すき間の中の電場は、先の電場を決める「境界の値」で、先の波がその各点からの波の重ね合わせになることは、波動方程式から示せます（深追い注意）。近似は、すき間の中の電場を届いた光とすること（縁の近くの乱れは、すき間が波長よりずっと広ければ小さい）と、各点からの波を向きによらず同じ強さとすることです。正しい式では角が大きいほど弱いので、角が小さいとよく合います。],
  )
]

#part[1つのスリットと2つのスリット]

#step(4, [幅 $a$ のスリット])[
  一様な光が当たるスリットでは、すき間の中で $A(x) = 1$ です。第10巻第5節の四角い山で、$b = a \/ 2$（幅が $a$）とすると
  $ tilde(A)(k_x) = integral_(-a \/ 2)^(a \/ 2) ee^(-ii k_x x) dif x = (2 sin(k_x a \/ 2)) / k_x = a (sin beta) / beta, quad beta = (k_x a) / 2 = (pi a sin theta) / lambda $
  です。$tilde(A)(0) = a$ なので、強度は
  $ I(theta) = I(0) ((sin beta) / beta)^2 $
  です（図5.1）。$beta = m pi$（$m = plus.minus 1, plus.minus 2, dots$）で0になるので、暗くなる向きは
  $ a sin theta = m lambda quad (m = plus.minus 1, plus.minus 2, dots) $
  です。まん中の明るい帯は、$sin theta = -lambda \/ a$ から $lambda \/ a$ までで、すき間を狭くするほど広がります（第10巻の、狭い形ほど広い範囲の波数を含むことと同じです）。

  2番目の明るい山（$beta approx 1.43 pi$、$tan beta = beta$ の解）の高さは、まん中の約 4.7% です。
]

#zu("5.1", fig51, [幅 $a$ のスリットによる回折の強度です。横軸は $a sin theta \/ lambda$ です。$a sin theta = plus.minus lambda, plus.minus 2 lambda, dots$ で暗くなり、中央の明るい帯の幅はほかの帯の2倍です。])

#example("read-12",split:false,title: [細いスリットを通ったレーザー光])[
  波長 $633$~nm のレーザー光を、幅 $a = 0.10$~mm のスリットに通し、$L = 2.0$~m 先のスクリーンに映します。

  はじめに、フラウンホーファー回折の条件を確かめます。
  $ a^2 / lambda = (1.0 times 10^(-4))^2 / (6.33 times 10^(-7)) approx 1.6 times 10^(-2) "m" $
  です。これはスクリーンまでの距離 $2.0$~m よりずっと小さいので、条件は満たされています。最初に暗くなる向きは
  $ sin theta = lambda / a = 6.33 times 10^(-3) $
  で、スクリーンの中心からの距離は $L tan theta approx 12.7$~mm です。まん中の明るい帯の幅は約 $25$~mm で、すき間の幅 $0.10$~mm の250倍に広がります。
]

#block(breakable:false)[
#step(5, [幅のある2つのスリット])[
  幅 $a$ のスリットが2つ、中心の間隔 $d$ で並んでいます（遠さの条件は、$a$ のかわりに、2つを合わせた全体の幅 $d + a$ で考えます）。

  すき間の形は、幅 $a$ の四角い山を $x = d \/ 2$ と $x = -d \/ 2$ にずらしたものの和です。ずらす性質から、フーリエ変換は
  $ tilde(A)(k_x) = (ee^(-ii k_x d \/ 2) + ee^(ii k_x d \/ 2)) a (sin beta) / beta = 2 cos((k_x d) / 2) a (sin beta) / beta $
  です。$k_x d \/ 2 = pi d sin theta \/ lambda$ なので、強度は
  $ I(theta) = I(0) ((sin beta) / beta)^2 cos^2 ((pi d sin theta) / lambda) $
  です。第4節の2つのスリットの縞 $cos^2$ に、1つのスリットの形 $(sin beta \/ beta)^2$ がかかっています（図5.2）。

  $d sin theta = m lambda$ の明るい線のうち、$a sin theta$ が $lambda$ の0でない整数倍になる向きのものは、1つのスリットの形が0なので、欠けて見えません。
]
]

#zu("5.2", fig52, [青は幅 $a$、中心間隔 $d=3a$ の2つのスリットによる強度です。灰色の破線はスリット1本の強度を中央で1にそろえたものです。横軸が $plus.minus 1$ のときは $d sin theta=plus.minus 3 lambda$ ですが、1本でも暗いので明るい線が欠けます。])

#misread[
  「すき間を狭くすれば、光をいくらでも細い束にできる」は誤りです。幅 $a$ のすき間を通った光は、角 $lambda \/ a$ くらい広がります。

  すき間を狭くするほど、広がりの角は大きくなります。幅 1 mm のレーザー光（波長 633 nm）でも、広がりの角は $6 times 10^(-4)$~rad ほどで、1 km 先では、中心から最初に暗くなるところまでが 0.6 m ほどです。
]

#summary[遠くで見た回折の振幅は、すき間の形のフーリエ変換で、幅 $a$ のスリットでは強度が $(sin beta \/ beta)^2$、広がりの角は $lambda \/ a$ くらいです。]

#exercise("E5-0", [スリットを横に動かす],kind:[例題])[
真空中で幅80~μmの長いスリットに、波長640~nmの一様な平面波を垂直に当てます。幅の向きを $x$ 軸とし、スリットの中心を原点から $+x$ 向きに20~μm動かします。

遠くで法線から $+x$ 側へ角 $theta$ の向きに見ると、複素振幅は移動前の何倍ですか。最初に暗くなる角の正弦は変わりますか。

時間因子は $ee^(-ii omega t)$ です。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  波長 $633$~nm の一様なレーザー光を、幅のわからない長いスリットに垂直に当て、$1.5$~m 先のスクリーンに映しました。遠くでの回折とみなし、角は小さいとします。

  まん中の明るい帯の両側の、最初に暗くなる2点のあいだの距離は $19$~mm でした。スリットの幅を求めなさい。
]

#exercise("s5.2", [5.2])[
  幅 $a$ のスリットの中心から幅の向きに距離 $x$ だけ離れた点を考えます。中心から観測点までの距離を $R$、法線からの角を $theta$ とします。ステップ2で省いた距離の項は $x^2 cos^2 theta \/ (2R)$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　落とした項の位相が、すき間の中では $pi a^2 \/ (4 lambda R)$ 以下であることを示しなさい。],
    [(2)　波長 $633$~nm の光で、幅 $0.10$~mm と $5.0$~mm のスリットについて、$a^2 \/ lambda$ を求めなさい。それぞれ、スクリーンを離す距離の例を、位相の上限が0.1~rad以下になるように1つずつ挙げなさい。],
  )
]

#exercise("s5.3", [5.3])[
  幅 $a = 0.10$~mm のスリットが2つ、中心の間隔 $d = 0.30$~mm で並んでいます。波長 $lambda$ が $a$ より十分短い平面波を垂直に当て、遠くで法線から幅の向きに角 $theta$ を測ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$d sin theta = m lambda$ の明るい線のうち、欠けるものの $m$ をすべて答えなさい。],
    [(2)　1つのスリットの形のまん中の帯（$abs(a sin theta) < lambda$）の中に、明るい線は何本ありますか。],
  )
]

#deepdive[
  ステップ1の見方は、波動方程式の解を、境界の値から積分で表す式（キルヒホッフの回折公式）から導けます。

  その道具になる波動方程式のグリーン関数は、第27巻第7節「波動方程式のグリーン関数」で扱います。

  また、電子のような粒子を結晶の表面に当てても、光と同じ形の回折の模様が現れます。このことが粒子の波としての性質の証拠になることを、第38巻第1節「古典物理の破れ」で見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([遠くでの振幅が、すき間の形のフーリエ変換になることを導き、使える条件を説明できる], [ステップ1〜3、定義、式を読む、手が止まりやすいところ、確認問題5.2]),
  ([幅 $a$ のスリットの強度 $(sin beta \/ beta)^2$ を求め、広がりの角 $lambda \/ a$ を見積もれる], [ステップ4、図5.1、#study-ref("read-12")[解説例「細いスリットを通ったレーザー光」]、よくある誤解、確認問題5.1]),
  ([幅のある2つのスリットの強度が、1つのスリットの形と干渉の縞の積になることを示せる], [ステップ5、図5.2、確認問題5.3]),
)

#nextsec([第6節　回折格子])[
  2つのスリットを、たくさんのスリットに増やすと、明るい線はとても鋭くなります。次の節では、細かく並んだたくさんのすき間（回折格子）で、光を波長ごとに分けるしくみと、その分解能を調べます。
]
]
