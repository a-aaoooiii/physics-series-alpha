#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上の段＝時刻 t の形（横は距離、先頭 ct = 1.6）。下の段＝距離 ℓ の場所の時間変化（横は ct、届くのは ct = ℓ = 0.8）。
// 線 1/(2π√(c²t²−s²))×c、面 c/2。縦は c/2 を 0.8 cm に。線の先頭の近くは上で切る
#let pane(kind, row) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sy = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let bl = (paint: c.blue, thickness: 1.3pt)
  let x1 = 2.4
  rect((-0.62, -0.42), (x1 * sx + 0.95, 2.1), stroke: none, fill: none)
  line((-0.1, 0), (x1 * sx + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.79), anchor: "south", lab(size: 8pt, fill: c.sub)[$psi$])
  content((x1 * sx + 0.28, 0), anchor: "west", lab(size: 8pt, fill: c.sub, if row == 0 [距離] else [$t$]))
  let f0 = if row == 0 { 1.6 } else { 0.8 }
  line((f0 * sx, -0.05), (f0 * sx, 0.05), stroke: st)
  content((f0 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, if row == 0 [$c t$] else [$ell \/ c$]))
  let cap = 1.55
  if kind == "p" {
    line((0, 0), (f0 * sx, 0), stroke: bl)
    line((f0 * sx, 0), (x1 * sx, 0), stroke: bl)
    arr((f0 * sx, 0), (f0 * sx, 1.35), color: c.blue, w: 1.4pt, s: 0.5)
  } else if kind == "f" {
    if row == 0 {
      line((0, 0.5 * sy), (f0 * sx, 0.5 * sy), (f0 * sx, 0), (x1 * sx, 0), stroke: bl)
    } else {
      line((0, 0), (f0 * sx, 0), (f0 * sx, 0.5 * sy), (x1 * sx, 0.5 * sy), stroke: bl)
    }
    line((-0.05, 0.5 * sy), (0.05, 0.5 * sy), stroke: st)
    content((-0.08, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$c \/ 2$])
  } else {
    // ψ = c/(2π√…)：c/2 を 0.5·sy にとるので、c = 1 として 1/(2π√…)·sy
    let g(ct, s) = 1 / (2 * calc.pi * calc.sqrt(ct * ct - s * s))
    if row == 0 {
      let s1 = calc.sqrt(1.6 * 1.6 - calc.pow(sy / (2 * calc.pi * cap), 2))
      fplot(s => g(1.6, s), 0, s1, sx: sx, sy: sy, n: 200, stroke: bl)
      line((f0 * sx, 0), (f0 * sx, cap), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      line((f0 * sx, 0), (x1 * sx, 0), stroke: bl)
      content((0.08, 0.24 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$1 \/ (2 pi t)$])
    } else {
      let t1 = calc.sqrt(0.8 * 0.8 + calc.pow(sy / (2 * calc.pi * cap), 2))
      line((0, 0), (f0 * sx, 0), stroke: bl)
      fplot(u => g(u, 0.8), t1, x1, sx: sx, sy: sy, n: 200, stroke: bl)
      line((f0 * sx, 0), (f0 * sx, cap), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      content((1.3 * sx, 0.24 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$1 \/ (2 pi t)$ へ])
    }
  }
})
#let fig1 = grid(columns: (auto, 1fr, 1fr, 1fr), column-gutter: 4pt, row-gutter: 6pt, align: center + horizon,
  [], lab(size: 8.5pt)[点], lab(size: 8.5pt)[線], lab(size: 8.5pt)[面],
  lab(size: 8pt)[ある\ 時刻], pane("p", 0), pane("l", 0), pane("f", 0),
  lab(size: 8pt)[ある\ 場所], pane("p", 1), pane("l", 1), pane("f", 1),
)

