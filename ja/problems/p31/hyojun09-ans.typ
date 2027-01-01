#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：時空の市松模様。λ = 4.4 cm。ひし形の中心：電場が (mλ/2, nλ/2)、磁場が (λ/4 + mλ/2, λ/4 + nλ/2)。半分の対角線は λ/4
#let fig-check = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let q = 1.25 // λ/4
  let L = 4 * q
  // 下地は磁場が勝つ部分の色、その上に電場のひし形を重ねる
  rect((0, 0), (L, L), fill: rgb("#cfe0f3"), stroke: none)
  let clampdia(cx, cy) = {
    // 範囲の外へ出る頂点を落とし、端で切ったひし形
    let pts = ()
    if cy < L { pts.push((cx, cy + q)) }
    if cx < L { pts.push((cx + q, cy)) }
    if cy > 0 { pts.push((cx, cy - q)) }
    if cx > 0 { pts.push((cx - q, cy)) }
    if cx == 0 or cx == L or cy == 0 or cy == L { pts.push((cx, cy)) }
    pts
  }
  for m in range(3) { for n in range(3) {
    let (cx, cy) = (2 * m * q, 2 * n * q)
    let dirs = ((0, 1), (1, 0), (0, -1), (-1, 0))
    for i in range(4) {
      let (d1, d2) = (dirs.at(i), dirs.at(calc.rem(i + 1, 4)))
      let p1 = (cx + q * d1.at(0), cy + q * d1.at(1))
      let p2 = (cx + q * d2.at(0), cy + q * d2.at(1))
      if calc.min(p1.at(0), p1.at(1), p2.at(0), p2.at(1)) > -0.01 and calc.max(p1.at(0), p1.at(1), p2.at(0), p2.at(1)) < L + 0.01 {
        line((cx, cy), p1, p2, close: true, fill: rgb("#f8dcbd"), stroke: 0.3pt + rgb("#f8dcbd"))
      }
    }
  } }
  // 45°の線：a = 0（x − ct = λ/4 + nλ/2、実線）、b = 0（x + ct = λ/4 + nλ/2、破線）
  for (p, r) in (((q, 0), (L, 3 * q)), ((3 * q, 0), (L, q)), ((0, q), (3 * q, L)), ((0, 3 * q), (q, L))) { line(p, r, stroke: 1.0pt + c.ink) }
  for (p, r) in (((q, 0), (0, q)), ((3 * q, 0), (0, 3 * q)), ((L, q), (q, L)), ((L, 3 * q), (3 * q, L))) { line(p, r, stroke: (paint: c.ink, thickness: 1.0pt, dash: "dashed")) }
  // 流れの矢印：四半分のます目の中心。sin2kx·sin2ωt の符号
  for i in range(4) { for j in range(4) {
    let (x, y) = ((i + 0.5) * q, (j + 0.5) * q)
    let sg = if calc.rem(i + j, 2) == 0 { 1 } else { -1 }
    arr((x - sg * 0.24, y), (x + sg * 0.24, y), color: c.red, w: 1.4pt)
  } }
  // 文字
  for (x, y) in ((2 * q, 2 * q),) { content((x, y), lab(size: 8.5pt)[電場]) }
  for (x, y) in ((q, q), (3 * q, q), (q, 3 * q), (3 * q, 3 * q)) { content((x, y), lab(size: 8.5pt)[磁場]) }
  content((2 * q, 0.3), lab(size: 8.5pt)[電場])
  content((2 * q, L - 0.3), lab(size: 8.5pt)[電場])
  content((0.06, 2 * q), anchor: "west", lab(size: 8.5pt)[電場])
  content((L - 0.06, 2 * q), anchor: "east", lab(size: 8.5pt)[電場])
  // できごと P（x = λ/12、ct = λ/12）
  circle((q / 3, q / 3), radius: 0.06, fill: c.ink, stroke: none)
  content((q / 3 - 0.08, q / 3 + 0.02), anchor: "east", lab(size: 8pt)[P])
  // 軸
  let st = (paint: c.sub, thickness: 0.6pt)
  line((0, 0), (L + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, L + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, L + 0.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  for (k, tx) in ((1, [$lambda \/ 4$]), (2, [$lambda \/ 2$]), (3, [$3 lambda \/ 4$]), (4, [$lambda$])) {
    content((k * q, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
    content((-0.1, k * q), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  // 記号の説明
  let kx = L + 1.0
  line((kx, 4.3), (kx + 0.6, 4.3), stroke: 1.0pt + c.ink)
  content((kx + 0.7, 4.3), anchor: "west", lab(size: 8pt)[$a = 0$（$-x$ に進む波だけ）])
  line((kx, 3.8), (kx + 0.6, 3.8), stroke: (paint: c.ink, thickness: 1.0pt, dash: "dashed"))
  content((kx + 0.7, 3.8), anchor: "west", lab(size: 8pt)[$b = 0$（$+x$ に進む波だけ）])
  arr((kx, 3.3), (kx + 0.6, 3.3), color: c.red, w: 1.4pt)
  content((kx + 0.7, 3.3), anchor: "west", lab(size: 8pt, fill: c.red)[エネルギーの流れ])
  rect((kx + 0.1, 2.65), (kx + 0.5, 2.95), fill: rgb("#f8dcbd"), stroke: 0.4pt + c.sub)
  content((kx + 0.7, 2.8), anchor: "west", lab(size: 8pt)[電場が勝つ（$E > c B$）])
  rect((kx + 0.1, 2.15), (kx + 0.5, 2.45), fill: rgb("#cfe0f3"), stroke: 0.4pt + c.sub)
  content((kx + 0.7, 2.3), anchor: "west", lab(size: 8pt)[磁場が勝つ（$E < c B$）])
})

#solution([9], level: "hyojun", title: [向かい合う2つの光がつくる、時空の市松模様], aim: [不変量の符号を時空図に描き、どの慣性系でも変わらないことと、見る人によって変わることを分けて読むこと。], fuda: "31-5, 31-9, 29-5", back: [第5節の電磁場の不変量とローレンツ変換、第9節のエネルギー密度と流れ、第29巻第5節の時空図])[
  #plan[
    三角関数の積に直す前に、$a$ と $b$ のまま計算します。不変量もエネルギーも、$a$ と $b$ の短い式になり、「どちらの波が0か」「どちらの波が強いか」で読めるからです。

    (4) も、$E_y$ と $c B_z$ を変換してから、$a$ と $b$ の組にまとめ直します。
  ]
  #solve[
    #strong[(1)]　2つの波を足すと
    $ E_y = a + b, quad c B_z = a - b $
    です。電場の成分は $y$ だけ、磁場の成分は $z$ だけなので
    $ E^2 - c^2 B^2 = (a + b)^2 - (a - b)^2 = 4 a b, quad bold(E) dot bold(B) = 0 $
    となります。波が1つだけなら、$a$ か $b$ が0なので、不変量は0です。2つ重なって、はじめて0でない値が現れます。
    #kotae[$E_y = a + b$、$c B_z = a - b$。$E^2 - c^2 B^2 = 4 a b$、$bold(E) dot bold(B) = 0$。]

    #strong[(2)]　$4 a b = 0$ になるのは、$a = 0$ か $b = 0$ のときです。$k = 2 pi \/ lambda$、$omega t = k c t$ なので、$cos$ の中が $90 degree$ の奇数倍になる条件は
    $ a = 0：quad x - c t = lambda / 4 + n lambda / 2, quad quad b = 0：quad x + c t = lambda / 4 + n lambda / 2 $
    です（$n$ は整数）。どれも傾きが $45 degree$ の、光の世界線です。

    2組の線が、時空図をひし形に分けます。原点では $a = b = E_0$ で $a b > 0$ なので、原点を含むひし形では電場が勝ちます。線を1本こえるたびに、$a$ か $b$ の一方だけの符号が変わるので、電場と磁場が入れかわります。市松模様です（図1）。

    電場が勝つひし形の中心は $x = 0, lambda \/ 2, dots$、磁場が勝つひし形の中心は $x = lambda \/ 4, 3 lambda \/ 4, dots$ です。ひし形の中心では、$abs(a) = abs(b) = E_0$ で、電場か磁場がいちばん大きく、もう一方は0です。となりの中心までは、場所が $lambda \/ 4$、時刻が $T \/ 4$ ずれています。$t = 0$ には、どこでも $a = b$ なので磁場が0、$t = T \/ 4$ には、どこでも $a = -b$ なので電場が0です。
    $ lambda / 4 = 1 / 4 times (3.0 times 10^8) / (2.45 times 10^9) "m" approx 3.1 times 10^(-2) "m", quad T / 4 = 1 / 4 times 1 / (2.45 times 10^9) "s" approx 1.0 times 10^(-10) "s" $
    #zu([1], fig-check, [2つの波が作る市松模様。線はどれも $45 degree$ で、線の上では片方の波だけがある。赤い矢印は (3) で求めるエネルギーの流れ。点 P は (4) のできごと。])
    #kotae[$x minus.plus c t = lambda \/ 4 + n lambda \/ 2$ の線（$45 degree$）で、市松模様に分かれる（図1）。\ 場所の間隔は $lambda \/ 4$ で約 3.1 cm、時間は $T \/ 4$ で約 0.10 ns。]

    #strong[(3)]　$1 \/ mu_0 = epsilon_0 c^2$ を使います。
    $ u &= epsilon_0 / 2 (E^2 + c^2 B^2) = epsilon_0 / 2 ((a + b)^2 + (a - b)^2) = epsilon_0 (a^2 + b^2) \
      S &= (E_y B_z) / mu_0 = epsilon_0 c (a + b)(a - b) = epsilon_0 c (a^2 - b^2) $
    $+x$ に進む波のエネルギーが $epsilon_0 a^2$、$-x$ に進む波が $epsilon_0 b^2$ で、流れは2つの差です。

    $a$ は $x - c t$ だけの関数なので、$partial a \/ partial t = -c thin partial a \/ partial x$ です。$b$ は $x + c t$ だけの関数なので、$partial b \/ partial t = c thin partial b \/ partial x$ です。したがって
    $ (partial u) / (partial t) = epsilon_0 (partial (a^2 + b^2)) / (partial t) = -epsilon_0 c (partial (a^2)) / (partial x) + epsilon_0 c (partial (b^2)) / (partial x) = -(partial S) / (partial x) $
    で、確かめられました。

    流れは、$abs(a) > abs(b)$ なら $+x$、$abs(a) < abs(b)$ なら $-x$ の向きです。$b = 0$ の線の上では $+x$ 向き、$a = 0$ の線の上では $-x$ 向きになります。$a^2 = b^2$ となる $x$ と $t$（図1の $lambda \/ 4$ ごとの縦と横の目盛りの線）では、流れは0です。

    図1の左下から上へたどります。はじめの $T \/ 4$ では、エネルギーは $x = 0$ と $lambda \/ 2$（電場が大きいところ）から、$x = lambda \/ 4$（磁場が大きくなるところ）へ集まります。次の $T \/ 4$ では、もとへもどります。エネルギーは遠くへは行かず、$lambda \/ 4$ の幅の中を往復しています。
    #kotae[$u = epsilon_0 (a^2 + b^2)$、$S = epsilon_0 c (a^2 - b^2)$。\ 流れは $T \/ 4$ ごとに向きを変え、電場の強いところと磁場の強いところのあいだを往復する。]

    #strong[(4)]　$x$ の向きのブーストで、$E'_y = gamma (E_y - beta c B_z)$、$c B'_z = gamma (c B_z - beta E_y)$ です。$E_y = a + b$、$c B_z = a - b$ を入れます。
    $ E'_y = gamma (1 - beta) a + gamma (1 + beta) b, quad c B'_z = gamma (1 - beta) a - gamma (1 + beta) b $
    $gamma (1 - beta) = sqrt((1 - beta) \/ (1 + beta)) = D$、$gamma (1 + beta) = 1 \/ D$ なので、$a' = D a$、$b' = b \/ D$ とすれば、もとと同じ $a' + b'$、$a' - b'$ の形です。

    $D$ は正なので、$a'$ と $a$、$b'$ と $b$ の符号は同じです。積は $a' b' = a b$ で変わりません。どのできごとで電場が勝つかは、だれが見ても同じです。境目の線は光の世界線なので、だれの時空図でも $45 degree$ です。

    変わるのは、ひし形の形です。追いかける向きの波は振動数が $D$ 倍、向かってくる波は $1 \/ D$ 倍になるので、間隔が線の組ごとに変わり、細長い四角形の市松模様になります。2つの波の振動数も振れ幅も違うので、もう「止まった波」ではありません。

    できごと P（$x = lambda \/ 12$、$t = T \/ 12$）では、$k x = omega t = 30 degree$ なので、$a = E_0 cos 0 = E_0$、$b = E_0 cos 60 degree = 0.50 E_0$ です。磁場が0に見えるのは、$a' = b'$ のときです。
    $ D a = b / D quad "より" quad D^2 = b / a = 1 / 2, quad (1 - beta) / (1 + beta) = 1 / 2, quad beta = 1 / 3 $
    $+x$ の向きに $c \/ 3$ で動く人です。その人の見る電場は、$E' = a' + b' = 2 D a = sqrt(2) E_0 approx 1.4 E_0$ です。このできごとでは、エネルギーの流れも0に見えます。
    #kotae[$a' b' = a b$ で符号が変わらないので、どのできごとで電場が勝つかは同じ（ひし形は細長くなる）。\ P で磁場が0に見えるのは、$+x$ の向きに $c \/ 3$ で動く人で、電場は $sqrt(2) E_0$。]
  ]
  #verify(
    unit: [$a$、$b$ は電場なので、$epsilon_0 a^2$ は (F/m)×(V/m)² で、F·V² = J から J/m³ です。$epsilon_0 c a^2$ は、それに m/s をかけた W/m² で、エネルギーの流れです。],
    limit: [$b -> 0$ とすると、$+x$ に進む1つの平面電磁波です。$E^2 - c^2 B^2 = 0$、$S = c u$ に戻ります。P のような計算をすると $D^2 = b \/ a -> 0$、$beta -> 1$ で、流れを止められる人はいなくなります。],
    number: [P の場を、もとの系で見ると $E = 1.5 E_0$、$c B = 0.50 E_0$ です。2乗の差をとると、不変量は $2.25 - 0.25 = 2$（単位は $E_0^2$）です。磁場が0に見える人の $E'^2$ も $2 E_0^2$ で、一致します。磁場を消す速さを $c^2 B \/ E$ から求めても、$c times 0.50 \/ 1.5 = c \/ 3$ です。],
  )
  #pitfall[
    #slip([$-x$ に進む波の磁場も $c B_z = +b$ とする], [進む向きは $bold(E) times bold(B)$ の向きです。電場の向きが同じで、逆向きに進むなら、磁場の向きは逆です。], [$E^2 - c^2 B^2 = (a + b)^2 - (a + b)^2 = 0$ で、どこでも0になり、塗り分けができません。流れも $epsilon_0 c (a + b)^2$ で、いつも $+x$ 向きになってしまいます。])
    #slip([電場が勝つ部分では、磁場は0だと考える], [磁場が0なのは、ひし形の中の $a = b$ の線の上だけです。勝ち負けは、大きさの比べ合いです。], [P は電場が勝つ部分にありますが、$c B = a - b = 0.50 E_0$ で、0ではありません。])
    #slip([(2) で、間隔を $lambda \/ 2$（6.1 cm）とする], [$lambda \/ 2$ は、電場の強いところどうしの間隔です。], [電場の強い $x = 0$ と $x = lambda \/ 2$ のちょうど真ん中に、磁場の強いところが1つあります。])
  ]
  #further[
    1つの平面電磁波は、どの慣性系へ移っても止められません。ところが、向かい合う2つの波を合わせると、平均の流れが0の系があります。第30巻第4節「衝突と崩壊」で、光子2つの集まりが質量をもったのと同じことです。鏡の箱に閉じこめた光は、止まった物体のように、質量をもつものとしてふるまいます。
  ]
]
