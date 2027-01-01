#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：V(x)（A 0、B 4.5 eV、C 7.0 eV）と、E = 6.0 eV・8.0 eV の線
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.4
  let sy = 0.36
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.1 * sx, 0), (1.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-1.0 * sx, -0.1), (-1.0 * sx, 9.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.82 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（nm）])
  content((-1.0 * sx, 9.4 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー（eV）])
  for (v, t) in ((0, [0]), (1, [1.0])) {
    line((v * sx, 0), (v * sx, -0.07), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((4.5, [4.5]), (6, [6.0]), (7, [7.0]), (8, [8.0])) {
    line((-1.0 * sx, v * sy), (-1.0 * sx - 0.07, v * sy), stroke: st)
    content((-1.0 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((-1.0 * sx, 0), (0, 0), (0, 4.5 * sy), (1 * sx, 4.5 * sy), (1 * sx, 7 * sy), (1.7 * sx, 7 * sy), stroke: 1.6pt + c.ink)
  line((-1.0 * sx, 6 * sy), (1.7 * sx, 6 * sy), stroke: 1.2pt + c.blue)
  line((-1.0 * sx, 8 * sy), (1.7 * sx, 8 * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((1.74 * sx, 6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$E = 6.0$~eV])
  content((1.74 * sx, 8 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[8.0 eV])
  content((1.74 * sx, 7 * sy), anchor: "west", lab(size: 8pt)[$V(x)$])
  // 運動エネルギーの矢印（E = 6.0 eV）
  for (x, v, t) in ((-0.5, 0, [6.0]), (0.5, 4.5, [1.5])) {
    line((x * sx, v * sy + 0.04), (x * sx, 6 * sy - 0.04), stroke: 0.7pt + c.green, mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.35))
    content((x * sx + 0.1, (v + 6) / 2 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[#t eV])
  }
  for (x, t) in ((-0.5, [A]), (0.5, [B]), (1.35, [C])) { content((x * sx, 8.5 * sy), anchor: "south", lab(size: 9pt, t)) }
})

#solution([4], level: "kihon", title: [波の形から、ポテンシャルを読む], aim: [波長から運動エネルギーを、減り方から $V - E$ を読み、エネルギーがどこでも同じであることを使ってポテンシャルを決めること。], fuda: "38-4, 38-6", back: [第4節の一定のポテンシャルの中の波長と $kappa$、第6節の定常状態のエネルギー])[
  #plan[波長 $lambda$ がわかれば、運動量 $h \/ lambda$ がわかり、その場所の運動エネルギー $E - V$ が決まります。C では、減り方から $V - E$ が決まります。定常状態のエネルギー $E$ は、場所によらない1つの値です。だから、$V = 0$ とわかっている A で $E$ を決めれば、B と C の $V$ が順に出ます。]
  #solve[
    #strong[(1)]　運動エネルギーは、運動量 $p = h \/ lambda$ から
    $ E - V = p^2 / (2 m) = h^2 / (2 m) dot 1 / lambda^2 $
    です。A では $V = 0$、$lambda = 0.50$~nm なので、$E = 1.50 \/ 0.50^2 = 6.0$~eV です。

    B では $lambda = 1.0$~nm なので、運動エネルギーは $1.50 \/ 1.0^2 = 1.5$~eV です。エネルギー $E$ は A と同じ 6.0 eV なので、$V_"B" = 6.0 - 1.5 = 4.5$~eV です。波長が2倍だと、運動量は半分、運動エネルギーは4分の1になっています。
    #kotae[$E = 6.0$~eV、$V_"B" = 4.5$~eV。]

    #strong[(2)]　振動せずに減るのは、$E < V_"C"$ だからです。$phi$ が $ee^(-kappa x)$ のように減るとき、$abs(phi)^2$ は $ee^(-2 kappa x)$ のように減ります。$1 \/ ee$ になる距離は $1 \/ (2 kappa)$ なので
    $ kappa = 1 / (2 times 0.098 "nm") approx 5.1 space "nm"^(-1) $
    です。$kappa = sqrt(2 m (V_"C" - E)) \/ ℏ$ を2乗して、$V_"C" - E$ について解くと
    $ V_"C" - E = ℏ^2 / (2 m) kappa^2 = 0.0381 times 5.1^2 "eV" approx 1.0 "eV" $
    です。よって $V_"C" = 6.0 + 1.0 = 7.0$~eV です。
    #kotae[$kappa approx 5.1 space "nm"^(-1)$ で、$V_"C" = 7.0$~eV。]

    #strong[(3)]　グラフは図2のとおりです。$V$ は、0、4.5 eV、7.0 eV と、階段のように上がります。$E$ の線は、C だけで $V$ より下にあります。

    #zu([2], fig-k04a, [読みとった $V(x)$（黒）と、$E = 6.0$~eV の線（青）、8.0 eV の線（橙の破線）。緑の矢印は $E = 6.0$~eV のときの運動エネルギー。])

    エネルギーが 8.0 eV なら、運動エネルギーは、A で 8.0 eV、B で $8.0 - 4.5 = 3.5$~eV、C で $8.0 - 7.0 = 1.0$~eV です。$lambda = sqrt(1.50 \/ (E - V))$（nm、エネルギーは eV）に入れると、順に
    $ sqrt(1.5 / 8.0) = sqrt(3) / 4 approx 0.43, quad sqrt(1.5 / 3.5) = sqrt(3 / 7) approx 0.65, quad sqrt(1.5 / 1.0) approx 1.2 $
    となります（単位は nm）。C でも $E > V$ になったので、$phi$ は減らずに、波長 1.2 nm で振動します。古典的な粒子なら、はじめの電子は B と C の境目ではね返りますが、8.0 eV の電子は C へ入れます。
    #kotae[グラフは図2。波長は、A 0.43 nm、B 0.65 nm、C 1.2 nm。\ C では $E > V_"C"$ になるので、指数関数で減る形から、振動する波に変わる。]
  ]
  #verify(
    unit: [$h^2 \/ (2 m)$ の単位は eV·nm² なので、$lambda^2$（nm²）で割っても、$kappa^2$（$1 \/ "nm"^2$）をかけても、eV になります。],
    limit: [運動エネルギーが0に近づくと、波長は限りなく長くなります。$V - E$ が0に近づくと、$1 \/ (2 kappa)$ も限りなく長くなります。$E$ と $V$ が近い場所ほど、振動する側でも減る側でも、変わり方がゆっくりです。],
    number: [図2で、$V$ の線と $E$ の線の間隔は、A 6.0、B 1.5、C 1.0 eV です。A から B へ間隔が $1 \/ 4$ になると、波長は $sqrt(4) = 2$ 倍になります。図1の 0.50 nm と 1.0 nm に合っています。],
  )
  #pitfall[
    #slip([波長が2倍だから運動エネルギーは半分とし、$V_"B" = 3.0$~eV とする], [波長に反比例するのは運動量です。運動エネルギーは、波長の2乗に反比例します。], [運動エネルギー 3.0 eV の波長は $sqrt(1.5 \/ 3.0) approx 0.71$~nm で、図1の 1.0 nm と合いません。])
    #slip([$abs(phi)^2$ が $1 \/ ee$ になる距離を $1 \/ kappa$ として、$V_"C" approx 10$~eV とする], [2乗すると指数は $-2 kappa x$ です。$phi$ 自身が $1 \/ ee$ になる距離は、2倍の 0.196 nm です。], [$kappa approx 10.2 space "nm"^(-1)$、$V_"C" - E approx 4.0$~eV になります。図1の C で $phi$ が $1 \/ ee approx 0.37$ 倍になるのは、境目から 0.2 nm ほど先で、0.1 nm ではありません。])
  ]
  #further[図1では、波長だけでなく、振れ幅も A より B のほうが大きくなっています。運動エネルギーが小さく、ゆっくり動く場所ほど、粒子が見つかりやすいことの表れです。境目で $phi$ と $phi'$ がつながるように A と B の波を選ぶと、この形になります。]
]
