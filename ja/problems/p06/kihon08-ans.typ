#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：a = 5d、e = 0.6 の楕円。1d を 0.7 cm で描く。原点は F。矢印は速度（2 : 1 : 1/2）
#let fig-k08a = cetz.canvas(length: 0.7cm, {
  import cetz.draw: *
  let (a, b, f) = (5, 4, 3)
  // 軸
  line((-8, 0), (2, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  line((-f, 0), (-f, b), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  // 楕円
  line(..range(181).map(i => { let t = i * 2deg; (-f + a * calc.cos(t), b * calc.sin(t)) }), stroke: (paint: c.blue, thickness: 1.4pt))
  // F からの線
  line((0, 0), (0, 3.2), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  line((0, 0), (-f, b), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  content((0.12, 1.55), anchor: "west", lab(size: 8.5pt)[$3.2 d$])
  content((-1.35, 2.15), anchor: "south-west", lab(size: 8.5pt)[$5 d$])
  content((-f - 0.12, 1.9), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$b = 4 d$])
  content((1, -0.1), anchor: "north", lab(size: 8.5pt)[$2 d$])
  content((-1.5, -0.1), anchor: "north", lab(size: 8.5pt)[$a e = 3 d$])
  content((-5.5, -0.1), anchor: "north", lab(size: 8.5pt)[$a = 5 d$])
  // 速度の矢印
  arr((2, 0), (2, 2.6), color: c.red, w: 1.2pt)
  arr((-f, b), (-f - 1.3, b), color: c.red, w: 1.2pt)
  arr((-8, 0), (-8, -0.65), color: c.red, w: 1.2pt)
  content((2.12, 1.9), anchor: "west", lab(size: 8.5pt, fill: c.red)[$2 v_"c"$])
  content((-f - 1.4, b + 0.02), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$v_"c"$])
  content((-8.25, -0.5), anchor: "east", lab(size: 8.5pt, fill: c.red)[$v_"c" \/ 2$])
  // 点
  for p in ((2, 0), (0, 3.2), (-f, b), (-8, 0)) { circle(p, radius: 0.11, fill: c.blue, stroke: none) }
  circle((0, 0), radius: 0.16, fill: c.orange, stroke: none)
  circle((-f, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.05, -0.28), anchor: "north", lab(size: 8.5pt, fill: c.orange)[F])
  content((-f, -0.14), anchor: "north", lab(size: 8.5pt)[C])
  content((2.15, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.blue)[近点（$0 degree$）])
  content((0.15, 3.3), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$phi = 90 degree$])
  content((-f + 0.1, b + 0.14), anchor: "south-west", lab(size: 8pt, fill: c.blue)[短軸の端])
  content((-8.12, 0.12), anchor: "south-east", lab(size: 8pt, fill: c.blue)[遠点])
})

