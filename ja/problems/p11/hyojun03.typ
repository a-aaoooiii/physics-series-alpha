#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ3・5、確認問題5.1・5.3、到達テスト4 は、固定端か自由端の弦の基準振動を求める。ここは、ばねで留めた端（固定端と自由端のあいだ）の条件を力から作り、グラフの交点で波数を調べ、「長さが少しのびた弦」と読みかえる。

// 図1：左端を固定し、右端を、ばねのついた軽い輪に結んだ弦
#let fig-spring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let L = 7.2
  let yk = 0.72
  // つり合いの位置
  line((0, 0), (L + 0.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((L + 0.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[つり合いの位置])
  // 左の壁
  rect((-0.22, -0.8), (0, 0.8), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  // 棒とばね
  line((L, -1.45), (L, 1.45), stroke: (paint: c.sub, thickness: 1.6pt))
  line((L - 0.7, -1.45), (L + 0.7, -1.45), stroke: (paint: c.sub, thickness: 0.8pt))
  let n = 11
  let pts = ((L, -1.45),)
  for i in range(n) { pts.push((L + if calc.rem(i, 2) == 0 { 0.17 } else { -0.17 }, -1.45 + (i + 0.5) * (yk + 1.45 - 0.1) / n)) }
  pts.push((L, yk - 0.1))
  line(..pts, stroke: (paint: c.green, thickness: 0.9pt))
  content((L + 0.3, -0.75), anchor: "west", lab(size: 8.5pt, fill: c.green)[ばね（ばね定数 $K$）])
  // 弦：sin の形（右端で yk）
  let q = 2.75
  curve(X => (X, yk * calc.sin(q * X / L) / calc.sin(q)), 0, L, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((L, yk), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 1.4pt))
  content((L + 0.2, yk + 0.08), anchor: "west", lab(size: 8.5pt, fill: c.red)[軽い輪])
  content((4.1, 1.98), anchor: "south", lab(size: 8.5pt, fill: c.blue)[弦（張力 $S$）])
  content((0.08, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$x = 0$])
  content((L - 0.28, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$x = L$])
})

#problem([3], level: "hyojun", title: [ばねで留めた端は、どこにある？], fuda: "11-2, 11-5", time: [40分], types: ([作図],))[
  張力 $S$ で張った長さ $L$ の弦があり、弦を伝わる波の速さは $v$ です。左端 $x = 0$ は固定されています。右端 $x = L$ は、質量の無視できる輪に結んであります。輪は、弦に垂直ななめらかな棒に沿って動き、ばね定数 $K$ の軽いばねで、つり合いの位置へ引きもどされます（図1）。弦に垂直な向きのずれを $u(x, t)$ とし、輪がつり合いの位置にあるとき $u(L, t) = 0$ とします。傾きは小さく、重力は無視できます。

  #zu([1], fig-spring, [左端を固定し、右端を、ばねのついた軽い輪に結んだ弦（ずれは大げさに描いた）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　輪にはたらく、弦に垂直な向きの力を考えて、右端の境界条件が次の式であることを示しなさい。
      $ -S (partial u) / (partial x) (L, t) = K u(L, t) $
      $K -> infinity$ と $K -> 0$ では、この条件はそれぞれ何になりますか。],
    [(2)　基準振動を $u = A sin k x cos(omega t - phi)$（$omega = v k$、$k > 0$）とおくと、波数の条件が
      $ tan k L = -S / K k $
      となることを示しなさい。また、$y = k L$ として、$S \/ (K L) = 1$ の場合に $tan y$ と $-y$ のグラフを同じ図に描きなさい。$n$ 番目（$n = 1, 2, 3, dots$）の解が、$(n - 1 \/ 2) pi$ と $n pi$ のあいだに1つずつあることを説明し、1つ目の解のおよその値を読みなさい。],
    [(3)　$n$ 番目の基準振動の波数を $k_n$ とします。$k_n S \/ K$ が1よりずっと小さいとき、$k_n approx n pi \/ (L + S \/ K)$ となることを示し、この結果を「弦の長さ」という言葉で言い表しなさい。また、右端での弦の接線を右へまっすぐのばすと、どこで $u = 0$ になるかを求め、図に描きなさい。],
    [(4)　$S = 60$~N、$K = 6.0 times 10^3$~N/m、$L = 0.64$~m、$v = 320$~m/s のとき、基本振動の振動数は、右端も固定した場合より何 Hz 低くなりますか。],
  )
]
