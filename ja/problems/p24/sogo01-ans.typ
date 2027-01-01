#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：10 GHz（λ/d = 0.5、青の実線）と 12 GHz（λ/d = 5/12、橙の破線）の強度。N = 10、主な明るい線の高さを1にそろえた
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 15.5
  let sy = 2.4
  let st = (paint: c.sub, thickness: 0.5pt)
  let N = 10
  let f(r) = s => {
    let p = calc.pi * s / r
    let d = calc.sin(p)
    if calc.abs(d) < 1e-6 { 1 } else { calc.pow(calc.sin(N * p) / (N * d), 2) }
  }
  line((-0.15, 0), (0.74 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.18 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.74 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$sin theta$])
  content((0, 1.18 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[強度])
  for (k, tx) in ((0.1, [$0.1$]), (0.2, [$0.2$]), (0.3, [$0.3$]), (0.4, [$0.4$]), (0.5, [$0.5$]), (0.6, [$0.6$]), (0.7, [$0.7$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  fplot(f(5 / 12), 0, 0.7, sx: sx, sy: sy, n: 420, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(f(0.5), 0, 0.7, sx: sx, sy: sy, n: 420, stroke: (paint: c.blue, thickness: 1.2pt))
  content((0.5 * sx, sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[10 GHz])
  content((5 / 12 * sx - 0.05, sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange)[12 GHz])
  content((0.045 * sx, 0.8 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[0次の線は重なる])
})

#solution([1], level: "sogo", title: [波長 3 cm の電波で、光学の実験をやり直す], aim: [1つの電波で、導波管から全反射までの法則を順に使い、答えを決めるのは「長さと波長の比」と屈折率であることと、金属ではそうならないことをつかむこと。], fuda: "24", back: [第8節の遮断振動数、第7節のよい導体の反射、第5節のスリット、第6節の主な明るい線と最初の0、第4節の薄い膜、第3節のブルースター角とエバネッセント波、第1・2節の境界条件])[
  #plan[
    (3)、(4)、(5)、(7) では、まず「波長と比べて、その長さはどれくらいか」を見ます。すき間は $a \/ lambda_0$、格子は $d \/ lambda_0$、板は $2 n d \/ lambda_0$、プリズムは $kappa d$ が、答えを決めます。

    (8) は、その理由を方程式で確かめる問いです。位置と時刻を同じ割合で縮めると、空間の微分も時間の微分も同じ数だけ大きくなります。微分を含まない、電気伝導度の項だけが、つり合いをくずします。
  ]
  #solve[
    #strong[(1)]　断面の短い辺を $b = 1.00$~cm とします。長い辺の向きに $m$ 個、短い辺の向きに $p$ 個の半波長が並ぶ波の遮断振動数は、$(c \/ 2) sqrt((m \/ a)^2 + (p \/ b)^2)$ です。

    $p$ が1以上の波は、遮断振動数が $c \/ (2 b) = 15$~GHz 以上なので、10.0 GHz では進めません。TM 波も $p$ が1以上なので、同じです。残るのは $p = 0$ の波で、低いほうの2つは次のとおりです。
    $ f_10 = c / (2 a), quad f_20 = c / a $
    $"TE"_10$ 波が進めるのは $f_10 < 10.0$~GHz、つまり $a > 1.50$~cm のときです。$"TE"_20$ 波が進めないのは $f_20 > 10.0$~GHz、つまり $a < 3.00$~cm のときです。$m$ が3以上の波の遮断振動数は、もっと高くなります。したがって、$a$ は 1.50 cm と 3.00 cm のあいだです。

    $"TE"_10$ 波の波数は $k_z^2 = omega^2 \/ c^2 - (pi \/ a)^2$、群速度は $c^2 k_z \/ omega$ です。群速度と $c$ の比は、振動数の比で書けます。
    $ v_upright(g) / c = (c k_z) / omega = sqrt(1 - (f_10 / f)^2) $
    これが 0.80 になるのは、$f_10 = 0.60 f = 6.0$~GHz のときです。
    $ a = c / (2 f_10) = 2.50 "cm", quad (2 pi) / k_z = lambda_0 / 0.80 = 3.75 "cm" $

    #kotae[$c \/ (2 a) < 10.0 "GHz" < c \/ a$ から、$a$ は 1.50 cm と 3.00 cm のあいだ。\ 群速度が $0.80 c$ になるのは $a = 2.50$~cm で、管の中の波長は 3.75 cm。]

    #strong[(2)]　よい導体のインピーダンスを $Z$、真空のインピーダンスを $Z_0 = mu_0 c$ とすると、垂直に当たるときの電場の反射の比は $r = (Z - Z_0) \/ (Z + Z_0)$ です。$abs(Z)$ は $Z_0$ よりずっと小さいので、$Z \/ Z_0$ の1次までとると $r approx -(1 - 2 Z \/ Z_0)$ です。失う割合は次のようになります。
    $ 1 - abs(r)^2 approx (4 op("Re") Z) / Z_0 $
    よい導体では $op("Re") Z = mu_0 omega delta \/ 2$ です。これを入れて、$omega \/ c = 2 pi \/ lambda_0$ を使います。
    $ (4 op("Re") Z) / Z_0 = (2 omega delta) / c = (4 pi delta) / lambda_0 $
    数値は、$4 pi times 8.2 times 10^(-7) \/ (3.00 times 10^(-2)) approx 3.4 times 10^(-4)$ です。1回の反射で失うのは 0.03% ほどで、よい鏡になります。

    #kotae[$1 - abs(r)^2 approx 4 op("Re") Z \/ Z_0 = 4 pi delta \/ lambda_0$。$delta = 0.82$~μm では約 $3.4 times 10^(-4)$。]

    #strong[(3)]　幅を $a = 12.0$~cm とします。遠くとみてよい条件は、$a^2 \/ lambda_0$ が、測る距離よりずっと小さいことです。$a^2 \/ lambda_0 = 0.120^2 \/ 0.0300 = 0.48$~m で、5.0 m の約10分の1なので、フラウンホーファー回折として扱えます。

    幅 $a$ のすき間の強度は $(sin beta \/ beta)^2$（$beta = pi a sin theta \/ lambda_0$）に比例し、最初に0になるのは $beta = pi$、つまり $a sin theta = lambda_0$ のときです。
    $ sin theta = lambda_0 / a = 3.00 / 12.0 = 1 / 4, quad theta approx 14.5 degree $
    5.0 m 先では、まん中から約 1.3 m のところです。

    #kotae[$a^2 \/ lambda_0 = 0.48$~m は 5.0 m よりずっと小さい。最初に暗くなるのは $a sin theta = lambda_0$ から $sin theta = 1 \/ 4$、約 $14.5 degree$。]

    #strong[(4)]　間隔を $d = 6.0$~cm、本数を $N = 10$ とします。主な明るい線は $d sin theta = m lambda_0$ の向きです。$lambda_0 \/ d = 1 \/ 2$ なので、$sin theta = m \/ 2$ から $m = 0, plus.minus 1$ の $sin theta = 0, plus.minus 1 \/ 2$ です。$m = plus.minus 2$ は $theta = plus.minus 90 degree$ で板にそう向きなので、レンズには入りません。

    となりどうしのすき間からの波の位相の差 $phi = 2 pi d sin theta \/ lambda_0$ が、主な明るい線から $2 pi \/ N$ だけ変わると、$N$ 本の波の和が0になります。$sin theta$ で言うと、ずれは次のとおりです。
    $ lambda_0 / (N d) = 3.00 / (10 times 6.0) = 0.05 $
    1次の線（$0.50$）の両どなりの0は、$sin theta = 0.45$ と $0.55$ です。

    12.0 GHz の波長は 2.50 cm なので、1次の線は $sin theta = 2.50 \/ 6.0 approx 0.417$（約 $24.6 degree$）にあり、両どなりの0は、そこから $2.50 \/ 60 approx 0.042$ だけ離れた $0.375$ と $0.458$ です。強度は、どちらの振動数でも $sin^2 (N phi \/ 2) \/ sin^2 (phi \/ 2)$ に比例します。2つを重ねて描くと、図2のようになります。

    #zu([2], fig2, [10本のすき間の強度。10 GHz（青）の1次の線は $sin theta = 0.50$、12 GHz（橙の破線）は $0.417$。主な明るい線の高さを1にそろえた。])

    12 GHz の1次の線（$0.417$）は、10 GHz の1次の線（$0.50$）から見て、となりの0（$0.45$）よりも遠くにあります。2つの山は離れて見えるので、見分けられます。0次の線は、どちらも $sin theta = 0$ に重なり、見分けられません。

    #kotae[主な明るい線は $sin theta = m \/ 2$、両どなりの0は $lambda_0 \/ (N d) = 0.05$ だけ離れた $0.45$ と $0.55$。図は図2。12 GHz の1次の線は $0.417$ で、$0.50$ から見て $0.45$ よりも遠いので、見分けられる。]

    #strong[(5)]　板の屈折率を $n = 1.50$、厚さを $d$ とします。前の面では、屈折率の小さい側から大きい側へ当たるので、反射で電場の向きが逆になります（位相が $pi$ ずれます）。うしろの面では、大きい側から小さい側へ当たるので、逆になりません。

    うしろの面ではね返る波は、板の中を往復します。板の中の波長は $lambda_0 \/ n$ なので、往復で進む位相は $2 pi (2 n d) \/ lambda_0$ です。2つの波の位相の差は次のとおりです。
    $ Delta phi = 2 pi (2 n d) / lambda_0 - pi $
    厚さ 1.00 cm では $2 n d = 3.00$~cm $= lambda_0$ なので、$Delta phi = pi$ で打ち消し合います。0.50 cm では $2 n d = lambda_0 \/ 2$ なので、$Delta phi = 0$ で強め合います。

    板の中で何回も往復する波まで入れると、1.00 cm では反射がちょうど0になります。このとき板の厚さは、板の中の波長 2.00 cm の半分です。板の中の場は、半波長進むと符号だけが変わるので、前の面とうしろの面で「電場と磁場の強さの比」が同じになり、板がないのと同じ条件になるからです。

    #kotae[位相の差は $2 pi (2 n d) \/ lambda_0 - pi$。厚さ 1.00 cm では $pi$ で打ち消し合い、0.50 cm では0で強め合う。]

    #strong[(6)]　図1(d) では、紙面が入射面です。はじめの電波は、電場が入射面に垂直なので s 偏光です。導波管を $90 degree$ 回すと、断面の短い辺の向き、つまり電場の向きも $90 degree$ 回り、電場は入射面の中に入ります。これは p 偏光です。

    p 偏光では、$tan theta_upright(B) = n$ となるブルースター角 $theta_upright(B)$ で、反射の比が0になります。この角では、反射波と屈折波の進む向きが直角です。s 偏光には、このような角はありません。

    $theta_upright(B)$ が $56 degree$ と $57 degree$ のあいだで、この範囲では $tan$ は角とともに大きくなるので、$n = tan theta_upright(B)$ も次の範囲にあります。
    $ 1.483 < n < 1.540 $
    下の値を切り捨て、上の値はそのままで、$n$ は 1.48 と 1.54 のあいだです。(5) と (7) で使う 1.50 も、この中にあります。

    #kotae[回すと、電場が入射面の中を向く p 偏光になり、ブルースター角 $tan theta_upright(B) = n$ で反射が消える。$tan 56 degree < n < tan 57 degree$ から、$n$ は 1.48 と 1.54 のあいだ。]

    #strong[(7)]　すき間の幅が $1 \/ kappa$ と同じなので、$kappa d = 1$ です。与えられた値を、$T$ の式に入れます。
    $ T = 1 / (1 + (25 \/ 9) times 1.175^2) approx 1 / 4.84 approx 0.21 $
    約 21% です。外の場の振幅は、深さ 1.35 cm で $1 \/ ee$ になるので、強度は $(1 \/ ee)^2 approx 0.14$ 倍になりそうです。けれども、場が $ee^(-kappa z)$ だけなのは、うしろに何もないときです。

    $T$ の式の $sinh$ は、$ee^(-kappa z)$ と、うしろの面ではね返った $ee^(kappa z)$ の、2つの場から出ます。2つの面を通りぬける割合も、$25 \/ 9$ の形でかかります。

    #kotae[$kappa d = 1$ で $T approx 1 \/ 4.84 approx 0.21$。うしろの面ではね返った場が加わり、2つの面を通りぬける割合もかかるので、$(1 \/ ee)^2$ にはならない。]

    #strong[(8)]　#strong[縮めた場]　縮めた装置では、点 $bold(r)$ に、もとの装置の点 $s bold(r)$ の物質があります。誘電率は $epsilon'(bold(r)) = epsilon(s bold(r))$ です。縮めた場を次のように書きます（「′」は微分ではなく、縮めた装置の量の印です）。
    $ bold(E)'(bold(r), t) = bold(E)(s bold(r), s t), quad bold(B)'(bold(r), t) = bold(B)(s bold(r), s t) $
    合成関数の微分から、$bold(E)'$ を $x$、$y$、$z$、$t$ のどれで微分しても、もとの場の微分の $s$ 倍になります。

    もとの場が満たす4つの式を、点 $(s bold(r), s t)$ で使います。たとえば、ファラデーの法則は次のように確かめられます。
    $ op("rot") bold(E)' = s (op("rot") bold(E))(s bold(r), s t) = -s (partial bold(B)) / (partial t) (s bold(r), s t) = -(partial bold(B)') / (partial t) $
    #par(justify: false)[$op("rot") (bold(B)' \/ mu_0) = partial (epsilon' bold(E)') \/ partial t$ も、両辺が1回微分なので、同じ $s$ 倍でつり合います。$op("div") (epsilon' bold(E)') = 0$ と $op("div") bold(B)' = 0$ は、0の $s$ 倍なので0です。境目での条件も、$bold(E)$ と $bold(H)$ の値をそのまま写すだけなので、成り立ちます。]

    #strong[光の実験]　縮めた場では、波長が $1 \/ s$ に、振動数が $s$ 倍になります。波長を 3.00 cm から 600 nm にするには、$s = 3.00 times 10^(-2) \/ (6.00 times 10^(-7)) = 5.0 times 10^4$ とします。長さをすべて $s$ で割れば、向きや割合は変わりません。(3) と (4) の板の表面で電場の接線成分が0という条件も、長さや時間を含まないので、縮めた場で成り立ちます。

    (3) のすき間の幅 12.0 cm は 2.4 μm に、(4) の間隔 6.0 cm は 1.2 μm になります。(5) の板の厚さ 1.00 cm と 0.50 cm は 0.20 μm と 0.10 μm に、(7) のプリズムのすき間 1.35 cm は 0.27 μm になります。

    #strong[金属の場合]　金属の中には電流 $bold(J) = sigma bold(E)$ が流れるので、アンペール-マクスウェルの法則は $op("rot") bold(H) = sigma bold(E) + epsilon_0 partial bold(E) \/ partial t$ です。縮めた場を入れると、左辺と、右辺の時間微分の項は $s$ 倍になりますが、$sigma bold(E)$ の項には微分がないので、$s$ 倍になりません。縮めた場が解になるのは、電気伝導度も $s$ 倍の物質を使ったときだけです。

    同じ $sigma$ のままなら、$delta = sqrt(2 \/ (mu_0 sigma omega))$ は、$omega$ が $s$ 倍になると $1 \/ sqrt(s)$ にしかなりません。波長は $1 \/ s$ になるので、割合 $4 pi delta \/ lambda_0$ は $sqrt(s) approx 220$ 倍になり、0.03% から 8% ほどにふえます。

    ただし、光の振動数では、$sigma$ を定数とする計算は、そのままは使えません。この 220 倍は、縮尺がくずれる向きと大きさの目安です。

    #kotae[どの微分も $s$ 倍になるので、縮めた場も解。すき間の幅 2.4 μm、間隔 1.2 μm、板の厚さ 0.20 μm と 0.10 μm、プリズムのすき間 0.27 μm。金属では、$sigma bold(E)$ の項に微分がないのでつり合いがくずれ、(2) の割合は $sqrt(s) approx 220$ 倍になる。]
  ]
  #verify(
    unit: [$4 pi delta \/ lambda_0$、$a sin theta \/ lambda_0$、$2 n d \/ lambda_0$、$kappa d$ は、どれも長さどうしの比で、単位がありません。だから、長さと波長を同じ割合で縮めても、答えが変わりません。],
    limit: [(3) で $a -> infinity$ とすると $sin theta -> 0$ で、電波はまっすぐ進みます。(7) で $d -> 0$ とすると $T -> 1$、$d -> infinity$ とすると $T -> 0$ です。],
    number: [(1) の答えは、$v_upright(p) v_upright(g) = c^2$ を満たします。位相速度は、管の中の波長と振動数の積で $3.75 times 10^(-2) times 1.00 times 10^10 = 3.75 times 10^8$~m/s、これに $0.80 c = 2.40 times 10^8$~m/s をかけると $9.0 times 10^16 space "m"^2\/"s"^2$ です。],
  )
  #pitfall[
    #slip([(5) で、反射での向きの反転を忘れ、$2 n d = lambda_0$ なら強め合うとする], [前の面の反射だけ、電場の向きが逆になります。], [厚さを0に近づけると、2つの反射は同じ位相で足されることになり、「板がないのに反射がある」という答えになります。])
    #slip([(4) も、(3) と同じ 5.0 m 先で測ればよいと考える], [遠くの条件は、格子の全体の幅 60 cm で決まります。], [$0.60^2 \/ 0.0300 = 12$~m で、5.0 m より大きくなります。レンズの焦点の面で測るのは、このためです。])
    #slip([(8) で、$delta$ も長さだから $1 \/ s$ に縮むとして、(2) の割合も変わらないとする], [$delta$ は装置の寸法ではなく、$sigma$ と $omega$ から決まります。], [$delta = sqrt(2 \/ (mu_0 sigma omega))$ の $omega$ を $s$ 倍にすると、$1 \/ sqrt(s)$ にしかなりません。])
  ]
  #further[
    (8) では、方程式の中に決まった長さが入っていないことを使いました。金属では $1 \/ (sigma mu_0 c)$ という長さが入り、縮尺がくずれます。原子の大きさも、方程式の中の定数から作れる長さで決まります。第41巻第6節「水素原子のエネルギー」のボーア半径が、その長さです。
  ]
]
