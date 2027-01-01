#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：4通りの並べ方。赤が磁気モーメント、緑が、1本目の針が2本目の位置につくる磁場（軸の上では長さ2、横では長さ1の比）
#let fig-k11a(a1, a2, bx, by) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let D = 1.9
  line((-0.6, 0), (D + 0.75, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, -0.6), (0, 0.6), stroke: none)
  for (x, a) in ((0, a1), (D, a2)) {
    let u = (calc.cos(a), calc.sin(a))
    line((x - 0.42 * u.at(0), -0.42 * u.at(1)), (x, 0), stroke: (paint: c.red, thickness: 1.8pt))
    arr((x, 0), (x + 0.5 * u.at(0), 0.5 * u.at(1)), color: c.red, w: 1.8pt, s: 0.65)
    circle((x, 0), radius: 0.055, fill: c.ink, stroke: none)
  }
  // 2本目の位置の磁場。針と重ならないよう、少しずらして描く
  let (ox, oy) = if by == 0 { (D - 0.4 * bx, 0.36) } else { (D + 0.3, -0.45 * by) }
  arr((ox, oy), (ox + 0.8 * bx, oy + 0.8 * by), color: c.green, w: 1.4pt)
  content(if by == 0 { (D, 0.46) } else { (D + 0.38, 0.08) }, anchor: if by == 0 { "south" } else { "south-west" }, lab(fill: c.green)[$bold(B)_1$])
})

