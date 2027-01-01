#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：V = 2√q/(1+q)。横軸 q（0〜1）、縦軸 V（0〜1）。点は q = 1/100, 1/9, 1/4, 1
#let k6-V(q) = 2 * calc.sqrt(q) / (1 + q)
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.5
  let sy = 3.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$V$])
  for (q, t) in ((1 / 9, [$1 \/ 9$]), (1 / 4, [$1 \/ 4$]), (1, [$1$])) {
    line((q * sx, 0), (q * sx, k6-V(q) * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((q * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((0.2, [0.20]), (0.6, [0.60]), (0.8, [0.80]), (1, [1])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  // √q = w で動かすと、立ち上がりがなめらかに描ける
  curve(w => (w * w * sx, k6-V(w * w) * sy), 0, 1, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  for q in (0, 1 / 100, 1 / 9, 1 / 4, 1) { circle((q * sx, k6-V(q) * sy), radius: 0.06, fill: c.orange, stroke: none) }
  content((0.01 * sx + 0.18, 0.198 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$q = 1 \/ 100$])
})

#solution([6], level: "kihon", title: [100分の1の光が、明るさを2割変える], aim: [足されるのは強度ではなく電場であることから、弱い光でも縞がはっきり見える理由を説明し、縞から強度の比を逆算すること。], fuda: "24-4", back: [第4節の、2つの光を重ねた強度の式])[
  #plan[$cos Delta phi = plus.minus 1$ を入れると、最大と最小は $(sqrt(I_1) plus.minus sqrt(I_2))^2$ と、2乗の形にまとまります。$sqrt(I)$ は電場の振幅に比例するので、この問題は、どこでも「振幅の比」で考えると見通しがよくなります。(3) も、強度の比4を振幅の比2に直すところから始めます。]
  #solve[
    #strong[(1)]　$cos Delta phi = 1$ のとき、いちばん明るく
    $ I_"max" = I_1 + I_2 + 2 sqrt(I_1 I_2) = (sqrt(I_1) + sqrt(I_2))^2 $
    です。$cos Delta phi = -1$ のときは、同じように $I_"min" = (sqrt(I_1) - sqrt(I_2))^2$ です。$sqrt(I_2) = sqrt(I_1) \/ 10$ を入れると、次のようになります。
    $ I_"max" = (1 + 1 / 10)^2 I_1 = 1.21 I_1, quad I_"min" = (1 - 1 / 10)^2 I_1 = 0.81 I_1 $
    #kotae[明るいところは $1.21 I_1$、暗いところは $0.81 I_1$。]

    #strong[(2)]　(1) の途中の式から、$I_"max" - I_"min" = 4 sqrt(I_1 I_2)$、$I_"max" + I_"min" = 2 (I_1 + I_2)$ です。割ってから、分子と分母を $I_1$ で割ると
    $ V = (2 sqrt(I_1 I_2)) / (I_1 + I_2) = (2 sqrt(q)) / (1 + q) $
    です。値は、次のようになります。
    #align(center, table(columns: 6, align: center + horizon, inset: (x: 11pt, y: 5pt), stroke: 0.5pt + c.sub,
      [$q$], [0], [$1 \/ 100$], [$1 \/ 9$], [$1 \/ 4$], [1],
      [$sqrt(q)$], [0], [$1 \/ 10$], [$1 \/ 3$], [$1 \/ 2$], [1],
      [$V$], [0], [$0.2 \/ 1.01 approx 0.20$], [0.60], [0.80], [1],
    ))
    グラフは図1 です。$q$ が小さいところでは $V approx 2 sqrt(q)$ なので、原点の近くで急に立ち上がります。$q = 1$ の近くでは、ほとんど平らです。
    #kotae[$V = 2 sqrt(q) \/ (1 + q)$。値は順に 0、約 0.20、0.60、0.80、1。グラフは図1。]

    #zu([1], fig-k06, [縞のはっきりさ $V$ と、強度の比 $q = I_2 \/ I_1$。$q$ が0から少しふえただけで、$V$ は急に大きくなる。])

    #strong[(3)]　$I_"max" = 4 I_"min"$ の両辺の平方根をとると、$sqrt(I_1) + sqrt(I_2) = 2 (sqrt(I_1) - sqrt(I_2))$ です。$sqrt(I_1)$ と $sqrt(I_2)$ をそれぞれの辺に集めてから、両辺を2乗します。
    $ 3 sqrt(I_2) = sqrt(I_1), quad I_2 / I_1 = (1 / 3)^2 = 1 / 9 $
    #kotae[$I_2 \/ I_1 = 1 \/ 9$。]

    #strong[(4)]　重なるときに足されるのは、強度ではなく電場です。強度は電場の振幅の2乗に比例するので、強度が $1 \/ 100$ の光の振幅は、$1 \/ 10$ もあります。振幅が1から1.1や0.9に変わると、2乗した強度は約2割変わります。式で言うと、弱い光は、自分の強度 $I_1 \/ 100$ ではなく、かけ算の項 $2 sqrt(I_1 I_2) = 0.2 I_1$ を通して強度に現れます。

    縞をならすときは、$Delta phi$ を1周期ぶん平均します。$cos Delta phi$ の平均は0なので、平均の強度は $I_1 + I_2$ です。(1) では $1.01 I_1$ で、$1.21 I_1$ と $0.81 I_1$ のまん中になっています。干渉は、光を明るいところへ集めなおすだけで、全体のエネルギーを変えません。
    #kotae[足されるのは電場で、強度が $1 \/ 100$ でも振幅は $1 \/ 10$ あるから。$cos Delta phi$ の平均は0なので、ならすと $I_1 + I_2$（$= 1.01 I_1$）。]
  ]
  #verify(
    limit: [$I_2 = 0$ なら $V = 0$ で、縞はありません。$I_1 = I_2$ なら $V = 1$ で、暗いところの強度は0になります。],
    number: [(3) の答えを (2) の式で確かめます。$q = 1 \/ 9$ では $V = 0.60$ です。最大と最小の比が $4 : 1$ なら $V = (4 - 1) \/ (4 + 1) = 0.60$ で、合っています。],
  )
  #pitfall[
    #slip([重ねても、強度は $I_1 + I_2 = 1.01 I_1$ にしかならないとする], [1つの光源から分けた光は、位相の差が決まっているので、電場を足してから2乗します。], [これではどこでも同じ明るさになり、縞が見えることを説明できません。])
    #slip([(3) で、強度の比 $4 : 1$ をそのまま2つの光の強度の比とみて、$I_2 \/ I_1 = 1 \/ 4$ とする], [$4 : 1$ は、重ねたあとの、明るいところと暗いところの比です。], [$I_2 \/ I_1 = 1 \/ 4$ なら、最大と最小の比は $(1 + 1 \/ 2)^2 : (1 - 1 \/ 2)^2 = 9 : 1$ になります。])
  ]
  #further[とても弱い光を測るときに、わざと強い光と重ねることがあります。強い光の100万分の1の強度しかない光でも、重ねると、強い光の明るさを $2 sqrt(10^(-6)) = 2 times 10^(-3)$ の割合、つまり 0.2% だけ上下させます。弱い光を加えただけの変化（$10^(-6)$ の割合）より、ずっと大きな変化です。]
]
