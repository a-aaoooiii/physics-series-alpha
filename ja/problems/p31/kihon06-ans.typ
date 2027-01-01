#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(cB′, E′) の平面の双曲線 (cB′)² − E′² = 16 の右の枝と、4つの点
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.5
  let sinh(t) = (calc.exp(t) - calc.exp(-t)) / 2
  let cosh(t) = (calc.exp(t) + calc.exp(-t)) / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.8 * k, 0), (10.2 * k, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -5.4 * k), (0, 8.8 * k), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.3 * k, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$c B'_z$])
  content((0, 8.9 * k), anchor: "south", lab(size: 8pt, fill: c.sub)[$E'_y$])
  for n in (-3, 3, 6) {
    line((-0.06, n * k), (0.06, n * k), stroke: st)
    content((-0.12, n * k), anchor: "east", lab(size: 8pt, fill: c.sub)[$#n$])
  }
  for n in (2, 6, 8) {
    line((n * k, -0.06), (n * k, 0.06), stroke: st)
    content((n * k, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#n$])
  }
  line((0, 0), (8.6 * k, 8.6 * k), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (5.3 * k, -5.3 * k), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(..range(71).map(i => { let t = -1.03 + 2.49 * i / 70; (4 * cosh(t) * k, 4 * sinh(t) * k) }), stroke: (paint: c.blue, thickness: 1.5pt))
  let dot(p) = circle((p.at(0) * k, p.at(1) * k), radius: 0.075, fill: c.orange, stroke: none)
  dot((5, 3)); dot((4, 0)); dot((8.5, 7.5)); dot((5, -3))
  content((5 * k + 0.14, 3 * k - 0.02), anchor: "west", lab(size: 8pt)[$(5, 3)$　$beta = 0$])
  content((4 * k + 0.14, 0.05), anchor: "south-west", lab(size: 8pt)[$(4, 0)$　$beta = 0.60$])
  content((8.5 * k + 0.14, 7.5 * k - 0.05), anchor: "west", lab(size: 8pt)[$(8.5, 7.5)$　$beta = -0.60$])
  content((5 * k + 0.14, -3 * k + 0.02), anchor: "west", lab(size: 8pt)[$(5, -3)$　$beta = 15 \/ 17$])
})

#solution([6], level: "kihon", title: [電場と磁場の「時空図」], aim: [横向きの電場と磁場の見え方が、できごとの座標と同じ双曲線で一度に見渡せることを使うこと。], fuda: "31-5, 29-5", back: [第31巻第5節の電磁場のローレンツ変換と不変量、第29巻第5節の時空図])[
  #plan[変換の式を $c B_z$ と $E_y$ で書き直すと、ローレンツ変換と同じ形になります。すると、時空図で学んだことが、そのまま使えます。慣性系を変えると、点は1本の双曲線の上を動き、$45 degree$ の線はこえません。]
  #solve[
    #strong[(1)]　$c B_z = 5.0 times 10^3$~V/m なので、$B_z = 5.0 times 10^3 \/ (3.0 times 10^8) approx 1.7 times 10^(-5)$~T です。変換の2つ目の式に $c$ をかけ、$V = beta c$ を使うと
    $ c B'_z = gamma (c B_z - beta E_y), quad E'_y = gamma (E_y - beta (c B_z)) $
    です。これは、ローレンツ変換 $c t' = gamma (c t - beta x)$、$x' = gamma (x - beta c t)$ で、$c t$ を $c B_z$ に、$x$ を $E_y$ に置きかえた式です。だから、$(c t)^2 - x^2$ に対応する量も、慣性系によりません。
    $ (c B_z)^2 - E_y^2 = 25 - 9 = 16 $
    #kotae[$B_z = 1.7 times 10^(-5)$~T。$c t$ に $c B_z$、$x$ に $E_y$ が対応する。\ 対応する量は $(c B_z)^2 - E_y^2 = 16$（単位は $10^6 space "V"^2\/"m"^2$）。]

    #strong[(2)]　点は、双曲線 $(c B'_z)^2 - E'_y^2 = 16$ の上にあります。$c B'_z = gamma (5 - 3 beta)$ はいつも正なので、右の枝だけです。$E'_y = gamma (3 - 5 beta)$ は、$beta$ を1に近づけると限りなく小さく（負で大きく）、$-1$ に近づけると限りなく大きくなるので、枝の全体を動きます。

    $beta = plus.minus 0.60$ では $gamma = 1.25$ なので
    $ beta = 0.60: quad & (1.25 times 3.2, 1.25 times 0) = (4.0, 0) \
      beta = -0.60: quad & (1.25 times 6.8, 1.25 times 6.0) = (8.5, 7.5) $
    です。枝は横軸と $(4, 0)$ で交わるので、電場が0の系があります（$beta = 0.60$ の系）。縦軸とは交わらないので、磁場が0の系はありません。

    電場が $-3.0$ になる条件は $gamma (3 - 5 beta) = -3$ です。両辺を2乗し、$gamma^2 = 1 \/ (1 - beta^2)$ を使うと
    $ (3 - 5 beta)^2 = 9 (1 - beta^2), quad "整理して" quad 34 beta^2 - 30 beta = 0 $
    です。$beta = 0$ はもとの $E_y = +3.0$ の点なので、答えは $beta = 30 \/ 34 = 15 \/ 17 approx 0.88$ です。このとき磁場は S と同じ $c B'_z = 5.0$ です。
    #zu([1], fig-k06, [場がとりうる点の全体（青）と、4つの慣性系での点。破線は $45 degree$ の線。])
    #kotae[双曲線 $(c B'_z)^2 - E'_y^2 = 16$ の右の枝（図1）。電場が0の系はあり、磁場が0の系はない。\ 電場が同じ大きさで逆向きになるのは $beta = 15 \/ 17 approx 0.88$。]

    #strong[(3)]　2つの成分の比をとると、$gamma$ が消えて
    $ E'_y / (c B'_z) = (3 - 5 beta) / (5 - 3 beta) $
    です。$beta$ を1に近づけると、$-2 \/ 2 = -1$ に近づきます。図1では、点が双曲線の下の端へ進み、$45 degree$ の線に限りなく近づくことにあたります。

    このとき S′ では、電場と磁場が垂直で、大きさの関係が $E' = c B'$ に近づきます。これは平面電磁波の特徴です。エネルギーの流れの向きは、$bold(E)' times bold(B)'$ の $x$ 成分 $E'_y B'_z$ の符号で決まります。比が $-1$ なので $E'_y B'_z < 0$ で、流れは $-x$ の向きです。S′ は $+x$ の向きに走っているので、この流れは正面から来ます。だから、正面から来る平面電磁波のように見えます。

    ただし、平面電磁波そのものにはなりません。平面電磁波では $(c B')^2 - E'^2 = 0$ ですが、この場では、どの系でも16のままです。場が大きくなるほど、この16が、場の2乗に比べて小さくなっていくのです。
    #kotae[$-1$ に近づく。$bold(E)' perp bold(B)'$ で大きさの関係が $E' = c B'$ に近づき、\ 流れが $-x$ の向き、つまり走っていく向きの正面から来るから。]
  ]
  #verify(
    number: [2つの成分を足したものと引いたものには、変換で別々に倍率がかかります。$D = sqrt((1 - beta) \/ (1 + beta))$ として
      $ c B'_z + E'_y = D (c B_z + E_y), quad c B'_z - E'_y = 1 / D (c B_z - E_y) $
      です。$beta = 15 \/ 17$ では $D = 1 \/ 4$ で、和は $8 \/ 4 = 2$、差は $2 times 4 = 8$ です。ここから $c B'_z = 5$、$E'_y = -3$ が出て、(2) と合います。],
    other: [$0.60 c$ で動く系から見て、さらに $0.60 c$ で動く系を考えます。図は横軸について対称なので、はじめの $0.60$ で $(5, 3)$ から $(4, 0)$ へ、次の $0.60$ で $(4, 0)$ から $(5, -3)$ へ移るはずです。速度の合成 $(0.60 + 0.60) \/ (1 + 0.36) = 1.20 \/ 1.36 = 15 \/ 17$ と、ぴったり合います。],
  )
  #pitfall[
    #slip([電場が逆向きになるのは $beta = 0.60 + 0.60 = 1.2$ の系だとする], [速さは、そのままは足せません。$c$ をこえる系もありません。], [$gamma = 1 \/ sqrt(1 - 1.44)$ が計算できません。答えの $15 \/ 17$ は、1より小さい値です。])
    #slip([右の枝が縦軸に近づくので、十分速く走れば磁場が消えると考える], [枝が近づくのは、縦軸ではなく $45 degree$ の線です。$beta$ を1に近づけると、磁場は小さくならず、限りなく大きくなります。], [どの系でも $(c B'_z)^2 = 16 + E'_y^2$ で、16以上です。$c B'_z$ は4より小さくなりません。])
  ]
  #further[運動に平行な成分 $E_x$、$B_x$ があっても、その値は変わりません。横向きの成分のほうが $gamma$ 倍くらいに大きくなるので、光に近い速さで通り抜けると、たいていの場は、正面から来る平面電磁波のように見えます。例外は、横向きの成分がない場と、同じ向きに進む平面電磁波です。前のほうは、走っても何も変わりません。後のほうは、横向きの成分どうしが打ち消しあい、追いかけるほど弱くなります。]
]
