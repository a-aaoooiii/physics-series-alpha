#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト8 は、おもりに外から力を加えて、応答関数・インパルス応答・スペクトルの幅を求める。確認問題4.1(2) は、四角い波の2乗の平均のうち、低い成分が占める割合を求める（(3) では値を問題文で与え、装置を通ったあとの成分の小さくなり方を問う）。ここは、力ではなく箱の加速度を、箱の中のおもりのずれの記録から読む装置を考え、級数・変換・デルタ関数・畳み込み・離散フーリエ変換を「どこまで正しく読めるか」という1つの問いで通す。

// 図1：動く箱の中の、ばねと抵抗でつながれたおもり
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 床
  rect((-1.6, -0.62), (8.6, -0.42), fill: c.gray-l, stroke: none)
  line((-1.6, -0.42), (8.6, -0.42), stroke: (paint: c.ink, thickness: 0.8pt))
  // 箱
  rect((0, -0.12), (6, 2.2), stroke: (paint: c.ink, thickness: 1.4pt))
  circle((1.1, -0.27), radius: 0.15, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((4.9, -0.27), radius: 0.15, stroke: (paint: c.ink, thickness: 0.9pt))
  // おもり
  rect((3.1, 0.15), (4.2, 1.45), fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  content((3.65, 0.8), lab(fill: c.blue)[$m$])
  // ばね（上）
  let pts = ((0, 1.12), (0.35, 1.12))
  for j in range(12) { pts.push((0.35 + 2.4 * (j + 0.5) / 12, 1.12 + (if calc.rem(j, 2) == 0 { 0.17 } else { -0.17 }))) }
  pts.push((2.75, 1.12))
  pts.push((3.1, 1.12))
  line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
  // 抵抗（下）：筒とピストン
  line((0, 0.45), (1.2, 0.45), stroke: (paint: c.ink, thickness: 0.8pt))
  line((2.0, 0.67), (1.2, 0.67), (1.2, 0.23), (2.0, 0.23), stroke: (paint: c.ink, thickness: 0.8pt))
  line((1.72, 0.61), (1.72, 0.29), stroke: (paint: c.ink, thickness: 1.4pt))
  line((1.72, 0.45), (3.1, 0.45), stroke: (paint: c.ink, thickness: 0.8pt))
  // ずれ x
  line((3.05, 1.55), (3.05, 1.98), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((3.65, 1.45), (3.65, 1.98), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((3.05, 1.8), (3.65, 1.8), color: c.orange, w: 1.1pt, s: 0.45)
  content((3.75, 1.8), anchor: "west", lab(fill: c.orange)[$x$])
  // 箱の加速度
  arr((6.35, 1.0), (7.6, 1.0), color: c.red, w: 1.4pt)
  content((6.95, 1.1), anchor: "south", lab(fill: c.red)[$a(t)$])
  // 箱の位置 X
  line((-1.3, -0.62), (-1.3, -1.05), stroke: st)
  line((0, -0.12), (0, -1.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((-1.3, -0.9), (0, -0.9), color: c.sub, w: 0.8pt, s: 0.4)
  content((0.1, -0.9), anchor: "west", lab(size: 8pt, fill: c.sub)[$X$（床から見た箱の位置）])
})

#problem([1], level: "sogo", title: [箱のゆれを、中のおもりで測る], fuda: "10", secs: "10-1, 10-2, 10-3, 10-4, 10-5, 10-6, 10-7, 10-8, 10-9, 10-10, 10-11, 3-8", time: [120分], types: ([作図], [見積もり], [説明]))[
  水平にまっすぐ動く箱の中に、質量 $m$ のおもりがあります（図1）。床から見た箱の位置を $X(t)$、箱の加速度を $a(t) = X''$ とします（$'$ は時刻 $t$ での微分）。箱に対するおもりのずれを $x(t)$ とし、ばねが自然の長さのときを $x = 0$ とします。おもりは、ばねから力 $-m omega_0^2 x$ を、箱に対する動きをさまたげる抵抗力 $-m gamma x'$ を受けます。重力と床の力はつり合っていて、ほかの力は無視します。

  #zu([1], fig1, [箱の中のおもりを、ばねと抵抗で箱につなぐ。箱に対するおもりのずれ $x$ の記録から、箱の加速度 $a$ を知る。])

  この装置では、ずれ $x(t)$ を測り、$y(t) = -omega_0^2 x(t)$ を「記録」として残します。知りたいのは箱の加速度 $a(t)$ です。抵抗は $gamma = sqrt(2) omega_0$ に選んであり、$omega_0 = 2.0 times 10^3$~rad/s です。時間のフーリエ変換は、$tilde(f)(omega) = integral f(t) upright(e)^(ii omega t) dif t$ の約束です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　床から見たおもりの運動方程式から、$x'' + gamma x' + omega_0^2 x = -a(t)$ を示しなさい。また、加速度がとてもゆっくり変わるとき、記録 $y$ が $a$ にほぼ等しい理由を説明しなさい。],
    [(2)　$tilde(y)(omega) = R(omega) tilde(a)(omega)$ とおくと、$abs(R(omega))^2 = 1 \/ [1 + (omega \/ omega_0)^4]$ となることを示しなさい。また、$omega_0$ よりずっと小さい角振動数の成分だけでできた $a(t)$ では、記録が、$a(t)$ の形をほとんど変えずに $sqrt(2) \/ omega_0$ だけ遅らせたものになることを示し、遅れを数値で求めなさい。],
    [(3)　箱が、大きさ $a_0$ の一定の加速度の向きを、等しい時間ごとに入れかえながら動きます（$a(t)$ は四角い波）。その基本の角振動数は $omega_0 \/ 15$ で、$a^2$ の時間平均の約97%は、角振動数が $omega_0$ 以下の成分が占めます。角振動数がちょうど $omega_0$ の成分の振れ幅は、記録では何倍になりますか。また、記録の $n$ 番目の成分の振れ幅は、$n$ が大きいとき、$n$ とともにどのように小さくなりますか。それをもとに、加速度の向きが入れかわる瞬間に、記録の値と傾きが飛ぶかどうかを答えなさい。],
    [(4)　止まっていた箱の加速度が、時刻0に0から $a_0$ へ飛び、そのまま続きます。$t > 0$ の記録が $y = a_0 [1 - upright(e)^(-u)(cos u + sin u)]$（$u = omega_0 t \/ sqrt(2)$）となることを、瞬間の力への応答を使って示し、グラフを描きなさい。記録は $a_0$ を最大で何%こえますか（$upright(e)^(-pi) approx 0.043$）。また、これがギブス現象ではない理由を2つ答えなさい。],
    [(5)　箱が一定の速度で動き、おもりは $x = 0$ で箱に対して止まっています。箱が何かにぶつかり、$1 \/ omega_0$ よりずっと短い時間に、箱の速度が $Delta V$ だけ変わりました。ずれの大きさの最大が $upright(e)^(-pi \/ 4) Delta V \/ omega_0$ であることを示し、$Delta V = 2.0$~m/s のときの値を求めなさい（$upright(e)^(-pi \/ 4) approx 0.456$）。このとき、記録の最大値は加速度の本当の最大値を表しません。それでも、記録の面積 $integral y dif t$ は $Delta V$ に等しいことを示しなさい。],
    [(6)　加速度が $a(t) = a_"p" upright(e)^(-t^2 \/ (2 sigma^2))$ の形の山のとき、$tilde(a)$ の大きさが中央の約14%（$upright(e)^(-2)$ 倍）に下がる角振動数までを、$abs(R) >= 0.99$ で読みたいとします。$sigma$ は、およそ何 ms 以上でなければなりませんか。],
    [(7)　記録を等しい時間の間隔 $Delta t$ で読み取り、離散フーリエ変換で成分に分けます。$abs(R)$ が $1 \/ 100$ に下がる角振動数まで成分を区別するには、$Delta t$ をおよそ何 ms 以下にすればよいですか。その間隔で 0.10 s の記録を読み取ると、値はおよそ何個になりますか。また、となり合う成分の振動数の差は何 Hz ですか。],
    [(8)　$omega_0$ を大きくすると、何がよくなり、何が悪くなりますか。$a = 9.8 space "m/s"^2$ が続くときのずれの大きさと、正しく読める角振動数の範囲を使って説明しなさい。また、記録から計算で $a = -(x'' + gamma x' + omega_0^2 x)$ と戻すとき、角振動数 $10 omega_0$ の成分では何が問題になりますか。],
  )
]
