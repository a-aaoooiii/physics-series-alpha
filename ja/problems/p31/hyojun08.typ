#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の例題は、ばねの床の上の自由な正弦波だけ。ここは外から走る力を L に足し、力と一緒に進む形を求める。第2節 ステップ3の動く点電荷のポテンシャルと同じつぶれ方が、光の速さではなく弦の速さで起きることを見る。
// 図1：ばねの床に乗った弦と、走りながら押す力
#let fig-bed = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let f(x) = 0.75 + 0.42 * calc.exp(-calc.abs(x) / 0.9)
  // 床とばね
  line((-3.6, 0), (3.6, 0), stroke: 0.8pt + c.sub)
  for k in range(15) { line((-3.5 + 0.5 * k, 0), (-3.7 + 0.5 * k, -0.16), stroke: 0.4pt + c.sub) }
  for k in range(13) {
    let x = -3.3 + 0.55 * k
    let h = f(x)
    let pts = ((x, 0), (x, 0.12 * h))
    for i in range(6) { pts.push((x + if calc.rem(i, 2) == 0 { 0.08 } else { -0.08 }, h * (0.2 + 0.12 * i))) }
    pts.push((x, 0.9 * h))
    pts.push((x, h))
    line(..pts, stroke: 0.5pt + c.sub)
  }
  curve(x => (x, f(x)), -3.6, 0, n: 60, stroke: 1.5pt + c.blue)
  curve(x => (x, f(x)), 0, 3.6, n: 60, stroke: 1.5pt + c.blue)
  content((-3.65, 0.75), anchor: "east", lab(size: 8pt, fill: c.blue)[弦])
  // 力
  arr((0, 0.45), (0, 1.12), color: c.red, w: 1.4pt)
  content((0, 1.24), anchor: "south", lab(size: 8.5pt, fill: c.red)[$F_0$])
  arr((0.5, 1.42), (1.4, 1.42), color: c.orange, w: 1.1pt)
  content((1.48, 1.42), anchor: "west", lab(size: 8.5pt, fill: c.orange)[力の走る速さ $V$])
  arr((-2.4, 0.95), (-2.4, 1.5), color: c.sub, w: 0.6pt)
  content((-2.32, 1.32), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
})

#problem([8], level: "hyojun", title: [弦の上を走る力：弦の速さで縮む形], fuda: "31-2, 31-8, 10-8", time: [40分], types: ([作図], [説明]))[
  張力 $S$、線密度 $rho$ の長い弦が、ばねの床に乗っています（長さあたりのばねの定数は $kappa$）。弦を、一定の力 $F_0$ が、一定の速さ $V$ で $+x$ の向きに走りながら、横に押します（図1）。電車の屋根の装置が、上の電線を押しながら走るようすを、簡単にしたものです。弦のずれ $u(x, t)$ のラグランジアン密度は次のとおりです。
  $ cal(L) = 1 / 2 rho u_t^2 - 1 / 2 S u_x^2 - 1 / 2 kappa u^2 + F_0 delta(x - V t) u $
  $u_t$、$u_x$ は $u$ の偏微分です。ばねの床がないときの波の速さを、$v = sqrt(S \/ rho)$ とします。数値は、張力を $1.0 times 10^4$~N、線密度を $1.0$~kg/m、$kappa = 1.0 times 10^2$~N/m²、$F_0 = 100$~N とします。

  #zu([1], fig-bed, [ばねの床に乗った弦を、力 $F_0$ が押しながら走る（ずれは誇張している）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　運動方程式を求めなさい。また、$V = 0$ のときの、時間によらない弦の形を求めなさい。遠くでは $u -> 0$ とします。],
    [(2)　$0 < V < v$ のとき、力と一緒に進む弦の形 $u = U(x - V t)$ を求めなさい。答えは、$Gamma = 1 \/ sqrt(1 - V^2 \/ v^2)$ を使って書きなさい。また、力の点での高さと、高さが $1 \/ ee$ に下がるまでの距離を、$V = 0$ と $V = 80$~m/s について求め、2つの形を同じ図に描きなさい。],
    [(3)　$V > v$ のときは、遠くへ向かって小さくなる形の解がなく、弦に正弦波が立ちます。$V = 125$~m/s での波の波数と波長を求めなさい。波が残るのは、力の前ですか、後ろですか。ばねの床に乗った弦の波では $omega^2 = v^2 k^2 + kappa \/ rho$ です。],
    [(4)　速さ $V$ で $x$ 軸の上を動く点電荷 $q$ のポテンシャルは、軸からの距離を $s$ として、$phi = gamma q \/ (4 pi epsilon_0 sqrt(gamma^2 (x - V t)^2 + s^2))$ です（$gamma = 1 \/ sqrt(1 - V^2 \/ c^2)$）。(2) の結果と似ているのは、どこですか。それでも、弦の形が縮んだことを「時空が縮んだ」と言えないのは、なぜですか。],
  )
]
