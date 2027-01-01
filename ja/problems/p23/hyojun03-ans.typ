#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 2本の矢印（A：長さ √3/2、角 45° + τ。B：長さ 1/2、角 45° − τ）と和。τ = 40°。
// (b) a = b = E0、δ = π/6 の楕円 (cos t, cos(t − π/6))。長い半径 1.366、短い半径 0.366、長い軸 45°
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  let ax(ox) = {
    line((ox - 2.05, 0), (ox + 2.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -2.05), (ox, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  }
  // (a)
  ax(0)
  let (RA, RB) = (0.8660 * r, 0.5 * r)
  circle((0, 0), radius: RA, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  circle((0, 0), radius: RB, stroke: (paint: c.green, thickness: 0.7pt, dash: "dotted"))
  let tau = 40deg
  let pa = (RA * calc.cos(45deg + tau), RA * calc.sin(45deg + tau))
  let pb = (RB * calc.cos(45deg - tau), RB * calc.sin(45deg - tau))
  let ps = (pa.at(0) + pb.at(0), pa.at(1) + pb.at(1))
  line((-1.95 * calc.cos(45deg), -1.95 * calc.sin(45deg)), (1.95 * calc.cos(45deg), 1.95 * calc.sin(45deg)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((1.42, 1.46), anchor: "south-west", lab(size: 8pt, fill: c.sub)[角 $alpha$ の向き])
  arr((0, 0), pa, color: c.blue, w: 1.4pt)
  arr((0, 0), pb, color: c.green, w: 1.4pt)
  line(pa, ps, stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  line(pb, ps, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  arr((0, 0), ps, color: c.orange, w: 1.4pt)
  content((ps.at(0) + 0.08, ps.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(E)$])
  // 回る向き
  curve(t => (RA * calc.cos(t * 1deg), RA * calc.sin(t * 1deg)), 100, 135, n: 20, stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  curve(t => (RB * calc.cos(-t * 1deg), RB * calc.sin(-t * 1deg)), 20, 70, n: 20, stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((0, -2.2), anchor: "north", lab(size: 8.5pt)[(a)　逆向きに回る2本の矢印])
  content((-0.1, -2.62), anchor: "north-east", lab(size: 8pt, fill: c.blue)[青：長さ $abs(A)$])
  content((0.1, -2.62), anchor: "north-west", lab(size: 8pt, fill: c.green)[緑：長さ $abs(B)$])
  // (b)
  let ox = 6.4
  ax(ox)
  rect((ox - r, -r), (ox + r, r), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  curve(t => (ox + r * calc.cos(t * 1deg), r * calc.cos((t - 30) * 1deg)), 0, 360, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  // 回る向きの矢じり（t = 75° と 255° の付近）
  for t0 in (60, 240) {
    let g(t) = (ox + r * calc.cos(t * 1deg), r * calc.cos((t - 30) * 1deg))
    line(g(t0), g(t0 + 6), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  }
  let (RL, RS) = (1.3660 * r, 0.3660 * r)
  let s = calc.cos(45deg)
  line((ox, 0), (ox + RL * s, RL * s), stroke: (paint: c.blue, thickness: 0.9pt))
  line((ox, 0), (ox - RS * s, RS * s), stroke: (paint: c.green, thickness: 0.9pt))
  content((ox + 1.5, 1.52), anchor: "south-west", lab(size: 8pt, fill: c.blue)[長い半径 $1.37 E_0$])
  content((ox - 0.42, 0.42), anchor: "south-east", lab(size: 8pt, fill: c.green)[$0.37 E_0$])
  content((ox + r + 0.05, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$E_0$])
  content((ox, -2.2), anchor: "north", lab(size: 8.5pt)[(b)　$a = b = E_0$、$delta = pi \/ 6$])
})

#solution([3], level: "hyojun", title: [どんな偏光も、逆向きに回る2つの円偏光], aim: [楕円偏光の形と向きを、逆向きに回る2つの円偏光の大きさと位相だけから読むこと。強度が2つの和になる理由を、エルミート内積で説明すること。], fuda: "23-3, 23-4", back: [第3節の複素振幅のベクトルと円偏光、第4節の強度、第8巻第9節のエルミート内積])[
  #plan[
    成分を比べて $A$ と $B$ を求めます。円偏光は、長さの変わらない矢印が一定の速さで回る動きです。楕円偏光を、逆向きに回る2本の矢印の和と見れば、2本がそろう瞬間に長い半径、反対を向く瞬間に短い半径になります。

    位相（$arg A$ と $arg B$）は、2本の矢印がそろう向きを決めます。強度では、かけ合わせた項がエルミート内積の形になり、消えます。
  ]
  #solve[
    #strong[(1)]　$x$ 成分と $y$ 成分を比べると、$A + B = a$、$ii (A - B) = b ee^(ii delta)$ です。2つ目の式の両辺に $-ii$ をかけると $A - B = -ii b ee^(ii delta)$ です。足して2で割り、引いて2で割ると
    $ A = 1 / 2 (a - ii b ee^(ii delta)), quad B = 1 / 2 (a + ii b ee^(ii delta)) $
    です。$ii ee^(ii delta) = ii cos delta - sin delta$ なので、実部と虚部に分けて
    $ A = 1 / 2 [(a + b sin delta) - ii b cos delta], quad B = 1 / 2 [(a - b sin delta) + ii b cos delta] $
    です。絶対値の2乗は、実部の2乗と虚部の2乗の和です。$A$ では
    $ abs(A)^2 = 1 / 4 [(a + b sin delta)^2 + b^2 cos^2 delta] = 1 / 4 (a^2 + 2 a b sin delta + b^2) $
    となります（$sin^2 delta + cos^2 delta = 1$ を使いました）。$B$ では $sin delta$ の符号が変わるので、$abs(B)^2 = (1 \/ 4)(a^2 + b^2 - 2 a b sin delta)$ です。
    #kotae[$A = (1 \/ 2)(a - ii b ee^(ii delta))$、$B = (1 \/ 2)(a + ii b ee^(ii delta))$。2乗は、実部と虚部に分けると出る。]

    #strong[(2)]　$z = 0$ での電場を、$A (1, ii, 0)$ と $B (1, -ii, 0)$ に分けて求めます。$A$、$B$ が正の実数なら、$op("Re")[ee^(-ii omega t)] = cos omega t$、$op("Re")[ii ee^(-ii omega t)] = sin omega t$ なので
    $ bold(E) = A (cos omega t, sin omega t, 0) + B (cos omega t, -sin omega t, 0) $
    です。1つ目は長さ $A$ の矢印が $x$ から $y$ へ、2つ目は長さ $B$ の矢印が逆向きに、どちらも角速度 $omega$ で回ります。成分ごとに足すと
    $ E_x = (A + B) cos omega t, quad E_y = (A - B) sin omega t $
    です。$A != B$ なら、先端は、$x$ 軸にそった半径 $A + B$、$y$ 軸にそった半径 $abs(A - B)$ の楕円を描きます。$A > B$ なら $x$ から $y$ へ、$A < B$ なら逆に回ります。$A = B$ のときは、$x$ 軸の上の往復です。

    次に、$A = abs(A) ee^(ii alpha_A)$、$B = abs(B) ee^(ii alpha_B)$ とします。$A ee^(-ii omega t) = abs(A) ee^(-ii (omega t - alpha_A))$ なので、上の式で、$A$ の矢印の $omega t$ が $omega t - alpha_A$ に、$B$ の矢印の $omega t$ が $omega t - alpha_B$ に変わります。$x$ 軸から $y$ の向きに測った角は
    $ omega t - alpha_A med "（"A"の矢印）", quad alpha_B - omega t med "（"B"の矢印）" $
    です。2つの角が等しくなるのは $omega t = (alpha_A + alpha_B) \/ 2$ のときで、そのときの角は、どちらも
    $ alpha = 1 / 2 (alpha_B - alpha_A) $
    です。そろった瞬間から、さらに $omega t$ が $tau$ だけ進むと、2本の角は $alpha + tau$ と $alpha - tau$ になります（図1(a)）。$A$、$B$ が正の実数のときは $tau$ と $-tau$ だったので、どちらの矢印も、いつも角 $alpha$ だけ回した向きにあります。和も同じだけ回るので、先端が描く図形は、もとの楕円を角 $alpha$ だけ回したものです。
    #kotae[半径 $A + B$（$x$ 軸の向き）と $abs(A - B)$（$y$ 軸の向き）の楕円。$A = B$ なら直線。位相があると、2本の矢印がそろう向きが $alpha$ になるので、全体が $alpha$ だけ回る。]

    #strong[(3)]　$bold(z)_+ = (1, ii, 0)$、$bold(z)_- = (1, -ii, 0)$ と書きます。$overline(ii) = -ii$ なので、エルミート内積は
    $ overline(1) times 1 + overline(ii) times (-ii) = 1 + (-ii)(-ii) = 1 - 1 = 0 $
    です。また、$bold(z)_+$ とそれ自身、$bold(z)_-$ とそれ自身のエルミート内積は、どちらも $1 + 1 = 2$ です。

    $abs(tilde(E)_x)^2 + abs(tilde(E)_y)^2$ は、$tilde(bold(E))$ とそれ自身のエルミート内積です。$tilde(bold(E)) = A bold(z)_+ + B bold(z)_-$ を入れて展開すると、4つの項が出ます。$overline(A) B$ と $overline(B) A$ がかかる2つの項は、$bold(z)_+$ と $bold(z)_-$ のエルミート内積を含むので0です。残りは
    $ abs(tilde(E)_x)^2 + abs(tilde(E)_y)^2 = 2 abs(A)^2 + 2 abs(B)^2 $
    です。両辺に $c epsilon_0 \/ 2$ をかけると、右辺の1つ目は $A bold(z)_+$ だけの光の強度 $c epsilon_0 abs(A)^2$、2つ目は $B bold(z)_-$ だけの光の強度 $c epsilon_0 abs(B)^2$ です。(1) の式を足しても $2 abs(A)^2 + 2 abs(B)^2 = a^2 + b^2$ となり、合っています。
    #kotae[$bold(z)_+$ と $bold(z)_-$ のエルミート内積が0なので、かけ合わせた項が消え、強度は $c epsilon_0 abs(A)^2 + c epsilon_0 abs(B)^2$ となる。]

    #strong[(4)]　$sin (pi \/ 6) = 1 \/ 2$、$cos (pi \/ 6) = sqrt(3) \/ 2$ を (1) に入れます。
    $ abs(A)^2 = E_0^2 / 4 (1 + 1 + 1) = 3 / 4 E_0^2, quad abs(B)^2 = E_0^2 / 4 (1 + 1 - 1) = 1 / 4 E_0^2 $
    なので、$abs(A) = (sqrt(3) \/ 2) E_0$、$abs(B) = E_0 \/ 2$ です。2つの半径は、この和と差です。
    $ abs(A) + abs(B) = (sqrt(3) + 1) / 2 E_0 approx 1.37 E_0, quad abs(A) - abs(B) = (sqrt(3) - 1) / 2 E_0 approx 0.37 E_0 $

    長い軸の向きは、$A$ と $B$ の偏角から求めます。
    $ A = E_0 / 4 (3 - ii sqrt(3)), quad B = E_0 / 4 (1 + ii sqrt(3)) $
    で、$arg A = -30 degree$、$arg B = 60 degree$ です。差の半分をとると $alpha = 45 degree$ です。$abs(A) > abs(B)$ なので、$x$ から $y$ へ向かう向きに回ります。楕円は図1(b) のようになります。

    最後に、2つの半径を $r_1$、$r_2$ として確かめます。
    $ r_1^2 + r_2^2 = 2 (abs(A)^2 + abs(B)^2) = 2 E_0^2, quad r_1 r_2 = abs(A)^2 - abs(B)^2 = 1 / 2 E_0^2 $
    で、それぞれ $a^2 + b^2 = 2 E_0^2$、$a b sin delta = E_0^2 \/ 2$ に等しくなります。
    #kotae[$abs(A) = (sqrt(3) \/ 2) E_0$、$abs(B) = E_0 \/ 2$。長い半径 $1.37 E_0$、短い半径 $0.37 E_0$、長い軸は $x$ 軸から $45 degree$ の向き。$x$ から $y$ へ回る（図1(b)）。]

    #zu([1], fig-two, [(a) 楕円偏光の電場（橙）は、逆向きに回る2本の矢印（青と緑）の和。2本は、角 $alpha$ の向き（破線）でそろう。(b) (4) の楕円。1辺 $2 E_0$ の正方形（点線）に、内側から接する。矢じりは回る向き。])
  ]
  #verify(
    unit: [$A$、$B$、$a$、$b$ は、どれも電場の単位 V/m です。$a b sin delta$ と $abs(A)^2 - abs(B)^2$ は、どちらも (V/m)² です。],
    limit: [$a = b$ で $delta = pi \/ 2$ とすると $abs(A)^2 = a^2$、$abs(B)^2 = 0$ で、$x$ から $y$ へ回る円偏光だけになります。$delta = 0$ では $abs(A) = abs(B)$ となり、短い半径が0の楕円、つまり直線偏光に戻ります。],
    number: [(4) の電場は $E_0 (cos omega t, cos(omega t - 30 degree), 0)$ です。$omega t = 15 degree$ では、2つの成分がどちらも $0.966 E_0$ で、$45 degree$ の向きに長さ $1.37 E_0$ です。$omega t = 105 degree$ では $(-0.259, 0.259) E_0$ で、長さは $0.37 E_0$ です。],
  )
  #pitfall[
    #slip([長い軸の角を $arg B - arg A$ とし、$1 \/ 2$ を落とす], [2本の矢印は逆向きに回るので、位相の差 $arg B - arg A$ を半分ずつ受けもって出会います。], [$delta = pi \/ 6$ の例では $90 degree$ となり、長い軸が $y$ 軸の向きになります。長い半径は $1.37 E_0$ なので、$y$ 成分が $E_0$ をこえないことと合いません。])
    #slip([長い半径を、大きさの2乗の和から $sqrt(abs(A)^2 + abs(B)^2)$ とする], [2本の矢印は、そろう瞬間には同じ向きなので、長さをそのまま足します。2乗して足すのは、垂直なときです。], [$delta = pi \/ 6$ の例では $1.00 E_0$ になります。$t = 0$ の電場 $E_0 (1, 0.87)$ の長さは約 $1.32 E_0$ なので、長い半径がそれより短いのはおかしいと気づけます。])
  ]
  #further[
    2つの円偏光の位相の差だけを変えると、楕円の形はそのままで、向き $alpha$ だけが回ります。2つの円偏光で屈折率が少し違う物質を通すと、そうなります。2つの状態を複素数の重みで重ね、大きさと位相の差から向きを読む考え方は、第42巻第1節「スピン」でまた使います。
  ]
]
