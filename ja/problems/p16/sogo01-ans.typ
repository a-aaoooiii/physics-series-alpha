#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：Ⅰ と Ⅱ を足した流れで、羽根車が水路を1周するあいだの向き（45°ごと）。赤い腕が目印。位置の角の半分だけ回る
#let paddle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.95
  let b = 1.9
  circle((0, 0), radius: b, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, 0), radius: a, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  let r = 1.425
  for i in range(8) {
    let th = i * 45deg
    let p = (r * calc.cos(th), r * calc.sin(th))
    let be = th / 2
    let l = 0.27
    let (u, v) = (calc.cos(be), calc.sin(be))
    line((p.at(0) - l * u, p.at(1) - l * v), p, stroke: (paint: c.ink, thickness: 1.2pt))
    line((p.at(0) + l * v, p.at(1) - l * u), (p.at(0) - l * v, p.at(1) + l * u), stroke: (paint: c.ink, thickness: 1.2pt))
    line(p, (p.at(0) + l * u, p.at(1) + l * v), stroke: (paint: c.red, thickness: 1.9pt))
  }
  curve(t => (0.5 * calc.cos(t), 0.5 * calc.sin(t)), 20deg, 150deg, n: 20, stroke: (paint: c.orange, thickness: 1pt))
  arr((0.5 * calc.cos(148deg), 0.5 * calc.sin(148deg)), (0.5 * calc.cos(158deg), 0.5 * calc.sin(158deg)), color: c.orange, w: 1pt, s: 0.55)
  content((0, -0.1), lab(size: 8.5pt, fill: c.orange)[流れ])
})

// 図3：仕切り φ = 0 で切った水路。φ = 0 の側（上の面）と φ = 2π の側（下の面）の、外向きの法線
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let b = 2.1
  circle((0, 0), radius: b, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, 0), radius: a, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  // 仕切り（太く、両側を離して描く）
  rect((a - 0.03, -0.09), (b + 0.03, 0.09), fill: white, stroke: none)
  line((a, 0.09), (b, 0.09), stroke: (paint: c.red, thickness: 1.3pt))
  line((a, -0.09), (b, -0.09), stroke: (paint: c.red, thickness: 1.3pt))
  // 外向きの法線：φ = 0 の側は −φ̂（下向き）、φ = 2π の側は +φ̂（上向き）
  arr((1.3, 0.75), (1.3, 0.15), color: c.green, w: 1.1pt)
  arr((1.75, -0.75), (1.75, -0.15), color: c.green, w: 1.1pt)
  content((1.38, 0.62), anchor: "west", lab(size: 8.5pt, fill: c.green)[$hat(bold(n))$])
  content((1.67, -0.62), anchor: "east", lab(size: 8.5pt, fill: c.green)[$hat(bold(n))$])
  content((b + 0.25, 0.32), anchor: "west", lab(size: 8.5pt)[$phi = 0$ の側：$Phi = 0$])
  content((b + 0.25, -0.32), anchor: "west", lab(size: 8.5pt)[$phi = 2 pi$ の側：$Phi = -2 pi kappa$])
  // φ の向き
  curve(t => (1.55 * calc.cos(t), 1.55 * calc.sin(t)), 60deg, 300deg, n: 60, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  arr((1.55 * calc.cos(298deg), 1.55 * calc.sin(298deg)), (1.55 * calc.cos(304deg), 1.55 * calc.sin(304deg)), color: c.orange, w: 1pt, s: 0.6)
  content((0, 0), lab(size: 8.5pt, fill: c.orange, w: 1.7cm)[$phi$ が0から\ $2 pi$ へ増える])
})

