#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：軸を含む平面。円電流の断面（左 ⊙、右 ⊗）と、軸の上を上へ進み、右の大きな半円で戻る道（青）
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 1.9
  let R = 0.5
  line((0, -l - 0.45), (0, l + 0.45), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, l + 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((-R, 0), (R, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((0, -l), (0, l), stroke: (paint: c.blue, thickness: 1.3pt))
  arc((0, 0), start: 90deg, stop: -90deg, radius: l, anchor: "origin", stroke: (paint: c.blue, thickness: 1.3pt))
  arr((0, 0.75), (0, 1.15), color: c.blue, w: 1.3pt)
  arr((0, -1.15), (0, -0.75), color: c.blue, w: 1.3pt)
  arr((l * calc.cos(4deg), l * calc.sin(4deg)), (l * calc.cos(-4deg), l * calc.sin(-4deg)), color: c.blue, w: 1.3pt)
  // 断面の印
  circle((-R, 0), radius: 0.12, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle((-R, 0), radius: 0.034, fill: c.orange, stroke: none)
  circle((R, 0), radius: 0.12, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  line((R - 0.08, -0.08), (R + 0.08, 0.08), stroke: (paint: c.orange, thickness: 1pt))
  line((R - 0.08, 0.08), (R + 0.08, -0.08), stroke: (paint: c.orange, thickness: 1pt))
  content((R + 0.18, 0), anchor: "west", lab(fill: c.orange)[$I$])
  content((-0.12, l), anchor: "east", lab[$z = ell$])
  content((-0.12, -l), anchor: "east", lab[$z = -ell$])
  content((l * calc.cos(35deg) + 0.18, l * calc.sin(35deg) + 0.08), anchor: "west", lab(fill: c.blue)[半径 $ell$ の半円])
})

#solution([6], level: "kihon", title: [軸にそって足すと、いつも同じ], aim: [軸の上の磁場の積分を、ビオ-サバールの法則の結果とアンペールの法則の両方から出し、「長いソレノイドの中の磁場」を、決まった合計の分け方として理解すること。], fuda: "19-5, 19-7", back: [第5節の円電流とソレノイドの軸の上の磁場、第7節のアンペールの法則（積分の形）])[
  #plan[(1) は与えられた原始関数で計算できます。(2) では、半円の長さは $ell$ に比例して伸びますが、磁場はそれより速く弱まるので、半円に沿う線積分は消え、軸の上の積分だけが残ります。(4) では、2つの項が、ソレノイドの上下を入れかえた形なので、片方だけ計算して2倍します。]
  #solve[
    #strong[(1)]　定数を外に出し、原始関数を使います。
    $ integral_(-infinity)^infinity B_z dif z = (mu_0 I R^2) / 2 [z / (R^2 sqrt(R^2 + z^2))]_(-infinity)^infinity $
    $z -> plus.minus infinity$ で $z \/ sqrt(R^2 + z^2) -> plus.minus 1$ なので、角かっこの値は $2 \/ R^2$ です。$R^2$ が打ち消し合って
    $ integral_(-infinity)^infinity B_z dif z = (mu_0 I R^2) / 2 times 2 / R^2 = mu_0 I $
    となります。半径を大きくすると、中心の磁場は弱くなりますが、そのぶん、磁場のある範囲が軸にそって長くなります。
    #kotae[$integral_(-infinity)^infinity B_z dif z = mu_0 I$ で、$R$ が消えるので、半径によらない。]

    #strong[(2)]　閉じた道は、円電流の導線を1回だけ囲みます（図1）。軸を上へ進み、外側の半円で下へ戻る向きは、道が囲む導線の電流（図の $times.o$）と右手の関係にあるので、アンペールの法則から、1周の循環は $+mu_0 I$ です。

    循環は、軸の上の部分と半円の部分の和です。半円の上の磁場の大きさは $1 \/ ell^3$ に比例し、半円の長さは $pi ell$ なので、半円の部分の大きさは、大きくても $1 \/ ell^2$ に比例する程度です。$ell -> infinity$ でこれは0になり、軸の上の積分だけが残って、$mu_0 I$ に等しくなります。

    循環を決めるのは、囲む電流だけです。導線の輪の半径は、囲む電流に関係しないので、結果に $R$ が現れません。
    #kotae[道は導線を1回囲むので、循環は $mu_0 I$。半円の部分は $ell -> infinity$ で0になり、軸の上の積分が $mu_0 I$ になる。]
    #zu([1], fig-k06a, [軸を含む平面。軸の上を上へ進み、半径 $ell$ の半円で戻る道（青）は、円電流の導線（橙、右側の $times.o$）を1回だけ囲む。])

    #strong[(3)]　$N$ 回の巻き線を、$N$ 個の円電流とみます。磁場は重ね合わせられるので、積分も1つずつの積分の和です。中心が $z = z_k$ にずれた円電流でも、端から端まで積分すれば、ずらす前と同じ $mu_0 I$ です。半径が違っていても、(1) から同じ値です。したがって、合計は $mu_0 N I$ です。
    #kotae[1つの円電流の積分は、位置にも半径にもよらず $mu_0 I$。$N$ 個を重ね合わせると $mu_0 N I$。]

    #strong[(4)]　中の積分の2つの項は、$z$ を $L - z$ に置きかえると入れかわるので、同じ値です。$z \/ sqrt(R^2 + z^2)$ は $sqrt(R^2 + z^2)$ の導関数なので
    $ integral_0^L B_z dif z = (mu_0 n I) / 2 times 2 integral_0^L z / sqrt(R^2 + z^2) dif z = mu_0 n I (sqrt(R^2 + L^2) - R) $
    です。全体の $mu_0 N I = mu_0 n L I$ で割ると、割合は $(sqrt(R^2 + L^2) - R) \/ L$ です。

    $L = 4 R \/ 3$ では、$sqrt(R^2 + 16 R^2 \/ 9) = 5 R \/ 3$ なので
    $ (5 \/ 3 - 1) / (4 \/ 3) = 1 / 2 $
    で、ちょうど半分です。$L = 10 R$ では $(sqrt(101) - 1) \/ 10 = 0.905$ で、約 90% です。

    積分の全体は、いつも $mu_0 N I$ です。ソレノイドが長いほど、そのほとんどが中の長さ $L$ の部分に入ります。そのため、中の磁場の平均は $mu_0 N I \/ L$ に近づきます。端から離れたところでは磁場がほぼ一様なので、中の磁場そのものも $mu_0 N I \/ L = mu_0 n I$ に近くなります。
    #kotae[$L = 4 R \/ 3$ で $1 \/ 2$、$L = 10 R$ で約 90%。\ 決まった合計 $mu_0 N I$ のほとんどが長さ $L$ の中に入るので、中の磁場は $mu_0 N I \/ L$ に近い。]
  ]
  #verify(
    unit: [$B_z dif z$ の単位は T·m で、$mu_0 I$ の単位も $"N/A"^2 times "A" = "N/A" = "T" dot "m"$ です。],
    limit: [$L -> 0$ では、割合 $(sqrt(R^2 + L^2) - R) \/ L approx L \/ (2 R)$ は0に近づきます。巻き線が1か所に集まった円電流では、積分のすべてが外の部分です。],
    number: [$ell = 10 R$ とします。(1) の原始関数から、軸の上の $-ell$ から $ell$ までの積分は、$mu_0 I$ の $10 \/ sqrt(101) approx 0.995$ 倍です。半円の部分は、残りの約 0.5% しかありません。],
  )
  #pitfall[
    #slip([「半円は限りなく長くなるので、その線積分は無視できない」と考える], [道の長さは $ell$ に比例して伸びますが、磁場は $1 \/ ell^3$ で弱まるので、かけた値は0に近づきます。], [軸の上の積分を (1) で計算すると、ちょうど $mu_0 I$ です。半円の分が残るなら、循環の $mu_0 I$ と合わなくなります。])
    #slip([短いソレノイドでも、中の磁場の平均を $mu_0 N I \/ L$ とする], [それは、積分のすべてが中に入る場合の値です。], [$L = 4 R \/ 3$ では、中の積分は全体の半分なので、平均は $mu_0 N I \/ (2 L)$ です。2倍も違います。])
  ]
  #further[円電流の積分 $mu_0 I$ は、中心の磁場 $mu_0 I \/ (2 R)$ が、直径と同じ長さ $2 R$ だけ続いたときの値と同じです。広がった磁場を「中心の強さで、どれだけの長さ続くか」に置きかえるこの見方は、コイルを通る粒子の曲がり方を見積もるときに使えます。]
]
