#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は Δφ = 0, π/4, …, 2π のところの偏光（+z の側から見た電場の先端の動き。横が x、縦が y）。
// 下は強度：偏光板なし（灰）2、+45° の偏光板（青）1 + cosΔφ、−45° の偏光板（橙の破線）1 − cosΔφ
#let fig-pol = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = 1.22
  let r = 0.36
  let y0 = 3.15
  for k in range(9) {
    let dl = k * calc.pi / 4
    let cx = k * st
    let P(t) = (cx + r * calc.cos(t), y0 + r * calc.cos(t - dl))
    line((cx - 0.48, y0), (cx + 0.48, y0), stroke: (paint: c.line, thickness: 0.5pt))
    line((cx, y0 - 0.48), (cx, y0 + 0.48), stroke: (paint: c.line, thickness: 0.5pt))
    if calc.rem(k, 4) == 0 {
      let s = if k == 4 { -1 } else { 1 }
      line((cx - r, y0 - s * r), (cx + r, y0 + s * r), stroke: (paint: c.green, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.4))
    } else {
      curve(P, 0, 2 * calc.pi, n: 60, stroke: (paint: c.green, thickness: 1.2pt))
      // 回る向きの矢印（曲がりがゆるいところに置く）
      let t0 = if k > 2 and k < 6 { dl / 2 } else { dl / 2 + calc.pi / 2 }
      for t in (t0, t0 + calc.pi) {
        arr(P(t - 0.12), P(t + 0.12), color: c.green, w: 1.2pt, s: 0.42)
      }
    }
  }
  content((-0.62, y0), anchor: "east", lab(size: 8pt, fill: c.green)[偏光])
  // 強度のグラフ
  let sy = 0.95
  let W = 8 * st
  line((-0.15, 0), (W + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.42), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Delta phi$])
  content((-0.1, 2.4), anchor: "east", lab(size: 8pt, fill: c.sub)[強度])
  for (k, t) in ((0, [$0$]), (2, [$pi \/ 2$]), (4, [$pi$]), (6, [$3 pi \/ 2$]), (8, [$2 pi$])) {
    line((k * st, -0.06), (k * st, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * st, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((1, [$I_0$]), (2, [$2 I_0$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, 2 * sy), (W, 2 * sy), stroke: (paint: c.sub, thickness: 1.4pt))
  curve(t => (t * W, sy * (1 + calc.cos(2 * calc.pi * t))), 0, 1, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(t => (t * W, sy * (1 - calc.cos(2 * calc.pi * t))), 0, 1, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((1.62 * st, 2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[偏光板なし])
  content((0.32 * st, 1.4 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$+45 degree$])
  content((3.02 * st, 1.36 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-45 degree$])
})

#solution([4], level: "hyojun", title: [偏光板で縞を消し、また出す], aim: [垂直な偏光の光を重ねると、強度ではなく偏光に位相の差が現れること。偏光板が、それを明暗に直すことを計算で確かめること。], fuda: "24-4, 23-3", back: [第4節の2つの光の強度、第23巻第3節の偏光と複素振幅])[
  #plan[
    電場を $x$ 成分と $y$ 成分に分けて、複素振幅のベクトルで書きます。強度は、2つの成分の大きさの2乗の和なので、成分どうしの位相の差は出てきません。位相の差は、電場の先端が描く形、つまり偏光に残っています。偏光板は、2つの成分を1つの向きに写して足し合わせる道具です。同じ向きにそろえば、位相の差が強度に現れます。
  ]
  #solve[
    #strong[(1)]　当てる光の電場は $x$ 軸と $45 degree$ をなすので、$x$ 成分と $y$ 成分は、同じ大きさ、同じ位相です。$upright(S)_1$ のうしろには $x$ 成分だけが、$upright(S)_2$ のうしろには $y$ 成分だけが残ります。点 P での複素振幅は、共通の振幅を $a$（正の実数）として
    $ tilde(bold(E))_1 = a (1, 0, 0), quad tilde(bold(E))_2 = a (0, ee^(ii Delta phi), 0) $
    です。時間の約束は $ee^(-ii omega t)$ なので、位相の遅れ $Delta phi$ は $ee^(ii Delta phi)$ をかけることにあたります。

    強度は $abs(tilde(bold(E)))^2$ に比例し、一方だけのときの $a^2$ が $I_0$ にあたります。重ねると、2つの電場は垂直なので、かけ合わせた項は0で
    $ abs(tilde(bold(E))_1 + tilde(bold(E))_2)^2 = a^2 (abs(1)^2 + abs(ee^(ii Delta phi))^2) = 2 a^2 $
    です。$Delta phi$ が残らないので、強度はどこでも $2 I_0$ です。
    #kotae[2つの電場が垂直なので、干渉の項が0になり、強度は $Delta phi$ によらず $2 I_0$。]

    #strong[(2)]　(1) の2つを足すと、複素振幅は $a (1, ee^(ii Delta phi), 0)$ です。実際の電場にもどすと
    $ E_x = a cos omega t, quad E_y = a cos(omega t - Delta phi) $
    です（点 P での位相の基準を、$upright(S)_1$ からの光にとりました）。$Delta phi$ は、$y$ 成分が $x$ 成分より遅れている位相です。

    - $Delta phi = 0$：2つの成分がいっしょに増え、いっしょに減ります。$x$ 軸から $+45 degree$ の直線偏光です。
    - $Delta phi = pi \/ 2$：$E_y = a sin omega t$ なので、先端は半径 $a$ の円を、$x$ から $y$ へ向かって回ります。円偏光で、回る向きは、進む向き（$+z$）に右ねじが進む向きです。
    - $Delta phi = pi$：$E_y = -a cos omega t$ なので、$-45 degree$ の直線偏光です。
    - $Delta phi = 3 pi \/ 2$：$E_y = -a sin omega t$ なので、$Delta phi = pi \/ 2$ のときと逆向きに回る円偏光です。

    あいだの場所では、楕円偏光になります。$Delta phi$ が $2 pi$ 進むと、もとの $+45 degree$ の直線偏光にもどります（図2の上の段）。明るさは同じでも、縞の1間隔ごとに、偏光が同じ順でくり返しているのです。
    #kotae[順に、$+45 degree$ の直線偏光、右ねじが $+z$ へ進む向きに回る円偏光、$-45 degree$ の直線偏光、逆向きに回る円偏光。あいだは楕円偏光（図2）。]

    #strong[(3)]　透過軸の向きの単位ベクトルは $hat(bold(p)) = (1, 1, 0) \/ sqrt(2)$ です。偏光板を通る電場の振幅は、電場の $hat(bold(p))$ の向きの成分で
    $ hat(bold(p)) dot a (1, ee^(ii Delta phi), 0) = a / sqrt(2) (1 + ee^(ii Delta phi)) $
    です。$x$ の向きと $y$ の向きに分かれていた2つの光が、同じ向きの成分になって足されました。大きさの2乗をとると
    $ a^2 / 2 abs(1 + ee^(ii Delta phi))^2 = a^2 / 2 (1 + 1 + 2 cos Delta phi) = a^2 (1 + cos Delta phi) $
    なので、強度は $I_0 (1 + cos Delta phi)$ です。最大 $2 I_0$、最小 0 の縞がもどります。

    反対のほうへ $45 degree$ 傾けると、単位ベクトルは $(1, -1, 0) \/ sqrt(2)$ で、$ee^(ii Delta phi)$ の前の符号だけが変わります。強度は $I_0 (1 - cos Delta phi)$ で、明るいところと暗いところが入れかわった縞です。2つを足すと
    $ I_0 (1 + cos Delta phi) + I_0 (1 - cos Delta phi) = 2 I_0 $
    で、偏光板がないときの強度にもどります。縞のない明るさの中に、互いに入れかわった2つの縞が重なっていた、と言えます。
    #kotae[$I_0 (1 + cos Delta phi)$ の縞がもどる。反対の $45 degree$ では $I_0 (1 - cos Delta phi)$ で、明暗が逆になる。和は $2 I_0$。]

    #strong[(4)]　自然光は、偏光がでたらめに変わる光です。$x$ 成分と $y$ 成分の強さは平均すると同じなので、一方のスリットだけを開けたときの強度は、前と同じ $I_0$ です。けれども、2つの成分の位相の差は、短い時間ごとにでたらめに変わります。$upright(S)_1$ を通るのは $x$ 成分、$upright(S)_2$ を通るのは $y$ 成分なので、点 P での位相の差は、道のりの差による $Delta phi$ に、でたらめな $chi$ を加えた $Delta phi + chi$ です。

    ある瞬間だけを見れば、(3) と同じく $1 + cos(Delta phi + chi)$ に比例する縞があります。けれども $chi$ が変わるたびに、縞は横にずれます。目に見えるのは長い時間の平均で、$cos(Delta phi + chi)$ の平均は、どの場所でも0です。強度は、どこでも $I_0$ になります。
    #kotae[見えない。自然光の $x$ 成分と $y$ 成分の位相の差がでたらめに変わるので、縞がならされて、どこでも $I_0$ になる。]
  ]
  #zu([2], fig-pol, [上：$Delta phi$ が $pi \/ 4$ ずつ変わるところの偏光。光が向かってくる側から見た、電場の先端の動き（右が $x$、上が $y$）。下：スクリーンの強度。偏光板がなければ一様（灰）で、透過軸 $+45 degree$（青の実線）と $-45 degree$（橙の破線）の偏光板を置くと、互いに明暗が逆の縞になる。])
  #verify(
    limit: [$Delta phi = 0$ では、光は $+45 degree$ の直線偏光です。$+45 degree$ の偏光板はすべて通すので $2 I_0$、$-45 degree$ の偏光板はまったく通さないので0で、(3) の2つの式と合います。],
    number: [$Delta phi = pi \/ 2$ では、(3) の式はどちらも $I_0$ です。円偏光は、偏光板の向きによらず、強度が半分になって通るので、$2 I_0$ の半分の $I_0$ と合います。],
    other: [$cos Delta phi$ の平均は0なので、(3) の縞をならすと $I_0$ です。偏光板の前の $2 I_0$ のちょうど半分で、残りの半分は偏光板に吸収されています。],
  )
  #pitfall[
    #slip([「垂直な偏光の光は干渉しない」から、あとで偏光板を置いても縞は出ないと答える], [出ないのは、2つの電場が垂直なままのときです。偏光板を通ると、どちらも同じ向きの成分になります。], [$Delta phi = pi$ のところは、(2) から $-45 degree$ の直線偏光で、$+45 degree$ の偏光板を通れません。そこは暗くなるはずです。])
    #slip([偏光板のあとの縞を、偏光板のない2つのスリットと同じ $4 I_0 cos^2 (Delta phi \/ 2)$ とする], [偏光板は、それぞれの光の振幅を $1 \/ sqrt(2)$ 倍にします。], [縞をならした値が $2 I_0$ になり、偏光板の前と同じです。何も吸収されないことになってしまいます。正しい最大は $4 I_0$ でなく $2 I_0$ です。])
  ]
  #further[
    自然光でも、スリットの前に透過軸 $+45 degree$ の偏光板をもう1枚置けば、縞がもどります。その偏光板を通った光では、$x$ 成分と $y$ 成分が、いつも同じ位相で変わるからです。縞を見るには、重ねる前に位相の関係が決まっていることと、重ねるときに向きがそろっていることの、両方が要ります。
  ]
]
