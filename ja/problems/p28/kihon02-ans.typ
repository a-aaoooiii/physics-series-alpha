#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ψ = kr − arctan(kr)（青の実線）、kr（灰の破線）、kr − π/2（橙の点線）
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.4
  xy-axes(x0: 0, x1: 10, y0: 0, y1: 10, sx: sx, sy: sy, xt: (2, 4, 6, 8, 10), yt: (2, 4, 6, 8, 10), xl: [$k r$], yl: [位相の遅れ（rad）])
  fplot(x => x, 0, 10, sx: sx, sy: sy, n: 2, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(x => x - calc.pi / 2, calc.pi / 2, 10, sx: sx, sy: sy, n: 2, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dotted"))
  fplot(x => x - calc.atan(x).rad(), 0, 10, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  for x in (1, 10) { circle((x * sx, (x - calc.atan(x).rad()) * sy), radius: 0.06, fill: c.blue, stroke: none) }
  content((5.3 * sx, 5.75 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$k r$（$r \/ c$ の遅れ）])
  content((6.4 * sx, 4.55 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$k r - pi \/ 2$])
  content((3.0 * sx, 1.35 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$psi$])
})

#solution([2], level: "kihon", title: [近くでは、遅れがほとんど見えない], aim: [2つの項を1つの波にまとめて位相の遅れを読み、近くの領域で「今の静的な式」がよく合う理由を、遅れの1次の打ち消し合いから説明すること。], fuda: "28-2, 3-7", back: [第28巻第2節の振動双極子のポテンシャルと近くの領域、第3巻第7節の、同じ振動数の波を1つにまとめる計算])[
  #plan[遅れた時刻の角 $omega t - k r$ を1つの文字で書くと、$phi$ は $cos u - k r sin u$ の形です。これは、三角関数の加法定理を逆向きに使うと、1つの $cos$ になります。(3) では、$p$ の項の遅れと、$dot(p)$ の項の先どりが、$epsilon$ の1次でどうなるかを見比べます。]
  #solve[
    #strong[(1)]　$u = omega (t - r \/ c) = omega t - k r$ とおきます。$dot(p) = -omega p_0 sin omega t$ なので、かっこの中は
    $ (p_0 cos u) / r^2 - (omega p_0 sin u) / (r c) = p_0 / r^2 (cos u - k r sin u) $
    です。$cos(u + beta) = cos u cos beta - sin u sin beta$ と見比べるために、$sqrt(1 + (k r)^2)$ をくくり出して
    $ cos beta = 1 / sqrt(1 + (k r)^2), quad sin beta = (k r) / sqrt(1 + (k r)^2) $
    とおきます。$tan beta = k r$ で、$cos beta$ も $sin beta$ も正なので、$beta = arctan(k r)$ です。すると
    $ cos u - k r sin u = sqrt(1 + (k r)^2) cos(u + beta) $
    となります。$u + beta = omega t - (k r - beta)$ なので、求める形になりました。
    #kotae[$F = sqrt(1 + (k r)^2)$、$psi = k r - arctan(k r)$。]

    #strong[(2)]　$k r = 0.1$ では、$arctan x approx x - x^3 \/ 3$ から
    $ psi approx k r - (k r - (k r)^3 / 3) = (k r)^3 / 3 approx 3.3 times 10^(-4) $
    です。$k r = 1$ では $psi = 1 - 0.785 = 0.215$、$k r = 10$ では $psi approx 10 - 1.471 = 8.529$ です。

    グラフは図1です。$psi$ はいつも $k r$ より小さく、原点の近くでは横軸にはりつくように始まります。$k r$ が大きいと $arctan(k r)$ が $pi \/ 2$ に近づくので、$psi$ は直線 $k r - pi \/ 2$ に近づきます。
    #zu([1], fig-k02, [青の実線が $psi$。灰色の破線は、$r \/ c$ だけ遅れるとしたときの $k r$。])
    #kotae[$k r = 0.1$、1、10 で、$psi approx 3.3 times 10^(-4)$、0.215、8.53。グラフは図1。]

    #strong[(3)]　$phi$ のかっこの中は $(p(t - epsilon) + epsilon dot(p)(t - epsilon)) \/ r^2$ と書けます。$epsilon$ の1次まででは
    $ p(t - epsilon) approx p(t) - epsilon dot(p)(t), quad epsilon dot(p)(t - epsilon) approx epsilon dot(p)(t) $
    です（$dot(p)$ の遅れは、$epsilon$ がもう1つかかって2次になります）。足すと $epsilon$ の1次の項が打ち消し合って
    $ p(t - epsilon) + epsilon dot(p)(t - epsilon) approx p(t) $
    となり、今の値 $p(t)$ が残ります。$epsilon$ だけ前の値に、そのときの変わる割合の分を足して、今の値を先どりしているわけです。$omega epsilon = k r$ が小さければ、この先どりはよく当たるので、遅れがほとんど見えません。

    残る2次の項は $-epsilon^2 dot.double(p)(t) \/ 2 = (k r)^2 p(t) \/ 2$ です。$p(t)$ と同じ位相なので、振れ幅を少し大きくするだけで、山の時刻は変えません。(2) の $psi approx (k r)^3 \/ 3$ が3次から始まるのは、このためです。

    知らせが光より速く届いているのではありません。$phi$ を決めるのは、時刻 $t - r \/ c$ の $p$ と $dot(p)$ だけです。たとえば、時刻0まで $p = 0$ だった双極子を急に振動させると、$phi$ は $t = r \/ c$ まで0のままです。ずっと同じ振動を続ける双極子では、今の値が前の値から決まっているので、先どりが当たっても、新しい知らせは届いていません。
    #kotae[$p(t - epsilon)$ の遅れ $-epsilon dot(p)$ を、2つ目の項の $+epsilon dot(p)$ が打ち消し、今の値 $p(t)$ が残るから。\ 光より速いわけではない。$phi$ は時刻 $t - r \/ c$ までの $p$ だけで決まり、急な変化の先頭は、ちょうど $r \/ c$ 遅れて届く。]
  ]
  #verify(
    limit: [$k r -> 0$ では $F -> 1$、$psi -> 0$ で、今の $p$ がつくる静的な双極子のポテンシャルです。$k r$ が大きいと $F approx k r$ なので、$phi$ は $k r \/ r^2 = k \/ r$ に比例し、$1 \/ r$ で小さくなる遠くの波に戻ります。],
    number: [80 MHz の電波（$lambda = 3.75$~m）では、$k r = 0.1$ となるのは $r approx 6.0$~cm です。光が進む時間は 0.20 ns ですが、$phi$ の山の遅れは $psi \/ omega approx 6.6 times 10^(-13)$~s で、その約300分の1しかありません。],
  )
  #pitfall[
    #slip([$psi = k r + arctan(k r)$ とする], [$cos u - k r sin u$ は $cos(u + beta)$ にまとまります。$u = omega t - k r$ なので、$beta$ は遅れを減らす向きに入ります。], [$k r = 0.1$ で 0.20、1 で 1.785 と、$k r$ より大きくなります。これでは (3) の「1次が打ち消し合う」と合いません。])
    #slip([$arctan$ を度で計算し、$k r = 1$ で $psi = 1 - 45 = -44$ とする], [$k r$ はラジアンで測った角なので、$arctan$ もラジアンで測ります。], [$phi$ の山が $p$ の山より先に来ることになってしまいます。])
  ]
  #further[$phi$ の山が外へ進む速さは $omega \/ (upright(d) psi \/ upright(d) r) = c (1 + (k r)^2) \/ (k r)^2$ で、$k r = 1$ では $2 c$、$k r = 0.1$ では約 $100 c$ です。決まった形をくり返す波の山の速さは、知らせの速さではないので、$c$ をこえても困りません。遠くへ行くと、$c$ に近づきます。]
]
