#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let k04-dot(p, r: 0.11) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle(p, radius: r * 0.28, fill: c.orange, stroke: none)
}
#let k04-cross(p, r: 0.11) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.66
  circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: c.orange, thickness: 1pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: c.orange, thickness: 1pt))
}
// 図2：角 θ = 40° のときの力（赤）。(a) 一様な磁場：力はいつも図の上下の向きで、作用線の距離は b cos θ。
// (b) 半径の向きの磁場：力はコイルの面に垂直で、作用線の距離は b
#let k04-force(radial) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hb = 1.15
  let th = 40deg
  let u = (calc.cos(th), calc.sin(th))
  let P = (hb * u.at(0), hb * u.at(1))
  let Q = (-P.at(0), -P.at(1))
  // 磁場の向き（辺のところ）
  let bd = if radial { u } else { (1, 0) }
  for (p, s) in ((P, 0.16), (Q, -0.86)) {
    arr((p.at(0) + s * bd.at(0), p.at(1) + s * bd.at(1)), (p.at(0) + (s + 0.7) * bd.at(0), p.at(1) + (s + 0.7) * bd.at(1)), color: c.green, w: 0.9pt)
  }
  line(Q, P, stroke: (paint: c.ink, thickness: 1.8pt))
  // 力：右の辺（⊙）は B を反時計回りに 90° 回した向き
  let f = (-bd.at(1), bd.at(0))
  // 作用線
  for p in (P, Q) {
    line((p.at(0) - 1.0 * f.at(0), p.at(1) - 1.0 * f.at(1)), (p.at(0) + 1.0 * f.at(0), p.at(1) + 1.0 * f.at(1)), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted"))
  }
  arr(P, (P.at(0) + 0.85 * f.at(0), P.at(1) + 0.85 * f.at(1)), color: c.red, w: 1.2pt)
  arr(Q, (Q.at(0) - 0.85 * f.at(0), Q.at(1) - 0.85 * f.at(1)), color: c.red, w: 1.2pt)
  k04-dot(P)
  k04-cross(Q)
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((P.at(0) + 0.9 * bd.at(0) + 0.05, P.at(1) + 0.9 * bd.at(1)), anchor: "west", lab(fill: c.green)[$bold(B)$])
  if radial {
    // 作用線の距離 b：コイルの線に平行に、下へずらして描く
    let k = -0.42
    let a1 = (P.at(0) + k * f.at(0), P.at(1) + k * f.at(1))
    let a2 = (Q.at(0) + k * f.at(0), Q.at(1) + k * f.at(1))
    line(a2, a1, stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
    content((-0.62 * f.at(0), -0.62 * f.at(1)), anchor: "north-west", lab[$b$])
    content((P.at(0) + 0.5 * f.at(0) - 0.12, P.at(1) + 0.5 * f.at(1) - 0.05), anchor: "north-east", lab(fill: c.red)[力])
  } else {
    let y = -1.75
    for p in (P, Q) { line((p.at(0), p.at(1) - 0.9), (p.at(0), y - 0.08), stroke: (paint: c.red, thickness: 0.4pt, dash: "dotted")) }
    line((Q.at(0), y), (P.at(0), y), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
    content((0, y - 0.08), anchor: "north", lab[$b cos theta$])
    content((P.at(0) - 0.1, P.at(1) + 0.55), anchor: "east", lab(fill: c.red)[力])
  }
})
// 図3：電流と止まる角。(1) 一様：I = 2.0 θ/cos θ（mA）、(2) 半径の向き：θ = 0.50 I
#let fig-k04g = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.6, 3.2)
  xy-axes(x0: 0, x1: 2, y0: 0, y1: 1.05, sx: sx, sy: sy, xt: (0.5, 1.0, 1.5, 2.0), yt: (0.5, 1.0), xl: [$I$（mA）], yl: [$theta$（rad）])
  for (i, t) in ((1.0, 0.45), (2.0, 0.739)) {
    line((i * sx, 0), (i * sx, 0.5 * i * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((i * sx, t * sy), radius: 0.06, fill: c.blue, stroke: none)
    circle((i * sx, 0.5 * i * sy), radius: 0.06, fill: c.orange, stroke: none)
  }
  line((0, 0), (2.0 * sx, 1.0 * sy), stroke: (paint: c.orange, thickness: 1.3pt))
  curve(t => (2.0 * t / calc.cos(t) * sx, t * sy), 0, 0.739, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  content((1.35 * sx, 0.80 * sy), anchor: "south-east", lab(fill: c.orange)[(2) 半径の向きの磁場])
  content((2.0 * sx + 0.12, 0.74 * sy), anchor: "west", lab(fill: c.blue)[(1) 一様な磁場、0.74])
  content((2.0 * sx + 0.12, 1.0 * sy), anchor: "west", lab(fill: c.orange)[1.0])
  content((1.0 * sx + 0.1, 0.45 * sy - 0.06), anchor: "north-west", lab(fill: c.blue)[0.45])
})

#solution([4], level: "kihon", title: [電流計の目盛りは、なぜ等間隔か], aim: [コイルのトルクを、辺にはたらく力の大きさと作用線の距離の積から組み立て、磁場の形が変わったときにどこが変わるかを見分けること。], fuda: "19-3", back: [第3節の、長方形の導線のトルク（偶力）])[
  #plan[長さ $a$ の2つの辺は、大きさが等しく逆向きの力を受けるので、トルクは、1つの辺の力と、2つの作用線の距離の積です。一様な磁場では力の向きが変わらず、コイルが回ると作用線の距離が縮みます。半径の向きの磁場では、力の向きもコイルと一緒に回ります。止まる角は、ばねのトルク $kappa theta$ と等しいとおいて求めます。]
  #solve[
    #strong[(1)]　長さ $a$ の辺は磁場に垂直なので、導線1本に大きさ $I a B$、$N$ 本では $N I a B$ の力がはたらきます。右の辺（$dot.o$）の力は図の上向き、左の辺（$times.o$）の力は下向きです。2つの作用線は、どちらも図の上下の向きで、その距離は、長さ $b$ の線分を水平に測った $b cos theta$ です（図2(a)）。

    長さ $b$ の2つの辺の電流と磁場は、どちらも紙面の中にあります。その力は紙面に垂直、つまり回転軸に平行なので、コイルを回しません。したがって、トルクは
    $ N I a B times b cos theta = N I S B cos theta $
    です。ばねが戻そうとするトルク $kappa theta$ とつり合うところで止まります。
    #kotae[トルクは $N I S B cos theta$。止まる角は $kappa theta = N I S B cos theta$ を満たす。]

    #strong[(2)]　辺のところの磁場がいつもコイルの面に平行なら、力はいつもコイルの面に垂直です。このとき、2つの作用線の距離は、$theta$ によらず辺の間隔 $b$ そのものです（図2(b)）。トルクは $N I a B times b = N I S B$ なので、$kappa theta = N I S B$ から
    $ theta = (N S B) / kappa I $
    です。係数を計算します。
    $ (N S B) / kappa = (100 times 4.0 times 10^(-4) times 0.20) / (1.6 times 10^(-5)) = 5.0 times 10^2 "rad/A" $
    これは、1 mA あたり 0.50 rad です。
    #kotae[$theta = N I S B \/ kappa$。1.0 mA で 0.50 rad、2.0 mA で 1.0 rad。]

    #strong[(3)]　(1) の式を $I$ について解きます。(2) の係数を使うと $kappa \/ (N S B) = 2.0$~mA/rad なので
    $ I = kappa / (N S B) theta / (cos theta) = 2.0 "mA/rad" times theta / (cos theta) $
    です。$theta = 0.45$~rad と 0.74 rad を入れると、次の値になります。
    $ 2.0 times 0.45 / 0.90 = 1.0 "mA", quad 2.0 times 0.74 / 0.74 = 2.0 "mA" $

    (2) のグラフは原点を通る直線です。(1) のグラフは、$cos theta$ が1に近い小さな角では (2) の直線と重なり、角が大きくなるほど直線より下に離れます（図3）。
    #kotae[0.45 rad は 1.0 mA、0.74 rad は 2.0 mA。グラフは図3。]

    #strong[(4)]　(1) では、力の向きがいつも同じ（図の上下）なので、コイルが回るほど、2つの作用線の距離 $b cos theta$ が縮みます。同じだけ電流を増やしても、トルクの増え方がだんだん小さくなるので、角の増え方も小さくなり、目盛りがつまります。

    (2) では、磁場の向きがコイルと一緒に回るので、力はいつもコイルの面に垂直です。作用線の距離が $b$ のまま変わらず、トルクは電流だけに比例します。ばねのトルクも角に比例するので、角は電流に比例し、目盛りは等間隔になります。
    #kotae[(1) は力の向きが変わらず、回るほど作用線の距離が縮む。\ (2) は力がいつもコイルの面に垂直で、作用線の距離が変わらない。]
  ]
  #zu([2], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
      k04-force(false), k04-force(true),
      [(a) 一様な磁場], [(b) 半径の向きの磁場],
    )
  }, [角 $theta$ だけ回ったコイルの、長さ $a$ の辺にはたらく力（赤）と、作用線（赤の点線）の距離。(a) 力の向きは変わらず、距離は $b cos theta$ に縮む。(b) 力はコイルの面に垂直で、距離は $b$ のまま。])
  #zu([3], fig-k04g, [電流と、止まる角の関係。半径の向きの磁場（橙の実線）では直線、一様な磁場（青の破線）では、だんだん寝ていく曲線になる。])
  #verify(
    unit: [$N I S B$ の単位は $"A" times "m"^2 times "T" = "A" times "m"^2 times "N/(A" dot "m)" = "N" dot "m"$ で、トルクの単位です。],
    limit: [電流をどれだけ大きくしても、(1) の角は $pi \/ 2$ をこえません。$pi \/ 2$ では法線が磁場の向きになり、コイルのトルクが0だからです。],
    number: [(2) で 1.0 mA のとき、コイルのトルクとばねのトルクは、それぞれ
      $ 100 times 1.0 times 10^(-3) times 4.0 times 10^(-4) times 0.20 = 8.0 times 10^(-6) "N" dot "m" $
      $ 1.6 times 10^(-5) times 0.50 = 8.0 times 10^(-6) "N" dot "m" $
      で、つり合っています。],
  )
  #pitfall[
    #slip([トルクの式を暗記していて、(1) を $N I S B sin theta$ とする], [$sin$ になるのは、角を、コイルの法線と磁場のあいだで測ったときです。ここの $theta$ は、コイルの面と磁場のあいだの角です。], [$kappa theta = N I S B sin theta$ とすると、1.0 mA でも 2.0 mA でも解は $theta = 0$ だけです。電流を流しても針が動かないことになります。])
    #slip([面積を $4.0 times 10^(-2)$~m² と直してしまう], [$1 "cm" = 10^(-2) "m"$ なので、$1 space "cm"^2 = 10^(-4) space "m"^2$ です。], [1.0 mA で $theta = 50$~rad、つまり約8回転になり、目盛りを打てる電流計になりません。])
  ]
  #further[一様な磁場の電流計を 1.0 rad まで回すには、およそ 3.7 mA が要ります（$cos 1.0 = 0.54$ を使って、$2.0 times 1.0 \/ 0.54$）。半径の向きの磁場で要る 2.0 mA の2倍近い電流です。小さな電流は細かく、大きな電流もおおまかに、1つの盤で読みたいときには、目盛りがつまる一様な磁場の形も役に立ちます。]
]