#solution([8], level: "kihon", title: [楕円の上の4つの点], aim: [長半径と離心率から楕円の形を正しく描き、エネルギーと角運動量の2通りで、軌道の上の速さをつなぐこと。], fuda: "6-6", back: [第6節の軌道の方程式と楕円の大きさ])[
  #plan[$a$ と $e$ から $b$、$p$ を求め、軌道の方程式に角を入れて距離を出します。短軸の端かどうかは、F から見た横の位置が C と同じかで判定します。速さはエネルギーの式から、角運動量は（質量）×（速さ）×（F から速度の線までの距離）から求め、2つの道の答えを突き合わせます。]
  #solve[
    #strong[(1)]　$1 - e^2 = 1 - 0.36 = 0.64 = 0.8^2$ なので
    $ b = 5 d times 0.8 = 4 d, quad p = 5 d times 0.64 = 3.2 d $
    です。軌道の方程式 $r = 3.2 d \/ (1 + 0.6 cos phi)$ に、それぞれの $cos phi$ を入れます。
    #table(
      columns: (auto, 1fr, 1fr, 1fr, 1fr),
      align: center,
      inset: (x: 5pt, y: 5pt),
      stroke: 0.5pt + c.line,
      [], [$phi = 0 degree$], [$phi = 90 degree$], [$cos phi = -0.6$], [$phi = 180 degree$],
      [$1 + 0.6 cos phi$], [1.6], [1], [0.64], [0.4],
      [$r$], [$2 d$], [$3.2 d$], [$5 d$], [$8 d$],
    )
    $cos phi = -0.6$ の点は、F から見て、横に $5 d times (-0.6) = -3 d$、縦に $5 d times sqrt(1 - 0.36) = 4 d$ のところにあります。C は F から近点と反対の向きに $a e = 5 d times 0.6 = 3 d$ のところなので、この点は C の真上です。高さも $b = 4 d$ に等しいので、短軸の端です。

    描くときは、まず F をとり、近点を右に $2 d$、遠点を左に $8 d$、C を左に $3 d$ のところにとります。次に、C の真上と真下に $4 d$、F の真上と真下に $3.2 d$ の点をとって、なめらかにつなぎます（図1）。
    #zu([1], fig-k08a, [$a = 5 d$、$e = 0.6$ の軌道と4つの点。F は引力の中心、C は楕円の中心。赤い矢印は、(2) で求める3点の速度（長さの比は速さの比）。])
    #kotae[$b = 4 d$、$p = 3.2 d$。距離は順に $2 d$、$3.2 d$、$5 d$、$8 d$。楕円は図1。]

    #strong[(2)]　距離 $r$ での速さを $v$ とすると、エネルギーの保存は
    $ 1 / 2 m v^2 - (G M m) / r = -(G M m) / (2 a) $
    です。両辺に $2 \/ m$ をかけて $v^2$ について解き、$G M = a v_"c"^2$ を入れます。
    $ v^2 = G M (2 / r - 1 / a) = v_"c"^2 ((2 a) / r - 1) = v_"c"^2 ((10 d) / r - 1) $
    近点（$r = 2 d$）では $v^2 = 4 v_"c"^2$、短軸の端（$r = 5 d$）では $v^2 = v_"c"^2$、遠点（$r = 8 d$）では $v^2 = v_"c"^2 \/ 4$ です。速さは、順に $2 v_"c"$、$v_"c"$、$v_"c" \/ 2$ です。

    角運動量の大きさ $L$ には、F から「速度の矢印をのばした線」までの距離が要ります。近点と遠点では、速度は F からの向きと垂直なので、その距離は $r$ そのものです。短軸の端は、楕円のいちばん高い点なので、速度は長い軸と平行です。その線は、F から $b = 4 d$ だけ離れています。
    - 近点：$L = m times 2 v_"c" times 2 d = 4 m v_"c" d$
    - 短軸の端：$L = m times v_"c" times 4 d = 4 m v_"c" d$
    - 遠点：$L = m times (v_"c" \/ 2) times 8 d = 4 m v_"c" d$
    3つとも同じで、角運動量が保存されていることが確かめられました。
    #kotae[近点 $2 v_"c"$、短軸の端 $v_"c"$、遠点 $v_"c" \/ 2$。角運動量の大きさは、どこでも $4 m v_"c" d$。]

    #strong[(3)]　力学的エネルギー $E = -G M m \/ (2 a)$ は、長半径だけで決まります。半径 $a$ の円軌道は、長半径が $a$ で離心率が0の楕円とみなせるので、問題の楕円の軌道と、同じエネルギーをもちます。

    短軸の端では、F からの距離が $5 d$、つまりちょうど $a$ です。これは円軌道の半径と同じなので、ポテンシャルエネルギー $-G M m \/ a$ も同じです。エネルギーの和が同じで、ポテンシャルエネルギーも同じなら、残りの運動エネルギーも同じになります。だから、速さが等しくなります。違うのは、速度の向きだけです。
    #kotae[長半径が同じなので $E$ が等しく、短軸の端では $r = a$ なので $U$ も等しい。だから速さも等しい。]
  ]
  #verify(
    limit: [$e$ を0に近づけると、$b$ も $p$ も $a$ に近づき、C は F に重なります。4点の距離はすべて $a$、速さはすべて $v_"c"$ となり、円軌道に戻ります。],
    number: [(2) の角運動量は、$p = L^2 \/ (G M m^2)$ からも出せます。$G M = a v_"c"^2$ を使うと $L = m v_"c" sqrt(a p)$ です。$a p = 5 d times 3.2 d = 16 d^2$ なので、$L = 4 m v_"c" d$ で、一致します。],
  )
  #pitfall[
    - 短軸の端での角運動量を、$m times v_"c" times r = 5 m v_"c" d$ とする→速度が F からの向きと垂直でないところでは、$r$ ではなく、F から速度の線までの距離を使います。→近点の $4 m v_"c" d$ と合わないので、気づけます。
    - $phi = 90 degree$ の点を、短軸の端とする→$phi$ は、C からではなく F から見た角です。→$phi = 90 degree$ での高さは $3.2 d$ で、短半径 $4 d$ に足りません。
  ]
  #further[$v^2 = v_"c"^2 (2 a \/ r - 1)$ から、$r < a$ のところでは $v_"c"$ より速く、$r > a$ のところでは $v_"c"$ より遅いことがわかります。境目は、いつも短軸の両端です。$e$ がどんな値でも、短軸の端の F からの距離は $a$ だからです（$(a e)^2 + b^2 = a^2$）。]
]
