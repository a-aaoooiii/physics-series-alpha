#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：条件 r1 + r2 = 5 m の曲線（楕円：中心 (1.5, 1)、長いほうの半径 2.5、短いほうの半径 √3、長軸は A→B の向き）と、U の等高線（水平な線）
#let fig-k08 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let d = calc.sqrt(13)
  let (ux, uy) = (3 / d, 2 / d)
  let E(t) = (1.5 + 2.5 * calc.cos(t) * ux - calc.sqrt(3) * calc.sin(t) * uy, 1 + 2.5 * calc.cos(t) * uy + calc.sqrt(3) * calc.sin(t) * ux)
  // 等高線
  for y in (-0.4, 0.2) {
    line((-1.4, y), (4.6, y), stroke: (paint: c.sub.lighten(30%), thickness: 0.5pt, dash: "dashed"))
  }
  line((-1.4, -1), (4.6, -1), stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  content((4.65, -1), anchor: "west", lab(size: 8pt, fill: c.green)[$y = -1.0$~m])
  content((4.65, -0.1), anchor: "west", lab(size: 8pt, fill: c.sub)[$U$ の等高線])
  curve(t => E(t * 1rad), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
  content((3.74, 0.72), anchor: "west", lab(size: 8pt, fill: c.blue)[$r_1 + r_2 = 5.0$~m])
  // ひも
  line((0, 0), (0.75, -1), (3, 2), stroke: (paint: c.ink, thickness: 1.2pt))
  // 鉛直の線と角
  line((0.75, -1), (0.75, 0.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0.75, -1), start: 53.13deg, stop: 90deg, radius: 0.72, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  arc((0.75, -1), start: 90deg, stop: 126.87deg, radius: 0.6, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.98, -0.2), anchor: "south", lab(size: 8pt, fill: c.orange)[$beta$])
  content((0.52, -0.33), anchor: "south", lab(size: 8pt, fill: c.orange)[$beta$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((3, 2), radius: 0.06, fill: c.ink, stroke: none)
  circle((0.75, -1), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 1.6pt))
  content((-0.08, 0.06), anchor: "south-east", lab(size: 8.5pt)[A])
  content((3.02, 2.1), anchor: "south", lab(size: 8.5pt)[B])
  content((0.75, -1.18), anchor: "north", lab(size: 8pt, fill: c.red)[輪 $(0.75, -1.0)$])
  content((0.3, -0.5), anchor: "east", lab(size: 8.5pt)[$r_1$])
  content((2.0, 0.55), anchor: "north-west", lab(size: 8.5pt)[$r_2$])
})

#solution([8], level: "kihon", title: [ひもの上をすべる輪は、どこで止まるか], aim: [条件つきの停留 $nabla U = lambda nabla h$ を、座標の式に展開せずにベクトルのまま使い、乗数の意味を力で読むこと。], fuda: "12-8, 4-8", back: [第8節の未定乗数法と拘束力、第4巻の勾配と等高線])[
  #plan[$r_1$ は、A から離れる向きに進むと、進んだ分だけ増えます。このことから $nabla r_1$ が単位ベクトルだとわかります。$nabla U$ は鉛直なので、$bold(e)_1 + bold(e)_2$ も鉛直でなければならず、2つの単位ベクトルの水平成分が打ち消し合います。座標は、この等しい角と、水平の間隔、高さの差から決めます。]
  #solve[
    #strong[(1)]　$r_1 = sqrt(x^2 + y^2)$ を $x$ で偏微分すると $x \/ sqrt(x^2 + y^2) = x \/ r_1$、$y$ で偏微分すると $y \/ r_1$ です。したがって
    $ nabla r_1 = (x / r_1, y / r_1) = bold(e)_1 $
    で、A$(0, 0)$ から輪へ向かう単位ベクトルです。$ell$ は定数なので、$nabla h = nabla r_1 + nabla r_2 = bold(e)_1 + bold(e)_2$ です。

    $nabla U = (0, m g)$ なので、輪が止まる点では
    $ (0, m g) = lambda (bold(e)_1 + bold(e)_2) $
    です。$m g != 0$ なので $lambda != 0$ で、水平の成分から、$bold(e)_1$ と $bold(e)_2$ の水平成分は、大きさが等しく逆向きです。どちらも長さが1なので、鉛直成分の大きさも等しくなります。鉛直成分が逆向きだと、和が0になって上の式を満たせないので、同じ向き（低いほうの点では、どちらも下向き）です。だから、2本のひもが鉛直となす角は等しくなります。

    輪は、A から右へ $r_1 sin beta$、B から左へ $r_2 sin beta$ だけ離れています。足すと、A と B の水平の間隔 3.0 m になるので
    $ (r_1 + r_2) sin beta = 5.0 sin beta = 3.0 quad "より" quad sin beta = 0.60 $
    です。A と B の高さの差は、使いませんでした。
    #kotae[水平成分が打ち消し合うので角は等しく、$sin beta = 3.0 \/ 5.0 = 0.60$。]

    #strong[(2)]　$cos beta = sqrt(1 - 0.60^2) = 0.80$ です。輪は、A より $0.80 r_1$、B より $0.80 r_2$ だけ低いところにあります。B は A より 2.0 m 高いので、$0.80 r_2 - 0.80 r_1 = 2.0$ です。長さの条件と合わせて
    $ r_2 - r_1 = 2.5, quad r_1 + r_2 = 5.0 quad "より" quad r_1 = 1.25, quad r_2 = 3.75 $
    （単位は m）です。輪の位置は、$x = 0.60 times 1.25 = 0.75$、$y = -0.80 times 1.25 = -1.0$ です。

    A と B からの距離の和が一定の曲線は、A と B を焦点とする楕円です。$U = m g y$ の等高線は、水平な直線です。輪が止まる点で、楕円は水平な直線 $y = -1.0$~m に接します（図1）。接していなければ、曲線に沿って進むと $U$ が減る向きがあり、輪はそちらへすべってしまいます。
    #kotae[$(0.75, -1.0)$~m（$r_1 = 1.25$~m、$r_2 = 3.75$~m）。図は図1。\ 条件の曲線（楕円）が、$U$ の等高線（水平な直線）に接する。]

    #zu([1], fig-k08, [条件を満たす点の曲線（青）と、$U$ の等高線（横の破線）。輪は、曲線が等高線に接するいちばん低い点（赤）に止まる。2本のひも（$r_1 = 1.25$~m、$r_2 = 3.75$~m）は、鉛直の線（点線）と同じ角 $beta$ をなす。])

    #strong[(3)]　(1) の式の、鉛直の成分を比べます。$bold(e)_1$ も $bold(e)_2$ も、鉛直成分は $-cos beta$ なので、$m g = -2 lambda cos beta$ です。
    $ lambda = -(m g) / (2 cos beta) = -5 / 8 m g $

    次に、力のつり合いから張力を求めます。輪はなめらかなので、両側のひもの張力は同じ大きさ $N$ です。それぞれの上向きの成分は $N cos beta$ なので、$2 N cos beta = m g$ から
    $ N = (m g) / (2 cos beta) = 5 / 8 m g $
    です。$lambda = -N$ とわかりました。

    拘束力は $lambda nabla h = lambda bold(e)_1 + lambda bold(e)_2$ で、2本のひもの力の和です。大きさ $abs(lambda)$ がひもの張力を表します。単位ベクトルは、どちらも留めた点から輪へ向かう（輪を遠ざける）向きなので、負の符号は、ひもが輪を A と B のほうへ引くことを表します。

    $m = 1.6$~kg では、$N = 0.625 times 1.6 times 9.8 "N" = 9.8 "N"$ です。
    #kotae[$lambda = -(5 \/ 8) m g$、$N = (5 \/ 8) m g = 9.8$~N。\ $abs(lambda)$ が張力の大きさで、負の符号は、ひもが輪を引くことを表す。]
  ]
  #verify(
    unit: [$U$ は J、$h$ は m なので、$lambda$ の単位は J/m、つまり N で、力の単位です。],
    limit: [水平の間隔を $d$ と書くと、$sin beta = d \/ ell$ です。ひもを長くして $ell$ を $d$ よりずっと大きくすると、$sin beta$ は0に近づき、2本のひもはほぼ鉛直になって、$N approx m g \/ 2$ です。重さを2本で半分ずつ支えます。],
    number: [求めた点から、距離を計算し直します。A までは $sqrt(0.75^2 + 1.0^2) = 1.25$~m です。B までは、水平に 2.25 m、鉛直に 3.0 m 離れているので、$sqrt(2.25^2 + 3.0^2) = 3.75$~m です。足すと 5.0 m で、ひもの長さになります。],
  )
  #pitfall[
    - 「輪は、A と B の水平のまん中（$x = 1.5$~m）に止まる」→まん中になるのは、A と B が同じ高さのときだけです。→$x = 1.5$~m の下側の点は $y approx -0.89$~m で、$(0.75, -1.0)$ より高いところにあります。輪は、まだ下がれます。
    - 「短くて A に近いほうのひもが、より強く引く」→1本のひもをなめらかな輪に通しているので、張力はどこでも同じです。→張力が違うと、角の等しい2本の水平成分が打ち消し合わず、輪は止まれません。
    - $lambda$ の符号を見ずに、張力を $-(5 \/ 8) m g$ とする→張力の大きさは正の数です。→$h$ を $ell - r_1 - r_2$ と書いていれば $lambda$ は正になります。符号は条件の書き方で変わるので、力の向きは $lambda nabla h$ で判断します。
  ]
  #further[いちばん高い点は $(2.25, 3.0)$~m で、そこでも両側の角は等しく、$sin beta = 0.60$ です。$lambda$ は $+(5 \/ 8) m g$ になり、ひもが輪を押し上げることを求めます。ひもには押せないので、輪はそこに止まれませんが、2本の棒が輪を支えるしくみなら、力はつり合います。]
]