#solution([4], level: "hatten", title: [点・線・面のせん光：尾を引く次元], aim: [遅れて届く波を、距離を変数にして足し合わせること。同じ波を2通りの方法で求め、2つの答えを等しいとおいて、難しい積分の値を取り出すこと。], fuda: "27-3, 27-5, 27-7, 11-3", back: [第7節の遅延グリーン関数の重ね合わせと、波数ごとの振動子、第5節の源の重ね合わせ、第3節のベッセル関数 $J_0$、第11巻のダランベールの解])[
  #plan[
    線も面も、点の源の集まりです。点の波を足し合わせると、デルタ関数があるので、ちょうど距離 $c t$ にある源だけが残ります。積分の変数を、源までの距離 $R$ にかえると、デルタ関数がそのまま使えます。

    (3) では、平面の問題とみてフーリエ変換すると、波数ごとの振動子の式になり、すぐ解けます。戻す積分に $J_0$ が現れるので、(1) の答えと等しいとおけば、積分の値がわかります。
  ]
  #solve[
    #strong[(1)]　#strong[線]　$z$ 軸の上の点 $z'$ から、軸から $s$ 離れた点までの距離は $R = sqrt(s^2 + z'^2)$ です（$z$ 軸にそって、どこで見ても同じです）。長さ $dif z'$ の部分は、強さ $dif z'$ の点の源なので、足し合わせると次の式になります。
    $ psi = integral_(-infinity)^infinity (delta(t - R \/ c)) / (4 pi R) dif z' = 2 integral_0^infinity (delta(t - R \/ c)) / (4 pi R) dif z' $
    $z' > 0$ と $z' < 0$ が同じ値なので2倍しました。$R^2 = s^2 + z'^2$ を微分すると $R dif R = z' dif z'$ なので、$dif z' \/ R = upright(d) R \/ z'$ です。$z' = sqrt(R^2 - s^2)$ と $delta(t - R \/ c) = c delta(R - c t)$ を使って、$R$ の積分に直します。
    $ psi = 1 / (2 pi) integral_s^infinity (c delta(R - c t)) / sqrt(R^2 - s^2) dif R $
    $c t < s$ なら、デルタ関数の場所が積分の範囲に入らないので0です。$c t > s$ なら、$R = c t$ の値が取り出されます。

    #strong[面]　光る平面を、$psi$ を求める点の真下（または真上）の点を中心とする、半径 $s'$、幅 $dif s'$ の輪に分けます。輪の面積は $2 pi s' dif s'$、輪から高さ $z$ の点までの距離は $R = sqrt(z^2 + s'^2)$ です。$s' dif s' = R dif R$ なので、分母の $R$ が約分されます。
    $ psi = integral_0^infinity (delta(t - R \/ c)) / (4 pi R) 2 pi s' dif s' = c / 2 integral_(abs(z))^infinity delta(R - c t) dif R $
    この積分は、$c t > abs(z)$ なら1、$c t < abs(z)$ なら0です。

    #kotae[
      線：$c t > s$ で $psi = c \/ (2 pi sqrt(c^2 t^2 - s^2))$、$c t < s$ で0。\
      面：$c t > abs(z)$ で $psi = c \/ 2$、$c t < abs(z)$ で0。
    ]

    #strong[(2)]　グラフの形は、図1のようになります。どの場合も、波の先頭は、源から距離 $c t$ のところにあります。

    #zu([1], fig1, [上の段：時刻 $t$ の $psi$ を、源からの距離の関数として描いた。下の段：源から距離 $ell$ の場所の $psi$ の時間変化。点の上向きの矢印はデルタ関数。線の波は、先頭で限りなく大きくなり（図では切ってある）、上の段の左の端の値が $1 \/ (2 pi t)$。])

    #strong[点]　時刻 $t$ に届くのは、ちょうど距離 $c t$ にある源からの波だけです。源は1点なので、先頭が通りすぎたあとに届くものはなく、何も残りません。

    #strong[線]　時刻 $t$ には、距離がちょうど $c t$ の2点 $z' = plus.minus sqrt(c^2 t^2 - s^2)$ からの波が届いています。先頭が通ったあとも、もっと遠い点からの波が、あとから届き続けます。これが尾です。

    先頭が届くときは、源の $z' = 0$ のまわりが、広い範囲で、ほとんど同じ距離 $s$ にあります。その波が同時に届いて重なるので、$psi$ は限りなく大きくなります。

    そのあと2点が遠ざかると、同じ時間のあいだに届く部分の長さが短くなり、1点ずつの波も $1 \/ R$ で弱くなるので、尾はだんだん弱くなります。$c t$ が $s$ よりずっと大きいときは $psi approx 1 \/ (2 pi t)$ で、ゆっくりとしか消えません。

    #strong[面]　時刻 $t$ には、距離がちょうど $c t$ の輪からの波が届いています。輪が広がると、1点からの波は $1 \/ R$ で弱くなりますが、同じ時間のあいだに届く分の輪の面積 $2 pi R dif R$ は、$R$ に比例して増えます。2つが打ち消し合うので、$psi$ は一定の値 $c \/ 2$ のまま減りません。

    #kotae[グラフは図1。点は源が1点なので何も残らない。線は、あとから遠い2点の波が届き続け、$1 \/ (2 pi t)$ のようにゆっくり減る尾が残る。面は、弱くなる分を輪の面積が補い、減らない。]

    #strong[(3)]　#strong[波数ごとの式]　$partial^2 \/ partial x^2 + partial^2 \/ partial y^2$ は $-k^2$ 倍（$k = abs(bold(k))$）に、$delta(x) delta(y)$ は1になります。$psi$ は $z$ によらないので、もとの式は次の形です。
    $ 1 / c^2 ((partial^2 tilde(psi)) / (partial t^2) + c^2 k^2 tilde(psi)) = delta(t) $
    質量 $1 \/ c^2$、角振動数 $c k$ の振動子が、時刻0にたたかれる式です。たたかれる前は止まっているので、たたかれた直後の速さは $c^2$ で、$t > 0$ では次のようになります。
    $ tilde(psi) = c^2 dot (sin c k t) / (c k) = (c sin c k t) / k $

    #strong[$bold(k) -> 0$ の値]　$tilde(psi) -> c^2 t$ です。変換の式で $bold(k) = 0$ とおくと $integral.double psi dif x dif y$ なので、これは、平面全体での $psi$ の合計です。(1) の答えを輪に分けて積分します。
    $ integral_0^(c t) c / (2 pi sqrt(c^2 t^2 - s^2)) 2 pi s dif s = c [-sqrt(c^2 t^2 - s^2)]_0^(c t) = c^2 t $
    確かに一致します。

    #strong[もとに戻す]　$bold(k)$ の平面で、大きさ $k$ と、$bold(s)$ の向きから測った角 $beta$ を使うと、$bold(k) dot bold(s) = k s cos beta$ で、面積の要素は $k dif k dif beta$ です。角の積分は、与えられた式から $2 pi J_0 (k s)$ になります。
    $ psi = 1 / (2 pi)^2 integral_0^infinity (c sin c k t) / k (integral_0^(2 pi) ee^(ii k s cos beta) dif beta) k dif k = c / (2 pi) integral_0^infinity J_0 (k s) sin(k c t) dif k $

    これは (1) の線の波と同じものです。両辺を $c \/ (2 pi)$ で割ると、積分の値がわかります。
    $ integral_0^infinity J_0 (k s) sin(k c t) dif k = cases(1 \/ sqrt(c^2 t^2 - s^2) quad & (c t > s), 0 & (c t < s)) $
    $c t < s$ で0になるのは、波がまだ届いていないことを表しています。

    #kotae[$tilde(psi) = c sin(c k t) \/ k$。$bold(k) -> 0$ の値 $c^2 t$ は、平面全体での $psi$ の積分。\ 積分の値は、$c t > s$ で $1 \/ sqrt(c^2 t^2 - s^2)$、$c t < s$ で0。]
  ]
  #verify(
    unit: [$delta(t)$ の単位は 1/s です。点の波は 1/(m·s)、線の波はそれを長さで積分して 1/s、面の波は面積で積分して m/s です。$c \/ sqrt(c^2 t^2 - s^2)$ は 1/s、$c \/ 2$ は m/s で、合っています。],
    limit: [線の波で $s = 0$ とすると、(3) の積分は $integral_0^infinity sin(k c t) dif k$ で、値は $1 \/ (c t)$ のはずです。弱い減衰 $ee^(-delta k)$ をかけて積分すると $c t \/ (c^2 t^2 + delta^2)$ で、$delta -> 0$ で一致します。],
    number: [面の波は $z$ と $t$ だけの関数なので、弦の波と同じ式に従います。源は、時刻0に速度 $c^2 delta(z)$ を与えます。ダランベールの解は
      $ psi = 1 / (2 c) integral_(z - c t)^(z + c t) c^2 delta(z') dif z' $
      で、$abs(z) < c t$ なら $c \/ 2$ です。足し合わせで求めた値と一致します。],
  )
  #pitfall[
    #slip([(1) の線の波で、$z' > 0$ の側だけを数える], [同じ時刻に、$z' = plus.minus sqrt(c^2 t^2 - s^2)$ の2点から波が届きます。], [半分の値になります。(3) の、平面全体での積分が $c^2 t \/ 2$ になり、波数ごとの式から出る $c^2 t$ と合いません。])
    #slip([(2) で、尾は、波そのものがうしろへ残していくものだと考える], [どの源の点からの波も、球面の上にだけあり、うしろには何も残しません。], [それなら、点の源の波にも尾があるはずです。尾があるのは、源が広がっていて、遠い部分からの波が遅れて届くからです。])
    #slip([(3) で、面積の要素の $k$ を落とす], [平面の極座標では、面積の要素は $k dif k dif beta$ です。], [積分が $integral J_0 (k s) sin(k c t) dif k \/ k$ になります。単位が合わず、(1) の線の波と比べられません。])
  ]
  #further[
    3つの波は、どれも、広がる空間全体での積分が $c^2 t$ です（点では体積、面では $z$ で積分します）。$bold(k) = 0$ の成分の式 $(1 \/ c^2) upright(d)^2 tilde(psi) \/ upright(d) t^2 = delta(t)$ は、どの場合も同じだからです。源が光り続ける場合は、第28巻第1節「遅延ポテンシャル」で、電流を流し始めた導線の場として扱います。
  ]
]
