#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 目次案から変えた所：(3) を、瞬間の力 Jδ(t) のエネルギーの話から、「吸収の面積から電子の数を数える」問いに変えた。瞬間の力と J²/(2m) は、問題集 第10巻 発展5(2) がそのまま扱っているため（この問題の (2) と同じ積分の値を、別の道で出している）。
// 本編との違い：確認問題12.1(2) は半円の寄与を0にして応答を求める。ここは、0にならない半円だけで積分が決まる場合を使い、応答関数の細かい形によらない量を取り出す。第23巻 第6節はローレンツ模型の屈折率と吸収を振動数ごとに見る。ここは全部の振動数で足す。第3巻 第10節のステップ2・3（仕事率の平均、山の高さと幅）と第23巻 到達テスト6(2) の結果は、(1) の問題文で与える。(1) は、抵抗を強くすると、山の上では減り、遠くでは増える理由を問う。

// 図1：重なりのない2つの細い山（形の図。高さの比 1:3、幅の比 6:1）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 8.6
  let sy = 0.72
  line((-0.2, 0), (W, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  content((0, 2.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$A(omega)$])
  let w1 = 2.6
  let w2 = 6.4
  let g1 = 0.66
  let g2 = 0.11
  let pk(w, w0, g, h) = h / (1 + calc.pow((w0 * w0 - w * w) / (g * w), 2))
  let f(w) = sy * (pk(w, w1, g1, 1) + pk(w, w2, g2, 3))
  let ws = range(1, 120).map(i => i * 0.05) + range(0, 161).map(i => 5.95 + i * 0.00625) + range(1, 28).map(i => 6.95 + i * 0.05)
  line(..ws.map(w => (w, f(w))), stroke: (paint: c.blue, thickness: 1.3pt))
  // 高さと幅
  let half(w0, g, h, name, gname, side) = {
    let y = sy * h / 2
    line((w0 - 1.6 * 0.5 * g - 0.42, y), (w0 - 0.5 * g, y), stroke: (paint: c.orange, thickness: 0.7pt), mark: (end: "stealth", fill: c.orange, scale: 0.35))
    line((w0 + 1.6 * 0.5 * g + 0.42, y), (w0 + 0.5 * g, y), stroke: (paint: c.orange, thickness: 0.7pt), mark: (end: "stealth", fill: c.orange, scale: 0.35))
    content((w0 + 0.8 * g + 0.48, y), anchor: "west", lab(size: 8pt, fill: c.orange)[幅 #gname])
    line((0, sy * h), (w0, sy * h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((-0.1, sy * h), anchor: "east", lab(size: 8pt, fill: c.sub, name))
    line((w0, -0.06), (w0, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  half(w1, g1, 1, [$h_1$], [$g_1$], 1)
  half(w2, g2, 3, [$h_2$], [$g_2$], 1)
  content((w1, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_1$])
  content((w2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_2$])
})

#problem([4], level: "hatten", title: [吸収の総量は、ばねにも摩擦にもよらない], fuda: "25-7, 25-11, 25-12, 23-6", secs: "25-7, 25-11, 25-12, 23-6, 3-10", time: [70分], types: ([説明], [作図]))[
  質量 $m$ の物体が、ばねと、速度に比例する抵抗を受けて動きます。力 $F(t)$ を加えたときの運動方程式は $dot.double(x) + gamma dot(x) + omega_0^2 x = F(t) \/ m$ で（$gamma > 0$）、応答関数は次のとおりです。
  $ chi(omega) = 1 / (m (omega_0^2 - omega^2 - ii gamma omega)) $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　力 $F_0 cos omega t$（$F_0$ は正の定数）を加え続け、定常な振動になったとします。力が1秒あたりにする仕事の平均は $P(omega) = (1 \/ 2) F_0^2 omega op("Im") chi(omega)$ で、$omega = omega_0$ で最大の $F_0^2 \/ (2 m gamma)$ になり、半分の高さでの幅は $gamma$ です（使ってかまいません）。

      $m$、$omega_0$、$F_0$ は同じで、$gamma = 0.2 omega_0$ の場合と $gamma = omega_0$ の場合の $P(omega)$ を、$omega >= 0$ について同じ図に描きなさい。$gamma$ を5倍にすると、$omega_0$ では $P$ が減るのに、$omega_0$ から遠く離れたところでは増えます。それぞれおよそ何倍になるかを求め、その理由を、物体の速度の大きさが何で決まるかに注目して説明しなさい。],
    [(2)　次の積分を、留数を1つも計算せずに求めなさい。実軸の区間と大きな半円をつないだ道にそって、$omega chi(omega)$ を積分します。
      $ S = integral_(-infinity)^infinity omega op("Im") chi(omega) dif omega $
      答えを決めたのは、$chi(omega)$ のどんな性質ですか。$S$ が $gamma$ にも $omega_0$ にもよらない理由を、力がとても速く振動するときの物体の動きから説明しなさい。],
    [(3)　まばらな気体の 1 m#super[3] の中に、束縛のしかたが違う2種類の電子が、$N_1$ 個と $N_2$ 個あります。種類 $j$（$j = 1, 2$）の電子は、質量 $m$、電荷 $-e$ で、(1) の物体と同じ形の運動方程式にしたがい、角振動数は $omega_j$、抵抗の大きさは $gamma_j$ です。どの電子も、電場 $E_0 cos omega t$ から、同じ大きさの力を受けるとします。

      $E_0$ を一定にして $omega$ を変えながら、この気体の 1 m#super[3] が1秒あたりに吸収するエネルギーの平均 $A(omega)$ を測ったところ、図1のように、離れた2つの細い山が見えました。高さの比は $h_1 : h_2 = 1 : 3$、半分の高さでの幅の比は $g_1 : g_2 = 6 : 1$ です。$N_1 : N_2$ を求めなさい。また、電子の束縛のしかたについて何も知らなくても、$A(omega)$ の測定だけから電子の総数 $N_1 + N_2$ がわかることを示し、その式を書きなさい。

      #zu([1], fig1, [吸収されるエネルギーの測定（形の図）。橙の矢印の間隔が、半分の高さでの幅。])
    ],
  )
]
