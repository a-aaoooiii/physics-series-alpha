#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第39巻 第7節と確認問題7.1 は、くり返しの単位が壁1つ。ここは壁を1つおきに動かし、くり返しの単位が壁2つになった列で、行列を2つかけてトレースを求める。もとの帯のまんなかに新しいすき間が開く。

// 図1：等しい間隔 a の列（上）と、1つおきに動かして間隔が a+b、a−b になった列（下）。図では b = 0.25a と大きく描いた
#let fig-walls = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let a = 1.7
  let b = 0.42
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  for (oy, dd, ttl) in ((1.75, 0.0, [動かす前]), (0, b, [動かした後])) {
    line((-0.6, oy), (5 * a + 0.4, oy), stroke: st)
    for n in range(0, 6) {
      let x = n * a + if calc.odd(n) { dd } else { 0 }
      line((x, oy), (x, oy + 0.85), stroke: (paint: c.blue, thickness: 1.8pt))
    }
    content((-0.75, oy + 0.4), anchor: "east", lab(size: 8pt)[#ttl])
    let marks = if dd == 0 { ((0, a, [$a$]), (a, 2 * a, [$a$])) } else { ((0, a + b, [$a + b$]), (a + b, 2 * a, [$a - b$])) }
    for (x0, x1, t) in marks {
      line((x0 + 0.03, oy + 0.3), (x1 - 0.03, oy + 0.3), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
      content(((x0 + x1) / 2, oy + 0.34), anchor: "south", lab(size: 8pt)[#t])
    }
  }
  line((0, -0.18), (2 * a, -0.18), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((a, -0.24), anchor: "north", lab(size: 8pt, fill: c.orange)[くり返しの長さ $2 a$])
})

#problem([10], level: "hyojun", title: [壁を2つずつ寄せると、帯のまんなかが割れる], fuda: "39-7", time: [40分], types: ([長い計算], [作図]))[
  強さ $lambda$（$> 0$）のデルタ関数の壁が、等しい間隔 $a$ でどこまでも並んでいます。壁を1つおきに、同じ向きに少しだけ（$b$ だけ）動かすと、壁の間隔は $a + b$ と $a - b$ が交互になります（図1）。くり返しの長さは $2 a$ です。

  エネルギー $E = ℏ^2 k^2 \/ (2 m)$（$k > 0$）の定常状態を考えます。壁のすぐ右の区間の波を、その壁から測った位置 $x$ で $A ee^(ii k x) + B ee^(-ii k x)$ と書きます。長さ $s$ の区間を進み、その先の壁を越えると、係数の組は、次の行列をかけたものに変わります（$g = m lambda \/ (ℏ^2 k)$）。
  $ M(s) = mat((1 - ii g) ee^(ii k s), -ii g ee^(-ii k s); ii g ee^(ii k s), (1 + ii g) ee^(-ii k s)) $
  くり返し1つ分（長さ $D$）の行列のトレースを $op("tr")$ とすると、$2 cos K D = op("tr")$ となる実数 $K$ がある $E$ だけが、許容帯に入ります。壁を動かす前は $D = a$ で、$cos K a = F$、$F = cos k a + g sin k a$ です。これらは使ってかまいません。
  #zu([1], fig-walls, [壁の列。1つおきに右へ $b$ だけ動かすと、間隔が $a + b$ と $a - b$ の対になる（$b$ は大きく描いた）。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　壁を動かした後の列では、$cos 2 K a = 2 F^2 - 1 - 2 g^2 sin^2 k b$ であることを示しなさい。],
    [(2)　$b = 0$ なら、もとの帯に戻ることを確かめなさい。$b != 0$ のとき、もとの許容帯の中に、新しい禁制帯が開きます。それはどんなエネルギーですか。$F$ についての不等式で答え、もとの帯のどのあたりかも言いなさい。],
    [(3)　$g k a = 3$、$b = 0.05 a$ とします。もとの1番目の許容帯は $k a = 1.98$ から $pi$ まで、その上の禁制帯は $pi$ から4.35までです。$F = 0$ になるのは $k a = 2.46$ で、そこでは $g = 1.22$、$upright(d) F \/ upright(d)(k a) = -1.89$ です。新しい禁制帯の $k a$ の範囲と、エネルギーの幅を求めなさい。幅は $E_0 = ℏ^2 \/ (2 m a^2)$ を単位とし、もとの禁制帯の幅とくらべること。横軸を $K a$（0から $pi$）、縦軸を $E \/ E_0$ として、1番目の帯を、動かす前と後で描きなさい（動かした後は、同じ $cos 2 K a$ になる $K a$ のうち、動かす前の曲線に近いほうをとる）。],
    [(4)　1番目の帯の、下から半分の状態（$K a$ が0から $pi \/ 2$ まで）だけに、電子が入っているとします。壁を対にすると、電子の入っている状態のエネルギーは、上がりますか、下がりますか。同じ $K$ どうしをくらべて答えなさい。],
  )
]
