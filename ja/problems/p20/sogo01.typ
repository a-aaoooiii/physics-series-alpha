#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節 ステップ4 はレールの上の棒を手で動かす場面、第7節の対応の表は、ばねにつけた物体と回路を別々に並べる。ここは、1つの装置の中に電気の回路と力学の振動が同時にあり、動く部分が電源からは回路の部品に見える。質量はコイルでなくコンデンサーにあたり、第7節の表と役が入れかわる。止めたコイルの電流とエネルギーは、確認問題5.3(1)・到達テスト6(4) と同じ計算になるので、(4) の問題文で与える。

// 図1：スピーカーを、軸を含む平面で切った図。x は右向き。磁場は軸に向かう向き（上のすき間で下向き、下のすき間で上向き）。
// 電流の正の向きは、x の正の側から見て反時計回り：上の断面で紙面の裏から表（⊙）、下の断面で表から裏（⊗）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.6pt)
  // 磁石
  line((-2.4, -1.65), (-2.4, 1.65), (0.45, 1.65), (0.45, 1.1), (-1.9, 1.1), (-1.9, 0.42), (0.45, 0.42), (0.45, -0.42), (-1.9, -0.42), (-1.9, -1.1), (0.45, -1.1), (0.45, -1.65), close: true, fill: c.gray-l, stroke: st)
  content((-1.0, 0), lab(size: 8.5pt)[磁石])
  // 軸
  line((-2.7, 0), (-1.5, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dash-dotted"))
  line((-0.5, 0), (3.0, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dash-dotted"))
  // 磁場
  for x in (-0.62, -0.31, 0.0, 0.31) {
    for sg in (-1, 1) {
      line((x, sg * 1.08), (x, sg * 0.45), stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    }
  }
  content((-0.72, 0.76), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  content((-0.72, -0.76), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  // コイルと筒、振動板
  for sg in (-1, 1) {
    line((-0.62, sg * 0.76), (1.15, sg * 0.76), stroke: (paint: c.blue, thickness: 1.0pt))
    line((1.15, sg * 0.76), (2.05, sg * 1.75), stroke: (paint: c.blue, thickness: 1.8pt))
    for x in (-0.465, -0.155, 0.155) {
      circle((x, sg * 0.76), radius: 0.1, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
      if sg > 0 { circle((x, sg * 0.76), radius: 0.03, fill: c.orange, stroke: none) } else {
        line((x - 0.07, sg * 0.76 - 0.07), (x + 0.07, sg * 0.76 + 0.07), stroke: (paint: c.orange, thickness: 0.7pt))
        line((x - 0.07, sg * 0.76 + 0.07), (x + 0.07, sg * 0.76 - 0.07), stroke: (paint: c.orange, thickness: 0.7pt))
      }
    }
  }
  line((1.15, -0.76), (1.15, 0.76), stroke: (paint: c.blue, thickness: 1.8pt))
  // 支えのばね
  for sg in (-1, 1) {
    let y = sg * 1.38
    let x1 = 1.15 + (1.38 - 0.76) / 0.99 * 0.9
    let pts = ((0.45, y), (0.6, y))
    for i in range(8) { pts.push((0.6 + (x1 - 0.75) * (i + 0.5) / 8, y + if calc.even(i) { 0.09 } else { -0.09 })) }
    pts.push((x1 - 0.15, y))
    pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  // 名前と向き
  content((1.0, 1.55), anchor: "south", lab(size: 8.5pt)[支え])
  content((2.1, 1.55), anchor: "west", lab(size: 8.5pt, fill: c.blue)[振動板])
  line((1.35, 0.3), (2.15, 0.3), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  content((2.22, 0.3), anchor: "west", lab(size: 8.5pt, fill: c.red)[$v$])
  line((2.55, -0.9), (3.35, -0.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.42, -0.9), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  line((0.0, -0.9), (0.0, -1.95), stroke: (paint: c.orange, thickness: 0.5pt))
  content((0.0, -1.98), anchor: "north", lab(size: 8.5pt, fill: c.orange)[コイル（$dot.o$ と $times.o$ は電流の正の向き）])
})

#problem([1], level: "sogo", title: [スピーカー：電流を動きに、動きを電流に], fuda: "20", secs: "20-1, 20-2, 20-4, 20-5, 20-6, 20-7", time: [110分], types: ([長い計算], [作図], [説明]))[
  スピーカーでは、円筒に巻いたコイルが磁石のすき間にあり、振動板といっしょに軸の向きに動きます（図1）。すき間の磁場は、軸に向かう向きで、大きさはコイルが動く範囲でどこも $B$ です。コイルのずれを $x$、速度を $v$ とします。電流 $I$ は、$x$ の正の側から見て反時計回りを正とします。

  コイルの導線は、長さ $ell$、抵抗 $R$、自己インダクタンス $L$ です。動く部分の質量は $m$ で、支えからばねの力 $-k x$ を、支えと空気から、合わせて $-b v$ の、速さに比例する抵抗力を受けます。重力は考えず、電流は準定常電流とします。

  数値は、$B ell = 5.0$~T·m、$m = 0.010$~kg、$k = 1.6 times 10^3$~N/m、$b = 1.0$~kg/s、$R = 5.0 thin Omega$、$L = 0.40$~mH です。

  #zu([1], fig1, [スピーカーを、軸を含む平面で切った図。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　コイルが磁場から受ける力が $+B ell I$ であることと、コイルが動くことによる起電力が $-B ell v$（電流の正の向きに測る）であることを示しなさい。また、この力の仕事率と、この起電力が電流にする仕事率の和が0であることを確かめ、その意味を説明しなさい。],
    [(2)　(1) の起電力を、コイルの輪を通る磁束の変わり方から求め直しなさい。],
    [(3)　コイルに電流が流れないようにして振動板をはじいたときと、コイルの両端を短い導線でつないではじいたときの、振動のQ値をそれぞれ求めなさい（この小問では $L$ を無視します）。2つの違いを、レンツの法則で説明しなさい。],
    [(4)　振動板を手で止めて、起電力 10 V の電池にコイルをつなぐと、電流はすぐに 2.0 A になり、コイルには $8.0 times 10^(-4)$~J がたくわえられます。手を放し、振動がおさまったときの、電流、ずれ、ばねのエネルギーを求めなさい。ばねのエネルギーは、どこから来ましたか。],
    [(5)　電池のかわりに、角振動数 $omega$ の交流の電源をつなぎます。電源から見たインピーダンスが、次の式になることを示しなさい。
      $ Z = R - ii omega L + (B^2 ell^2) / (b - ii omega m + ii k \/ omega) $],
    [(6)　$omega_upright(m) = sqrt(k \/ m)$ のときの $abs(Z)$ と、電源の仕事率の平均のうち動く部分に渡る割合を求めなさい。また、$omega$ が 100、300、500、800 rad/s のとき、$abs(Z)$ は順に 5.4、13、15、6.8 $Omega$ です。これらも使って、$1.0 times 10^3$~rad/s までの $abs(Z)$ のグラフを描きなさい。],
    [(7)　(5) の式の最後の項は、並列につないだ抵抗、コイル、コンデンサーのインピーダンスと同じ形であることを示し、それぞれの値を求めなさい。動く部分の質量は、どの部品にあたりますか。],
    [(8)　$omega$ が $omega_upright(m)$ よりずっと大きいところで、$abs(Z)$ は、もう一度 $R$ に近い値まで下がります。その角振動数を求めなさい。そのとき、エネルギーは、おもに何と何のあいだを行き来していますか。],
  )
]