#solution([11], level: "kihon", title: [2つの方位磁針は、どう並ぶと落ち着くか], aim: [磁気双極子の磁場とエネルギーを成分で書き、2つの角の関数として、いちばん低いところと、つり合っていても落ち着かないところを見分けること。], fuda: "19-10", back: [第10節の磁気双極子の磁場と、エネルギー $-bold(m) dot bold(B)$])[
  #plan[1本目の針が2本目の位置につくる磁場を、中心を結ぶ直線の向きと、それに垂直な向きの成分で書き、$-bold(m)_2 dot bold(B)_1$ を計算します。(2) は角の値を入れて比べ、さらに、どんな角でも $-2 U_0$ より下がらないことを確かめます。(3) は、少しずらしたときにエネルギーが下がるかどうかで判断します。]
  #solve[
    #strong[(1)]　1本目の中心から2本目の中心への向きを $x$ 軸、それを水平な面の中で反時計回りに $90 degree$ 回した向きを $y$ 軸とします。$hat(bold(r)) = bold(e)_x$、$bold(m)_1 = m (cos theta_1, sin theta_1)$ なので、$bold(m)_1 dot hat(bold(r)) = m cos theta_1$ です。磁場の式に入れると、$x$ 成分だけに 3 倍の項が加わります。
    $ bold(B)_1 = mu_0 / (4 pi) m / d^3 (3 cos theta_1 - cos theta_1, thin -sin theta_1) = (mu_0 m) / (4 pi d^3) (2 cos theta_1, thin -sin theta_1) $
    2本目のエネルギーは、$bold(m)_2 = m (cos theta_2, sin theta_2)$ との内積から
    $ U = -bold(m)_2 dot bold(B)_1 = -(mu_0 m^2) / (4 pi d^3) (2 cos theta_1 cos theta_2 - sin theta_1 sin theta_2) $
    です。$theta_1$ と $theta_2$ を入れかえても同じ式なので、2本目の磁場の中の1本目のエネルギーと考えても、同じ値になります。
    #kotae[$bold(B)_1 = (mu_0 m \/ (4 pi d^3)) (2 cos theta_1, thin -sin theta_1)$ と $bold(m)_2$ の内積から、問題文の式になる。]

    #strong[(2)]　(1) の $bold(B)_1$ から、1本目が直線の向きを向いていれば、2本目の位置の磁場は同じ向き、1本目が直線に垂直なら、逆向きで半分の大きさです（図2）。$U$ の式に角を入れて、$U \/ U_0$ を計算します。
    $ "a": & -(2 times 1 times 1 - 0) = -2, quad & "b": & -(0 - 1 times (-1)) = -1 \
      "c": & -(0 - 1 times 1) = +1, quad & "d": & -(2 times 1 times (-1) - 0) = +2 $
    4つの中では a がいちばん低くなります。ほかの角を含めても a より低くならないことは、加法定理を使って
    $ 2 cos theta_1 cos theta_2 - sin theta_1 sin theta_2 = cos (theta_1 + theta_2) + cos theta_1 cos theta_2 $
    と書きかえるとわかります。右辺の2つの項はどちらも1以下なので、和は2以下で、$U >= -2 U_0$ です。2つの項がどちらも1になるのは、$theta_1 = theta_2 = 0$ と、$theta_1 = theta_2 = 180 degree$（2本とも逆向き）のときだけです。
    #kotae[a は $-2$ 倍、b は $-1$ 倍、c は $+1$ 倍、d は $+2$ 倍。\ エネルギーがいちばん低い a（頭と尾をそろえて一直線）で落ち着く。]
  #zu([2], {
    set text(size: 9pt)
    grid(columns: 4, column-gutter: 5mm, row-gutter: 5pt, align: center + horizon,
      fig-k11a(0deg, 0deg, 1, 0), fig-k11a(90deg, -90deg, 0, -0.5), fig-k11a(90deg, 90deg, 0, -0.5), fig-k11a(0deg, 180deg, 1, 0),
      [a（$-2 U_0$）], [b（$-U_0$）], [c（$+U_0$）], [d（$+2 U_0$）],
    )
  }, [4通りの並べ方。赤が針の磁気モーメント、緑は、左の針が右の針の位置につくる磁場 $bold(B)_1$（長さは大きさに比例）。右の針が $bold(B)_1$ と同じ向きなら $U$ は負、逆向きなら正になる。])

    #strong[(3)]　b では、2本目の位置の磁場が2本目の針と同じ向きなので、トルク $bold(m) times bold(B)$ は0です。1本目についても同じです。そこから少し倒した角では
    $ cos theta_1 = cos theta_2 = sin epsilon, quad sin theta_1 = cos epsilon, quad sin theta_2 = -cos epsilon $
    です。(1) の式に入れ、$cos^2 epsilon = 1 - sin^2 epsilon$ を使います。
    $ U = -U_0 (2 sin^2 epsilon + cos^2 epsilon) = -U_0 (1 + sin^2 epsilon) $
    少しでも倒れると、エネルギーは $-U_0$ より下がります。だから、2本が一緒に倒れる向きには引き戻されず、倒れ始めるとそのまま a へ向かいます。
    #kotae[$U = -U_0 (1 + sin^2 epsilon)$ で、倒れるほど下がる。トルクが0でも、少しずれると離れていく不安定なつり合い。]

    #strong[(4)]　$theta_1 = 0$ のときの磁場の大きさは $(mu_0 \/ (4 pi)) times 2 m \/ d^3$ です。これが地磁気の水平成分と等しいとおくと
    $ d^3 = (1.0 times 10^(-7) times 2 times 0.20) / (3.0 times 10^(-5)) approx 1.33 times 10^(-3) space "m"^3 $
    で、与えられた値から $d = 0.11$~m です。磁場は距離の3乗に反比例するので、距離が2倍の 22 cm では $1 \/ 2^3 = 1 \/ 8$ 倍になります。30 cm まで離すと約 $1 \/ 20$ 倍で、針の向きへの影響は、大きくても3度ほどです。
    #kotae[$d approx 11$~cm。2倍に離すと $1 \/ 8$ 倍。\ 2つの方位磁針は、少なくとも 30 cm ほど離して使う（近づけると、北ではなく相手の針の影響を受けた向きを指す）。]
  ]
  #verify(
    unit: [$mu_0 m^2 \/ d^3$ の単位は $("N/A"^2) times ("A" dot "m"^2)^2 times "m"^(-3) = "N" dot "m" = "J"$ で、エネルギーの単位です。],
    limit: [$theta_1 = 0$ に止めておくと $U = -2 U_0 cos theta_2$ です。これは、一様な磁場の中の方位磁針と同じ形で、$theta_2 = 0$ のときいちばん低くなります。],
    number: [(4) の距離では、$U_0$ は約 $3.0 times 10^(-6)$~J です。$2 U_0$ は、地磁気の中の針のエネルギーの大きさ $m B = 0.20 times 3.0 times 10^(-5) = 6.0 times 10^(-6)$~J と等しくなります。2つの磁場が同じ大きさであることと合います。],
  )
  #pitfall[
    #slip([「向きがそろっているので、c（$arrow.t arrow.t$）でも落ち着く」とする], [針の真横では、磁場は針の磁気モーメントと逆向きです。c の右の針は、磁場と逆を向いています。], [図2で、右の針と $bold(B)_1$ の向きを比べると、逆になっています。エネルギーも $+U_0$ で、b より高くなります。])
    #slip([「トルクが0なら落ち着く」として、b も答えに入れる], [トルクが0なのは、つり合いの条件だけです。落ち着くには、少しずらすとエネルギーが上がることも必要です。], [d でもトルクは0ですが、エネルギーは $+2 U_0$ でいちばん高い並べ方です。トルクが0というだけでは選べません。])
  ]
  #further[磁石のまわりにまいた砂鉄が、線のようにつながって並ぶのも、同じ理由です。砂鉄の粒は、磁石の磁場の中でそれぞれ小さな磁石になり、頭と尾をそろえて一直線に並ぶほうが、横に並ぶよりエネルギーが低くなります。]
]
