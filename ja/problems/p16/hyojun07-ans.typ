#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 密度 n（縦は Q/(4πDℓ) を1とする）。こわれるとき（青）とこわれないとき（橙の破線）。(b) 半径 r の球面を出ていく割合
#let fig-n = {
  let sx = 1.15
  let axes(ym, sy, yl, yt) = {
    import cetz.draw: *
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-0.1, 0), (4.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.1), (0, ym * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4.3 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r \/ ell$])
    content((0, ym * sy + 0.41), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
    for k in (1, 2, 3, 4) {
      line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
      content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    for (k, tx) in yt {
      line((-0.05, k * sy), (0.05, k * sy), stroke: st)
      content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
    }
  }
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let sy = 0.9
      axes(3, sy, [密度 $n$], ((1, [$1$]), (2, [$2$]), (3, [$3$])))
      curve(x => (x * sx, calc.exp(-x) / x * sy), 0.264, 4.1, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
      curve(x => (x * sx, 1 / x * sy), 0.333, 4.1, n: 120, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
      for (k, col, d, tx) in ((2.7, c.orange, "dashed", [こわれないとき]), (2.2, c.blue, "solid", [こわれるとき])) {
        line((1.5 * sx, k * sy), (2.0 * sx, k * sy), stroke: (paint: col, thickness: 1.4pt, dash: d))
        content((2.1 * sx, k * sy), anchor: "west", lab(fill: col, tx))
      }
    }),
    cetz.canvas(length: 1cm, {
      import cetz.draw: *
      let sy = 2.5
      axes(1, sy, [球面を出ていく割合], ((0.5, [$0.5$]), (1, [$1$])))
      curve(x => (x * sx, (1 + x) * calc.exp(-x) * sy), 0, 4.1, n: 90, stroke: (paint: c.blue, thickness: 1.4pt))
      line((sx, 0), (sx, 2 * calc.exp(-1) * sy), (0, 2 * calc.exp(-1) * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
      circle((sx, 2 * calc.exp(-1) * sy), radius: 0.055, fill: c.blue, stroke: none)
      content((sx + 0.1, 2 * calc.exp(-1) * sy + 0.03), anchor: "south-west", lab(fill: c.blue)[74%])
    }),
    [(a)], [(b)],
  )
}

#solution([7], level: "hyojun", title: [広がりながら消えていく物質], aim: [ラプラシアンの入った方程式を、保存の考えから立てること。球対称なラプラシアンを、$chi = r n$ の置きかえで1次元の式に直して解くこと。点の湧き出しの強さを、小さな球面の流束から決めること。], fuda: "16-6, 15-9", back: [第6節の球座標のラプラシアン、第15巻第9節の流れの密度と連続の式、第15巻第7節の点の湧き出しの流束])[
  #plan[
    時間によらない状態では、どの小さな領域でも、流れて入ってくる数と、こわれてなくなる数がつり合います。発散が「正味に出ていく数」なので、これがそのまま方程式になります。

    球座標のラプラシアンは、$r n$ を考えると2階の微分1つにまとまります。解には定数が2つ出ます。1つは遠くで0になる条件から、もう1つは、原点を囲む小さな球面から1秒に $Q$ 個出ていく条件から決まります。
  ]
  #solve[
    #strong[(1)]　原点を含まない、体積 $Delta V$ の小さな領域を考えます。領域の面から正味に出ていく分子は、1秒あたり $(op("div") bold(j)) Delta V$ 個です。領域の中でこわれる分子は、1秒あたり $(n \/ tau) Delta V$ 個です。

    $n$ が時間によらないので、領域の中の分子の数は変わりません。ここには分子を出すものがないので、出ていく数とこわれる数の和は0です。
    $ op("div") bold(j) + n / tau = 0 $
    $bold(j) = -D nabla n$ で、$D$ は定数なので、$op("div") bold(j) = -D op("div") (nabla n) = -D nabla^2 n$ です。これを入れると、$D nabla^2 n = n \/ tau$ になります。
    #kotae[小さな領域で「流れて出る数」＋「こわれる数」$= 0$ とおくと、$-D nabla^2 n + n \/ tau = 0$。]

    #strong[(2)]　$n$ は $r$ だけの関数なので、球座標のラプラシアンは $r$ の項だけです。$n = chi \/ r$ を入れて、内側から計算します（′ は $r$ での微分）。
    $ r^2 n' = r^2 (chi' / r - chi / r^2) = r chi' - chi $
    もう1回微分すると、$(r chi' - chi)' = chi' + r chi'' - chi' = r chi''$ です。$r^2$ で割って、ラプラシアンは
    $ nabla^2 n = 1 / r^2 (r^2 n')' = chi'' / r $
    です。$D nabla^2 n = n \/ tau$ に入れ、両辺に $r \/ D$ をかけると、$chi$ の方程式になります。
    $ chi'' = chi / (D tau) = chi / ell^2 $

    2回微分すると $1 \/ ell^2$ 倍になる関数は $ee^(r \/ ell)$ と $ee^(-r \/ ell)$ で、一般の解は $chi = A ee^(r \/ ell) + B ee^(-r \/ ell)$ です（$A$、$B$ は定数）。$ee^(r \/ ell) \/ r$ は遠くで限りなく大きくなるので、$n$ が0に近づくためには $A = 0$ です。
    $ n = B / r ee^(-r \/ ell) $

    $B$ は、細胞が出す数から決めます。半径 $r$ の球面を通り抜ける数 $N(r)$ は、流れの密度の $r$ 成分 $-D n'$ に、球面の面積をかけたものです。
    $ N(r) = 4 pi r^2 times D B (1 / r^2 + 1 / (ell r)) ee^(-r \/ ell) = 4 pi D B (1 + r / ell) ee^(-r \/ ell) $
    球面を小さくすると、中でこわれる分子は限りなく少なくなるので、$N$ は $Q$ に近づくはずです。$r -> 0$ で $N -> 4 pi D B$ なので、$B = Q \/ (4 pi D)$ です。
    #kotae[$chi'' = chi \/ ell^2$、$n = Q ee^(-r \/ ell) \/ (4 pi D r)$。]

    #strong[(3)]　(2) の $N(r)$ に $B$ を入れます。
    $ N(r) = Q (1 + r / ell) ee^(-r \/ ell) $
    水全体でこわれる数は、$n \/ tau$ を空間全体で積分したものです。半径 $r$、厚さ $dif r$ の球殻の体積は $4 pi r^2 dif r$ なので
    $ integral_0^infinity n / tau 4 pi r^2 dif r = Q / (D tau) integral_0^infinity r ee^(-r \/ ell) dif r = Q / ell^2 integral_0^infinity r ee^(-r \/ ell) dif r $
    です。残った積分は、部分積分で求めます。
    $ integral_0^infinity r ee^(-r \/ ell) dif r = [-ell r ee^(-r \/ ell)]_0^infinity + ell integral_0^infinity ee^(-r \/ ell) dif r = 0 + ell^2 $
    したがって、こわれる数は1秒あたり $Q$ 個です。細胞が出した分子は、水のどこかで、すべてこわれます。
    #kotae[$N(r) = Q (1 + r \/ ell) ee^(-r \/ ell)$。水全体でこわれる数は、1秒あたり $Q$ 個。]

    #strong[(4)]　$D tau$ は $1.0 times 10^(-8)$~m² です。平方根をとると、$ell = 1.0 times 10^(-4)$~m、つまり 0.10 mm です。密度の比は、(2) の式の $r$ に $2 ell$ と $ell$ を入れて求めます。
    $ (n(2 ell)) / (n(ell)) = (ee^(-2) \/ 2) / (ee^(-1)) = 1 / (2 ee) approx 0.18 $
    差し引きで $r = ell$ の球面の外へ出ていく割合は、次のとおりです。
    $ (N(ell)) / Q = 2 / ee approx 0.74 $
    球面を外へ出て、また戻る分子もあります。それを差し引いた 74% は、最後に $r = ell$ より外でこわれる分子の割合です。
    #kotae[$ell = 1.0 times 10^(-4)$~m（0.10 mm）。密度は約0.18倍。割合は約74%。]

    #zu([1], fig-n, [(a) 分子の密度。縦軸は $Q \/ (4 pi D ell)$ を1とした。(b) 細胞が出した分子のうち、差し引きで半径 $r$ の球面の外へ出ていく割合。])

    #strong[(5)]　はじめの届く距離を $r_1$、$Q$ を10倍にしたときの届く距離を $r_2$ とします。どちらの場合も、密度は同じ値 $n_"c"$ です。
    $ Q / (4 pi D r_1) ee^(-r_1 \/ ell) = (10 Q) / (4 pi D r_2) ee^(-r_2 \/ ell) $
    整理すると、指数関数が片方にまとまります。
    $ ee^((r_2 - r_1) \/ ell) = 10 r_1 / r_2 $
    $n$ は $r$ とともに減るので、同じ密度に下がるまでの距離は、$Q$ が大きいほうが長く、$r_2 > r_1$ です。したがって右辺は10より小さく、両辺の対数をとると、次のようになります。
    $ r_2 - r_1 < ell ln 10 = 2.3 ell $
    (4) の値では、のびは 0.23 mm までです。$Q$ を100倍、1000倍にしても、同じ計算から、のびは $4.6 ell$、$6.9 ell$ までにとどまります。

    分子がこわれないときは、$N$ がどの球面でも $Q$ なので、$n = Q \/ (4 pi D r)$ です。同じ密度になる距離は $Q$ に比例し、$Q$ を10倍にすると10倍になります。
    #kotae[$ee^((r_2 - r_1) \/ ell) = 10 r_1 \/ r_2 < 10$ から $r_2 - r_1 < 2.3 ell$。こわれないときは10倍。]
  ]
  #verify(
    unit: [$D tau$ は m²/s × s = m² なので、$ell$ は長さです。$Q \/ (D r)$ は（1/s）÷（m²/s × m）で 1/m³ となり、1 m³ あたりの数と合います。],
    limit: [分子がこわれにくい（$tau -> infinity$）とき、$ell$ は限りなく大きくなり、$n$ は $Q \/ (4 pi D r)$ に、$N(r)$ はどの $r$ でも $Q$ に近づきます。原点に集まった湧き出しの、逆2乗の流れと合います。],
    other: [(3) の2つの式は、別々に計算しましたが、つながっているはずです。半径 $r$ と $r + dif r$ の球面のあいだでこわれる数は、$N$ の減った分です。$N$ を微分すると $-Q (r \/ ell^2) ee^(-r \/ ell)$ で、球殻でこわれる数 $(n \/ tau) 4 pi r^2$ の符号を変えたものと一致します。],
  )
  #pitfall[
    #slip([(2) で、ラプラシアンを $n''$ だけとし、$n = B ee^(-r \/ ell)$ とする], [球座標では、球面が外ほど広がる効果の項 $(2 \/ r) n'$ が加わります。], [この $n$ では、小さな球面を通り抜ける数が $4 pi r^2 D B ee^(-r \/ ell) \/ ell$ となり、$r -> 0$ で0に近づきます。細胞が1秒に $Q$ 個出していることと合いません。])
    #slip([(3) で、$n$ の微分のときに分母の $r$ だけを微分し、$N(r) = Q ee^(-r \/ ell)$ とする], [$ee^(-r \/ ell)$ も $r$ の関数なので、積の微分の項がもう1つ出ます。], [$r -> 0$ では正しい式と同じなので、$B$ は正しく求まり、(2) では気づけません。(4) の割合は74%でなく37%になります。別の確かめのように、$N$ の減り方と、こわれる数を比べると気づけます。])
    #slip([(5) で、$Q$ を10倍にすれば届く距離も10倍だとする], [それは、分子がこわれないときです。こわれるときは、指数関数で急に減ります。], [図1(a) で、$ell$ の数倍より遠くの密度を、2つの曲線で比べます。])
  ]
  #further[
    $ee^(-r \/ ell) \/ r$ の形は、原子核の中で陽子や中性子を結びつける力のポテンシャルにも現れます（第56巻第3節「核力」）。力が届く距離を決めるのが、この問題の $ell$ にあたる長さです。
  ]
]