// 図4：b = 2a のときの速さ。横 s/a、縦 v/(κ/a)。Ⅱ：1/s、Ⅰ：(2 ln2/3) s
#let fig4 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 2.3
  let k = 2 * calc.ln(2) / 3
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (2.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  content((0, 1.25 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ])
  rect((sx, 0), (2 * sx, 1.12 * sy), fill: c.blue-l, stroke: none)
  for (x, tx) in ((1, [$a$]), (2, [$2 a$])) {
    line((x * sx, -0.06), (x * sx, 1.12 * sy), stroke: dot)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (y, tx, x1) in ((1, [$kappa \/ a$], 1), (0.5, [$kappa \/ (2 a)$], 2)) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    line((0, y * sy), (x1 * sx, y * sy), stroke: dot)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  fplot(s => 1 / s, 1, 2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(s => k * s, 1, 2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((0, 0), (sx, k * sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  content((2 * sx + 0.08, 2 * k * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[流れⅠ：$0.92 kappa \/ a$])
  content((2 * sx + 0.08, 0.5 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[流れⅡ])
  content((sx + 0.08, k * sy - 0.06), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$0.46 kappa \/ a$])
})

#solution([1], level: "sogo", title: [輪の形の水路を流れる水], aim: [回転・循環・ポテンシャル・ベクトルポテンシャルを1つの流れの上でつなぎ、穴のある領域に仕切りを入れてガウスの定理を使い、「どんな流れでも」成り立つ結論を出すこと。], fuda: "16", back: [第1節の循環、第2節の羽根車、第3節のストークスの定理、第4節の穴のある領域とベクトルポテンシャル、第5・6節の円筒座標の勾配と回転、第7節の積の微分の公式、第15巻第4節のガウスの定理])[
  #plan[
    (1)〜(4) で、2つの流れの性質を順に調べます。回転があるかどうかは羽根車と扇形の循環で、穴のある領域の問題は仕切りで、流量はベクトルポテンシャルの循環で見ます。

    (5) は積分の計算です。(6) が山場で、どんな流れ $bold(v)$ でも、流れⅡとの差 $bold(w)$ がⅡと「直交」することを示します。仕切りの両側で $Phi$ の値が違うので、仕切りでの面積分が残りますが、流量が同じであることから、ちょうど消えます。
  ]
  #solve[
    #strong[(1)]　#strong[発散]。小さな曲がった箱を、$s$、$phi$、$z$ がそれぞれ一定の6つの面で囲みます。水はどちらの流れでも $hat(bold(phi))$ の向きに動くので、$s$ が一定の面と $z$ が一定の面は通り抜けません。通り抜けるのは、$phi$ が一定の2つの面だけです。

    2つの面は同じ形で、速さは $s$ だけで決まるので、向かい合う場所では同じ速さです。片方の面から入る水と、もう片方の面から出る水は同じ量で、箱から湧き出す水は0です。だから、発散は0です。

    #strong[羽根車]。軸が $z$ 軸に平行な羽根車の角速度は、回転の $z$ 成分の半分です。足した流れの回転は、2つの回転の和で $2 Omega bold(e)_z$ なので、羽根車は、どこに浮かべても角速度 $Omega$ で回ります。

    2つの流れの速さが等しい円の半径を $s_0$ とすると、$kappa \/ s_0 = Omega s_0$ です。この円の上の水の速さは $2 Omega s_0$ なので、水は角速度 $2 Omega$ で $z$ 軸のまわりを回ります。

    羽根車の角速度は、水が回る角速度の半分です。だから、水路を1周するあいだに半回転します。中心が $45 degree$ 進むごとに、羽根車は $22.5 degree$ 回ります（図2）。流れⅠだけなら1周で1回転し、流れⅡだけなら向きは変わりません。

    #zu([2], paddle, [足した流れで、水路を1周する羽根車の向き。赤い腕が目印。右の端（$phi = 0$）で右を向いていた赤い腕は、半周で真上を向き、1周してもどると左を向く。])

    #kotae[箱の向かい合う面で、入る水と出る水の量が同じなので、発散は0。羽根車は、水路を1周するあいだに半回転する（図2）。]

    #strong[(2)]　扇形のふちは、2本の円弧と、半径の向きの2本の線分です。線分の上では、速度は進む向きに垂直なので、線積分は0です。

    外側の円弧は長さ $s_2 Delta phi$ で、流れと同じ向きに進むので、線積分は $g(s_2) s_2 Delta phi$ です。内側の円弧は長さ $s_1 Delta phi$ で、流れと逆向きに進むので、線積分は $-g(s_1) s_1 Delta phi$ です。2つを足します。
    $ Gamma = Delta phi (s_2 g(s_2) - s_1 g(s_1)) $

    どの扇形でも $Gamma = 0$ なら、水路の中のどの2つの $s_1$、$s_2$ でも $s_1 g(s_1) = s_2 g(s_2)$ です。つまり、$s g(s)$ は $s$ によらない一定の値です。その値を $kappa$ と書けば $g(s) = kappa \/ s$ で、流れⅡの形になります。逆に、流れⅡなら $s g(s) = kappa$ なので、いつも $Gamma = 0$ です。

    #kotae[円弧の線積分だけが残り、$Gamma = Delta phi (s_2 g(s_2) - s_1 g(s_1))$。いつも0になるのは $s g(s)$ が一定、つまり $g = kappa \/ s$ のときだけ。]

    #strong[(3)]　#strong[仕切りがないとき]。もし、位置だけで1つに決まる関数 $Phi$ で $bold(v)_"Ⅱ" = -nabla Phi$ と書けたら、どの閉じた道の循環も0になるはずです。ところが、水路を反時計回りに1周する半径 $s$ の円では、循環は $(kappa \/ s) times 2 pi s = 2 pi kappa$ で、0ではありません。実際、角 $phi$ は1周すると $2 pi$ 増えるので、$-kappa phi$ は同じ点で違う値をとります。

    #strong[仕切りで切ったとき]。切ったあとの領域では、道は、$z$ 軸のまわりを1周できなくなります。残りの領域は $0 < phi < 2 pi$、$a < s < b$、$0 < z < h$ で、どんな閉じた道も1点まで縮められる、単連結な領域です。$phi$ が0から $2 pi$ までの1つの値に決まるので、$Phi = -kappa phi$ も1つに決まります。

    仕切りの、$phi = 0$ の側では $Phi = 0$、$phi = 2 pi$ の側では $Phi = -2 pi kappa$ です。差の大きさは $2 pi kappa$ で、水路を1周する循環と同じです。

    #strong[流れⅠ]。仕切りを横切らない扇形のふちを1周します。(2) の式で $g(s) = Omega s$ とすると、循環は $Omega Delta phi (s_2^2 - s_1^2)$ で、0ではありません。$-nabla Phi$ と書けるなら、どの閉じた道の循環も0のはずなので、切った領域の中でも書けません。流れⅡで困ったのは水路の穴ですが、流れⅠでは、どこでも回転が0でないことが理由です。

    #kotae[仕切りで切ると単連結になり、$phi$ が0から $2 pi$ までに決まる。両側の $Phi$ の差は $2 pi kappa$（1周の循環と同じ大きさ）。\ 流れⅠは、仕切りを横切らない扇形でも、循環が $Omega Delta phi (s_2^2 - s_1^2) != 0$ なので書けない。]

    #strong[(4)]　#strong[回転]。$bold(A)$ は $z$ 成分 $A_z = -kappa ln(s \/ a)$ だけをもち、$s$ だけの関数です。円筒座標の回転の式で0にならないのは、$hat(bold(phi))$ 成分の $-partial A_z \/ partial s$ だけです。
    $ op("rot") bold(A) = -(partial A_z) / (partial s) hat(bold(phi)) = kappa / s hat(bold(phi)) = bold(v)_"Ⅱ" $

    #strong[面積分]。断面の法線を $hat(bold(phi))$ とすると、面要素は $dif s dif z$ です。
    $ Q = integral_0^h integral_a^b kappa / s dif s dif z = kappa h ln (b / a) $

    #strong[$bold(A)$ の循環]。ストークスの定理から、断面を通る $bold(v)_"Ⅱ" = op("rot") bold(A)$ の流束は、断面の縁にそった $bold(A)$ の循環です。$bold(e)_z times hat(bold(s)) = hat(bold(phi))$ なので、法線 $hat(bold(phi))$ と右手の関係にある縁の向きは、$z$ の向きから $s$ の向きへ回る向きです。つまり、$s = a$ を上へ、水面を外へ、$s = b$ を下へ、底を内へ進みます。
    - 水面と底では、進む向きが $bold(A)$ に垂直なので、線積分は0です。
    - $s = a$ では、$ln(a \/ a) = 0$ から $A_z = 0$ なので、線積分は0です。
    - $s = b$ では、下へ $h$ だけ進むので、線積分は $-h A_z = kappa h ln(b \/ a)$ です。
    合わせて $kappa h ln(b \/ a)$ で、面積分と一致します。

    #kotae[$op("rot") bold(A)$ の $hat(bold(phi))$ 成分は $-partial A_z \/ partial s = kappa \/ s$。流量は、面積分でも、縁の $bold(A)$ の循環（$s = b$ を下る部分だけが残る）でも $Q = kappa h ln(b \/ a)$。]

    #strong[(5)]　#strong[$Omega$ を決める]。流れⅠの流量を、(4) と同じように面積分で求めます。
    $ integral_0^h integral_a^b Omega s dif s dif z = (Omega h (b^2 - a^2)) / 2 $
    これを $kappa h ln(b \/ a)$ と等しくおいて、$Omega = 2 kappa ln(b \/ a) \/ (b^2 - a^2)$ となります。

    #strong[運動エネルギー]。体積要素は $s dif s dif phi dif z$ で、$phi$ と $z$ の積分は $2 pi h$ を出すだけです。それぞれの流れで、$(1 \/ 2) rho v^2$ を積分します。
    $ K_"Ⅱ" &= rho / 2 dot 2 pi h integral_a^b kappa^2 / s^2 thin s dif s = pi rho h kappa^2 ln (b / a) \
      K_"Ⅰ" &= rho / 2 dot 2 pi h integral_a^b Omega^2 s^2 thin s dif s = (pi rho h Omega^2 (b^4 - a^4)) / 4 $
    比をとり、上の $Omega$ を入れます。$b^4 - a^4 = (b^2 - a^2)(b^2 + a^2)$ で約分します。
    $ K_"Ⅰ" / K_"Ⅱ" = (b^4 - a^4) / (4 kappa^2 ln(b \/ a)) dot (4 kappa^2 (ln(b \/ a))^2) / (b^2 - a^2)^2 = (b^2 + a^2) / (b^2 - a^2) ln (b / a) $

    #strong[$b = 2 a$ のとき]。比は $(5 \/ 3) times 0.693 = 1.155 approx 1.16$ です。流れⅠのほうが、約16%大きな運動エネルギーをもちます。

    グラフを描くために、壁での速さを求めます。流れⅡは、内側で $kappa \/ a$、外側で $kappa \/ (2 a)$ です。流れⅠは、$Omega = 2 kappa times 0.693 \/ (3 a^2) = 0.462 kappa \/ a^2$ なので、内側で $0.46 kappa \/ a$、外側で $0.92 kappa \/ a$ です（図3）。

    #zu([3], fig4, [$b = 2 a$ で、同じ流量の2つの流れの速さ。流れⅠ（橙の破線）は外側ほど速く、流れⅡ（青の実線）は内側ほど速い。流量は曲線の下の面積に比例するので、2つの面積は同じ。])

    #kotae[$Omega = 2 kappa ln(b \/ a) \/ (b^2 - a^2)$、$K_"Ⅰ" \/ K_"Ⅱ" = ln(b \/ a) (b^2 + a^2) \/ (b^2 - a^2)$。$b = 2 a$ で 1.16。グラフは図3。]

    #strong[(6)]　#strong[$bold(w)$ の性質]。$bold(v)$ も $bold(v)_"Ⅱ"$ も発散が0なので、$op("div") bold(w) = 0$ です。どちらの流れも、壁・底・水面を通り抜けないので、これらの面で $bold(w) dot hat(bold(n)) = 0$ です。発散が0で壁を通り抜けないので、流量はどの断面でも同じです。どちらの流れの流量も $Q$ なので、$bold(w)$ が断面を通る流量は0です。

    #strong[体積積分を面積分に直す]。仕切りで切った領域では、$bold(v)_"Ⅱ" = -nabla Phi$ と書けます。公式で $op("div") bold(w) = 0$ とすると、$nabla Phi dot bold(w) = op("div") (Phi bold(w))$ です。仕切りの厚さは無視できるので、体積積分の値は変わりません。ガウスの定理を使って
    $ integral bold(v)_"Ⅱ" dot bold(w) dif V = -integral op("div") (Phi bold(w)) dif V = -integral.surf Phi bold(w) dot hat(bold(n)) dif S $
    となります。右辺は、切った領域を囲む閉じた面の上の積分です。

    #strong[面ごとに調べる]。壁・底・水面では、$bold(w) dot hat(bold(n)) = 0$ なので面積分は0です。残るのは、仕切りの2つの側だけです（図4）。
    - $phi = 0$ の側では $Phi = 0$ なので、面積分は0です。
    - $phi = 2 pi$ の側では $Phi = -2 pi kappa$ で一定です。外向きの法線は $hat(bold(phi))$ なので、$integral Phi bold(w) dot hat(bold(n)) dif S$ は、$-2 pi kappa$ に、$bold(w)$ が断面を通る流量をかけたものです。流量は0なので、面積分は0です。

    #zu([4], fig3, [仕切り（赤。すき間を広げて描いた）で切った水路を上から見た図。緑の矢印は、切った領域の外向きの法線。仕切りの両側で $Phi$ の値が $2 pi kappa$ だけ違う。])

    こうして、$integral bold(v)_"Ⅱ" dot bold(w) dif V = 0$ が示せました。

    #strong[運動エネルギー]。$bold(v) = bold(v)_"Ⅱ" + bold(w)$ なので、$abs(bold(v))^2 = abs(bold(v)_"Ⅱ")^2 + 2 bold(v)_"Ⅱ" dot bold(w) + abs(bold(w))^2$ です。$rho \/ 2$ をかけて水全体で積分すると、まん中の項が消えます。
    $ K = K_"Ⅱ" + rho / 2 integral abs(bold(w))^2 dif V >= K_"Ⅱ" $
    等号が成り立つのは、右辺の積分が0のとき、つまりどこでも $bold(w) = bold(0)$ のときだけです。だから、流量が $Q$ の流れのうち、運動エネルギーがいちばん小さいのは、流れⅡだけです。

    #kotae[仕切りの $phi = 2 pi$ の側の面積分に負号をつけた項は、$2 pi kappa$ に「$bold(w)$ の流量」をかけたもので、流量が等しいから0。\ $K = K_"Ⅱ" + (rho \/ 2) integral abs(bold(w))^2 dif V$ なので、最小は $bold(w) = bold(0)$、つまり流れⅡだけ。]

    #strong[(7)]　流れⅡの速さ $kappa \/ s$ は、内側の壁で $5.0 \/ 5.0 = 1.0$~m/s、外側の壁で $5.0 \/ 10 = 0.50$~m/s です。流量と運動エネルギーには、(4) と (5) の式を使います。
    $ Q &= kappa h ln (b / a) = 5.0 times 1.0 times 0.693 approx 3.5 space "m"^3"/s" \
      K_"Ⅱ" &= pi rho h kappa^2 ln (b / a) = 3.14 times 10^3 times 1.0 times 5.0^2 times 0.693 approx 5.4 times 10^4 "J" $

    流れⅠの角速度は、(5) の式から次のとおりです。
    $ Omega = (2 times 5.0 times 0.693) / (10^2 - 5.0^2) = 6.93 / 75 = 0.0924 "rad/s" $
    外側の壁での速さは $0.0924 times 10 approx 0.92$~m/s です。運動エネルギーは、$b = 2 a$ なので (5) の比をかけて、$K_"Ⅰ" = 1.155 times 5.44 times 10^4 approx 6.3 times 10^4$~J です。

    #kotae[流れⅡ：内側 1.0 m/s、外側 0.50 m/s、$Q = 3.5 space "m"^3"/s"$、$K_"Ⅱ" = 5.4 times 10^4$~J。\ 流れⅠ：$Omega = 0.092$~rad/s、外側 0.92 m/s、$K_"Ⅰ" = 6.3 times 10^4$~J。]
  ]
  #verify(
    unit: [$kappa$ は速さ $times$ 長さで m²/s なので、$kappa h$ は m³/s で、流量の単位です。$rho h kappa^2$ は (kg/m³) $times$ m $times$ (m⁴/s²) $=$ kg·m²/s² で、エネルギーの単位 J です。],
    limit: [$b$ を $a$ に近づけて、$b = a (1 + epsilon)$ とします。$ln(b \/ a) approx epsilon$、$b^2 - a^2 approx 2 a^2 epsilon$、$b^2 + a^2 approx 2 a^2$ なので、$K_"Ⅰ" \/ K_"Ⅱ" -> 1$ です。細い水路では $s$ がほとんど変わらず、2つの流れは同じになります。],
    number: [(6) の結論を、流れⅠで確かめます。$b = 2 a$ のとき、$(rho \/ 2) integral abs(bold(v)_"Ⅰ" - bold(v)_"Ⅱ")^2 dif V$ を直接積分すると、次の式になります。
      $ pi rho h ((Omega^2 (b^4 - a^4)) / 4 - Omega kappa (b^2 - a^2) + kappa^2 ln 2) $
      $Omega = 0.4621 kappa \/ a^2$ を入れると、$pi rho h kappa^2$ の $0.8008 - 1.3863 + 0.6931 = 0.1076$ 倍です。$K_"Ⅱ"$ は $pi rho h kappa^2$ の0.6931倍なので、割ると0.155です。(5) の比 1.155 から1を引いた値と一致します。],
  )
  #pitfall[
    #slip([(1) で、羽根車は円を描いて運ばれるから、1周で1回転するとする], [中心が円を描くことと、十字の向きが変わることは別です。], [流れⅡだけで試します。回転が0なので、角速度は0のはずです。腕で見ても、円にそった腕は角速度 $kappa \/ s^2$、半径の向きの腕は $-kappa \/ s^2$ で回され、平均が0になることで気づけます。])
    #slip([(5) の運動エネルギーで、体積要素の $s$ を忘れる], [外側の輪ほど長く、水が多いので、$s dif s$ で積分します。], [$b = 2 a$ の比が $(7 \/ 3) times 0.462^2 \/ 0.5 = 0.996$ となり、流れⅠのほうが小さくなります。(6) の結論と合わないことで気づけます。])
    #slip([(6) で、仕切りの面を忘れて「水は面を通り抜けないから0」とする], [仕切りは実際の壁ではなく、水はそこを通り抜けます。], [流量の条件を使わずに終わってしまいます。$bold(v) = 2 bold(v)_"Ⅱ"$ とすると $bold(w) = bold(v)_"Ⅱ"$ で、積分は0になりません。この例を試すと気づけます。])
  ]
  #further[
    (6) では、水路が円い輪であることを、ほとんど使っていません。どんな形の輪でも、渦なしで壁を通り抜けない流れがあれば、それが同じ流量の中で運動エネルギーのいちばん小さい流れです。渦なしで湧き出しのない流れは、第59巻第6節「ポテンシャル流」でくわしく調べます。
  ]
]
