#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：振動子の E_n の楕円（x/ℓ と pℓ/ℏ では円。半径 √(2n+1) = 1、1.73、2.24）
#let fig-circ = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: calc.sqrt(5) * s, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: calc.sqrt(3) * s, fill: white, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: 1 * s, fill: c.orange-l, stroke: (paint: c.blue, thickness: 1.2pt))
  line((-2.6 * s, 0), (3.0 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.07 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ ell$])
  line((0, -2.6 * s), (0, 2.7 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.77 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$p ell \/ ℏ$])
  for (r, t) in ((1, [$1$]), (calc.sqrt(3), [$sqrt(3)$]), (calc.sqrt(5), [$sqrt(5)$])) {
    content((r * s - 0.08, -0.1), anchor: "north-east", lab(size: 8pt)[#t])
  }
  content((-0.45 * s, 0.38 * s), anchor: "center", lab(size: 8pt, fill: c.orange)[$h \/ 2$])
  content((-0.95 * s, 0.98 * s), anchor: "center", lab(size: 8pt)[$h$])
  content((-1.41 * s, 1.41 * s), anchor: "center", lab(size: 8pt, fill: c.blue)[$h$])
  for (r, t) in ((1, [$n = 0$]), (calc.sqrt(3), [$n = 1$]), (calc.sqrt(5), [$n = 2$])) {
    let y = (if r < 1.1 { 1.0 } else if r < 2 { 1.6 } else { 2.2 }) * s
    let ang = if r < 1.1 { 50deg } else if r < 2 { 55deg } else { 60deg }
    line((r * calc.cos(ang) * s, r * calc.sin(ang) * s), (2.6 * s, y), stroke: (paint: c.sub, thickness: 0.4pt))
    content((2.67 * s, y), anchor: "west", lab(size: 8pt)[#t])
  }
})

// 図2：E < V0 の領域。(a) 有限井戸：長方形（|x| < a、|p| < p0）。(b) V字の谷：|p| < p0 √(1 − |x|/b)。p0 = √(2mV0)
#let fig-region = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = 1.25
  let W = 1.7
  for (ox, ttl, xl, kind) in ((0, [(a) 有限井戸], [$a$], 0), (6.2, [(b) V字の谷], [$b$], 1)) {
    if kind == 0 {
      rect((ox - W, -P), (ox + W, P), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
    } else {
      let up = range(0, 81).map(i => { let u = -1 + 2 * i / 80; (ox + u * W, P * calc.sqrt(calc.max(0, 1 - calc.abs(u)))) })
      let dn = range(0, 81).map(i => { let u = 1 - 2 * i / 80; (ox + u * W, -P * calc.sqrt(calc.max(0, 1 - calc.abs(u)))) })
      line(..up, ..dn, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
    }
    line((ox - W - 0.4, 0), (ox + W + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + W + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    line((ox, -P - 0.3), (ox, P + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 0.08, P + 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$p$])
    content((ox - 0.1, P + 0.04), anchor: "south-east", lab(size: 8pt)[$sqrt(2 m V_0)$])
    content((ox + W + 0.06, -0.08), anchor: "north-west", lab(size: 8pt)[#xl])
    content((ox - W - 0.06, -0.08), anchor: "north-east", lab(size: 8pt)[$-#xl$])
    content((ox, P + 0.85), anchor: "south", lab(size: 8.5pt)[#ttl])
  }
})

#solution([7], level: "hyojun", title: [束縛状態を、相空間の面積で数える], aim: [古典的な動ける範囲の面積から、量子力学の状態の数を見積もること。見積もりが使える条件を、正確な答えとの違いから言えること。], fuda: "39-3, 39-5, 39-6, 35-3", back: [第3節の束縛状態の数、第5節の準位、第6節の有限井戸の極限、第35巻第3節の相空間での状態数])[
  #plan[
    どの小問でも、することは同じです。「エネルギーが決めた値以下」という条件を $p$ について解き、$x$ ごとに $p$ のとれる幅を求めて、面積にします。

    面積を $h$ で割った数を、正確な状態の数とくらべます。面積が $h$ 増えるたびに状態が1つ増えるかどうかが、見るべき点です。
  ]
  #solve[
    #strong[(1)]　エネルギー $E_n$ の楕円は $p^2 \/ (2 m) + m omega^2 x^2 \/ 2 = E_n$ です。$p = 0$ とおくと $x$ の向きの半径が、$x = 0$ とおくと $p$ の向きの半径がわかります。それぞれ $sqrt(2 E_n \/ (m omega^2))$ と $sqrt(2 m E_n)$ です。楕円の面積は $pi$ ×（2つの半径の積）なので
    $ pi sqrt((2 E_n) / (m omega^2)) sqrt(2 m E_n) = (2 pi E_n) / omega = 2 pi (n + 1 / 2) ℏ = (n + 1 / 2) h $
    です。となりの楕円との差は、$n$ が1増える分で、どこでもちょうど $h$ です。

    図を描くために、楕円の式を $ℏ omega \/ 2$ で割ります。$ell^2 = ℏ \/ (m omega)$ を使うと
    $ ((p ell) / ℏ)^2 + (x / ell)^2 = 2 n + 1 $
    となり、半径 $sqrt(2 n + 1)$ の円になります。$n = 0$、1、2で、半径は1、$sqrt(3) approx 1.73$、$sqrt(5) approx 2.24$ です（図1）。いちばん内側の円の面積だけが $h \/ 2$ で、あとは $h$ ずつ増えます。
    #kotae[面積は $(n + 1 \/ 2) h$。となり合う楕円のあいだの面積は、いつも $h$。]

    #zu([1], fig-circ, [振動子の $n = 0$、1、2の等しいエネルギーの線。この軸では円になる。いちばん内側の面積は $h \/ 2$、となり合う線のあいだの面積は、どれも $h$。])

    #strong[(2)]　$E < V_0$ の粒子が古典的に動けるのは $abs(x) < a$ で、そこでは $V = 0$ なので $abs(p) < sqrt(2 m V_0)$ です。領域は長方形で（図2(a)）、面積は $2 a times 2 sqrt(2 m V_0) = 4 a sqrt(2 m V_0)$ です。$h = 2 pi ℏ$ で割ると
    $ (4 a sqrt(2 m V_0)) / (2 pi ℏ) = 2 / pi dot (sqrt(2 m V_0) a) / ℏ = (2 R) / pi $
    です。束縛状態の数を決めていた $2 R \/ pi$ は、相空間の面積を $h$ で割った数そのものでした。

    束縛状態の数は「$2 R \/ pi$ 以上の最小の整数」なので、$2 R \/ pi$ が整数をこえるたびに1つ増えます。つまり、面積が $h$ 増えるごとに、束縛状態が1つ増えます。正確な数は、面積÷$h$ より大きいか等しく、その差は1より小さくなります。
    #kotae[面積は $4 a sqrt(2 m V_0)$、$h$ で割ると $2 R \/ pi$。面積が $h$ 増えるごとに1つ増える。]

    #zu([2], fig-region, [エネルギーが $V_0$ より低い領域（色をつけた部分）。縦の端は、どちらも $plus.minus sqrt(2 m V_0)$。(a) 有限井戸では長方形。(b) V字の谷では、中心から離れるほど、とれる運動量がせまくなる。])

    #strong[(3)]　$p^2 \/ (2 m) + V_0 abs(x) \/ b < V_0$ を $p$ について解くと、$abs(p) < sqrt(2 m V_0) sqrt(1 - abs(x) \/ b)$ です（図2(b)）。面積は、$x > 0$、$p > 0$ の部分の4倍です。$u = 1 - x \/ b$ と置きかえると、$dif x = -b dif u$ で、$x$ が0から $b$ まで動くとき $u$ は1から0まで動くので
    $ 4 sqrt(2 m V_0) integral_0^b sqrt(1 - x / b) dif x = 4 sqrt(2 m V_0) b integral_0^1 sqrt(u) dif u = 8 / 3 b sqrt(2 m V_0) $
    です。電子では $sqrt(2 m V_0) \/ ℏ = sqrt(3.81 \/ 0.0381) = 10 space "nm"^(-1)$ なので、$b sqrt(2 m V_0) \/ ℏ = 15$ です。$h$ で割ると
    $ 8 / 3 dot (b sqrt(2 m V_0)) / (2 pi ℏ) = 8 / 3 times 15 / (2 pi) = 20 / pi approx 6.4 $
    で、束縛状態はおよそ6個か7個と見積もれます。
    #kotae[面積は $(8 \/ 3) b sqrt(2 m V_0)$。$h$ で割ると約6.4で、束縛状態は6個か7個ほど。]

    #strong[(4)]　(3) の見積もり6.4は、正確な数7と1も違いません。方程式を1度も解かずに、ここまでわかりました。

    デルタ関数では、$V_0 = alpha \/ (2 a)$ なので、$R^2 = 2 m V_0 a^2 \/ ℏ^2 = m alpha a \/ ℏ^2$ です。$a -> 0$ で $R -> 0$ となり、面積÷$h$ の $2 R \/ pi$ も0に近づきます。面積で数えると「束縛状態はない」になりますが、本当は1つあります。

    面積で数えた値と正確な数の差は、(2) でも (3) でも1より小さい程度です。面積が $h$ の何倍もあれば、1つ足りないかどうかは、割合としては小さな違いです。面積が $h$ と同じくらいか、それより小さいときは、その「1つの違い」が答えのすべてになってしまいます。だから、この数え方は、領域に $h$ がたくさん入るときに信じてよい見積もりです。
    #kotae[面積は0に近づくのに、束縛状態は1つある。信じてよいのは、面積が $h$ よりずっと大きく、状態がたくさんあるとき。]
  ]
  #verify(
    unit: [$x$ と $p$ の積は m × kg·m/s = J·s で、$h$ と同じ単位です。面積を $h$ で割った値は、単位のない数になります。],
    limit: [有限井戸で $V_0 -> infinity$ とすると、面積も束縛状態の数も限りなく増えます。差は1より小さいままなので、数の比は1に近づきます。],
    number: [$R = 4$ の有限井戸では、面積÷$h$ は $8 \/ pi approx 2.5$ で、束縛状態は3つです。$R = 40$ なら約25.5と26で、比は1に近くなります。],
  )
  #pitfall[
    #slip([$p > 0$ の側だけを数えて、面積を半分にする], [相空間には、右へ動く状態（$p > 0$）と左へ動く状態（$p < 0$）の両方があります。], [(2) で $R \/ pi$ になり、$R = 4$ では1.3です。束縛状態が3つあることと、1より大きく食いちがいます。])
    #slip([区画の大きさを、$h$ ではなく $ℏ$ にする], [状態1つ当たりの面積は、$h = 2 pi ℏ$ です。], [(1) の、となり合う楕円のあいだの面積が $2 pi$ 個分になり、状態が1つずつ増えることと合いません。(3) では40個になってしまいます。])
  ]
  #further[
    無限井戸で、エネルギーが $E_n$ 以下の領域の面積を計算すると、$(n + 1 \/ 2) h$ ではなく、ちょうど $n h$（$n = 1, 2, dots$）です。端が限りなく高い壁か、しみ出せる坂かで、$1 \/ 2$ の部分が変わります。面積から準位そのものを求める方法は、第43巻第10節「WKB近似の応用」で扱います。
  ]
]
