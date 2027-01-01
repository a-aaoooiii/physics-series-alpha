#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：X1/(F0/k1) = (1 − u)/((u − 3/4)(u − 4/3))、u = r²。灰色の破線は、おもりをつけないときの 1/(1 − u)
#let fig-resp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.0, 0.42)
  let ym = 5.5
  let r1 = calc.sqrt(3) / 2
  let r2 = 2 / calc.sqrt(3)
  let f(r) = { let u = r * r; (1 - u) / ((u - 0.75) * (u - 4 / 3)) }
  let g(r) = 1 / (1 - r * r)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (2.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -ym * sy), (0, (ym + 0.5) * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.12 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega \/ omega_0$])
  content((0, (ym + 0.5) * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$X_1 \/ (F_0 \/ k_1)$])
  for k in (-5, 1, 5) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (k, tx) in ((0.5, [0.5]), (1.5, [1.5]), (2, [2])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    // 1.5 と 2 は、曲線が軸の下を通るので、軸の上に書く
    if k < 1 { content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx]) } else { content((k * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[#tx]) }
  }
  for r in (r1, r2) { line((r * sx, -ym * sy), (r * sx, ym * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted")) }
  // おもりなし
  fplot(g, 0, 0.904, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(g, 1.087, 2, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  // おもりあり（端は |値| がおよそ 5.5 のところ）
  let clip(a, b) = fplot(f, a, b, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  clip(0, 0.8111)
  clip(0.9027, 1.1151)
  clip(1.2043, 2)
  circle((sx, 0), radius: 0.075, fill: c.red, stroke: none)
  line((0.975 * sx, -0.25 * sy), (0.66 * sx, -2.2 * sy), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.65 * sx, -2.25 * sy), anchor: "north-east", lab(size: 8pt, fill: c.red)[$omega = omega_0$ で機械は止まる])
  content((r1 * sx - 0.06, -ym * sy - 0.05), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$sqrt(3) \/ 2 approx 0.87$])
  content((r2 * sx + 0.02, -ym * sy - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$2 \/ sqrt(3) approx 1.15$])
})

#solution([8], level: "hyojun", title: [大きな機械のゆれを、小さなおもりで止める], aim: [質量もばねも違う2つのおもりの強制振動を解き、押されたものが止まる条件を力で説明すること。必要なおもりの大きさを見積もり、共鳴が2つに分かれることをグラフで読むこと。], fuda: "9-8, 9-10, 3-9", back: [第8節の質量の違うおもりの運動方程式、第10節の連成系の強制振動と押されたおもりが止まる角振動数、第3巻第9節の強制振動と共鳴])[
  #plan[
    2つのおもりは、しばらくたつと、力と同じ角振動数 $omega$ でそろって振動します。そこで $x_1$、$x_2$ に $cos omega t$ の形を入れると、運動方程式は $X_1$、$X_2$ の連立1次方程式になります。

    小さなおもりの式から $X_1$ と $X_2$ の比がわかり、そこに $1 - u$ が現れます。これが0になるところで機械が止まります。グラフは、分母と分子の符号が変わるところで区切って描きます。
  ]
  #solve[
    #strong[(1)]　機械は、下のばねから $-k_1 x_1$、上のばねから $k_2 (x_2 - x_1)$ の力を受けます。小さなおもりが上のばねから受ける力は、その逆の $-k_2 (x_2 - x_1)$ です。
    $ m_1 x''_1 &= -k_1 x_1 + k_2 (x_2 - x_1) + F_0 cos omega t \
      m_2 x''_2 &= -k_2 (x_2 - x_1) $
    $x_i = X_i cos omega t$ を入れると $x''_i = -omega^2 X_i cos omega t$ です。両辺の $cos omega t$ をとり除いて整理すると、次の2つの式になります。
    $ (k_1 + k_2 - m_1 omega^2) X_1 - k_2 X_2 = F_0, quad (k_2 - m_2 omega^2) X_2 = k_2 X_1 $
    $m_1$ も $m_2$ も、ばね定数を $omega_0^2$ で割ったものです。そのため、$m_1 omega^2 = k_1 u$、$m_2 omega^2 = k_2 u$ と書けます。また、質量の比が12なので、ばね定数の比も12で、$k_2 = k_1 \/ 12$ です。1つ目を $k_1$ で、2つ目を $k_2$ で割ると
    $ (13 / 12 - u) X_1 - 1 / 12 X_2 = F_0 / k_1, quad (1 - u) X_2 = X_1 $
    です。2つ目を1つ目に入れると、$X_2$ の係数は
    $ (13 / 12 - u) (1 - u) - 1 / 12 = u^2 - 25 / 12 u + 1 = (u - 3 / 4) (u - 4 / 3) $
    となります（$3 \/ 4 + 4 \/ 3 = 25 \/ 12$、$(3 \/ 4) times (4 \/ 3) = 1$）。$F_0 \/ k_1$ をこれで割ったものが $X_2$、それに $1 - u$ をかけたものが $X_1$ で、問題文の式になります。
    #kotae[小さなおもりの式から $X_1 = (1 - u) X_2$。これを機械の式に入れると、$X_2$ の係数が $(u - 3 \/ 4) (u - 4 \/ 3)$ になる。]

    #strong[(2)]　$omega = omega_0$ では $u = 1$ なので、$X_1$ の分子が0になり、$X_1 = 0$ です。$X_2$ の分母は $(1 \/ 4) times (-1 \/ 3) = -1 \/ 12$ なので
    $ X_2 = -12 F_0 / k_1 = - F_0 / k_2 $
    です。$k_1 = 12 k_2$ を使いました。

    このとき、$x_1 = 0$ なので、下のばねは力を出しません。上のばねが機械を押し引きする力は
    $ k_2 (x_2 - x_1) = k_2 X_2 cos omega t = -F_0 cos omega t $
    で、モーターの力 $F_0 cos omega t$ と、いつも大きさが同じで逆向きです。小さなおもりが、モーターの力をちょうど打ち消すように振れているので、機械にはたらく力の合計は0で、動きません。
    #kotae[$X_2 = -F_0 \/ k_2$。上のばねの力 $-F_0 cos omega t$ が、モーターの力を打ち消すから。]

    #strong[(3)]　$omega = omega_0$ では、小さなおもりの振幅は $abs(X_2) = F_0 \/ k_2$ です。これが 0.050 m 以下になる条件は
    $ 60 / k_2 <= 0.050 quad "より" quad k_2 >= 60 / 0.050 = 1200 "N/m" $
    です。$k_2 \/ m_2 = omega_0^2$ なので、$m_2 = k_2 \/ omega_0^2$ から
    $ m_2 >= 1200 / 20^2 = 3.0 "kg" $
    です。機械の質量は、この条件には出てきません。モーターの力 $F_0$ を、決まった振幅で打ち消せるかどうかだけで、おもりの大きさが決まります。

    $m_1 = 36$~kg なら、$m_2 = 36 \/ 12 = 3.0$~kg です。ちょうど条件を満たし、振幅は 0.050 m です。
    #kotae[$k_2$ は 1200 N/m 以上、$m_2$ は 3.0 kg 以上。$m_1 = 36$~kg なら $m_2 = 3.0$~kg で、ぎりぎり満たす。]

    #strong[(4)]　$X_1 \/ (F_0 \/ k_1)$ は、$u = 0$ で $1 \/ 1 = 1$、$u = 1$ で0です。分母が0になる $u = 3 \/ 4$ と $u = 4 \/ 3$ では、大きさが限りなく大きくなります。間の符号は、分子 $1 - u$ と、分母の2つの因数の符号から決まります。
    #align(center, table(
      columns: 5,
      stroke: none,
      inset: (x: 8pt, y: 4.5pt),
      align: center,
      fill: (_, y) => if calc.even(y) { c.gray-l } else { none },
      [$u$ の範囲], [$u < 3 \/ 4$], [$3 \/ 4 < u < 1$], [$1 < u < 4 \/ 3$], [$u > 4 \/ 3$],
      [分子 $1 - u$], [$+$], [$+$], [$-$], [$-$],
      [分母], [$+$], [$-$], [$-$], [$+$],
      [$X_1$], [$+$], [$-$], [$+$], [$-$],
    ))
    横軸は $omega \/ omega_0 = sqrt(u)$ なので、限りなく大きくなるのは $sqrt(3) \/ 2 approx 0.87$ と $2 \/ sqrt(3) approx 1.15$ です。$omega$ が大きくなると、$X_1$ は負の側から0に近づきます（図2）。

    #zu([2], fig-resp, [機械の振幅（符号つき、青）。灰色の破線は、小さなおもりをつけないときの $1 \/ (1 - u)$。もとの共鳴 $omega = omega_0$ のところで機械は止まるが、その両側に新しい共鳴ができる。])

    おもりをつけないときの共鳴は $omega_0$ の1か所でした。おもりをつけると、変数が2つになって基準振動も2つになり、共鳴は両側の2か所に分かれます。(3) の数値では
    $ 20 times sqrt(3) / 2 approx 17.3 "rad/s", quad 20 times 2 / sqrt(3) approx 23.1 "rad/s" $
    です。$omega_0 = 20$~rad/s ではぴたりと止まりますが、モーターの角振動数が 17 や 23 rad/s にずれると、かえって大きくゆれます。

    機械を止まった状態から 20 rad/s まで速くするときは、途中で必ず 17.3 rad/s を通ります。そこに長くとどまると振幅が大きくなるので、手早く通りすぎるようにします。止めるときも同じです。
    #kotae[グラフは図2。共鳴は約 17.3 rad/s と約 23.1 rad/s に分かれて残る。\ 動かし始めと止めるときは、17.3 rad/s のところを手早く通りすぎる。]
  ]
  #verify(
    unit: [$u$ は単位のない数で、$F_0 \/ k_1$ は N ÷（N/m）$=$ m です。(3) の $m_2 = k_2 \/ omega_0^2$ は（N/m）÷（1/s²）$=$ kg です。],
    limit: [ゆっくり押すと（$u -> 0$）、$X_1$ も $X_2$ も $F_0 \/ k_1$ に近づきます。伸び縮みするのは下のばねだけで、おもりは機械といっしょに動きます。機械を静かに押したときのずれと合います。],
    number: [2つの共鳴の角振動数をかけると $20 times 20 = 400$ で、$omega_0^2$ に等しくなります（$u$ の2つの値の積が1だからです）。2つの共鳴は、$omega_0$ を真ん中にして、比で同じだけ離れています。],
  )
  #pitfall[
    #slip([共鳴の角振動数を、$u$ の値のまま $20 times 3 \/ 4 = 15$~rad/s、$20 times 4 \/ 3 approx 26.7$~rad/s とする], [$u$ は角振動数の比の2乗です。角振動数に直すには、平方根をとります。], [2つをかけるとやはり 400 になるので、上の「数値」の確かめでは気づけません。もとの $u$ に戻してみます。15 rad/s では $u = (15 \/ 20)^2 = 9 \/ 16$ で、$3 \/ 4$ になりません。])
    #slip([$k_2 \/ m_2 = omega_0^2$ でありさえすれば、おもりは軽いほどよいと考える], [機械を止める力は、ばねの伸び縮みから出ます。弱いばねで同じ力を出すには、大きく振れなければなりません。], [$m_2 = 0.30$~kg にすると $k_2 = 120$~N/m で、振幅は $60 \/ 120 = 0.50$~m です。(3) の条件の10倍も振れてしまいます。])
  ]
  #further[
    おもりを軽くすると、振幅が大きくなるだけでなく、2つの共鳴が $omega_0$ に近づき、角振動数が少しずれただけで大きくゆれます。実際の動吸振器では、おもりのばねに適度な抵抗をつけて、2つの共鳴の山を低くします。そのかわり、$omega_0$ で完全に止めることはできなくなります。
  ]
]
