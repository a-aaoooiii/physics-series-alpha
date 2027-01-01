#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：表の回数から求めた U/(k_B T)（点と、点をつなぐ曲線）と、底の近くの放物線（破線）
#let fig-well = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let data = ((-60, 271), (-50, 1213), (-40, 2000), (-30, 1213), (-20, 271), (-10, 80), (0, 37), (10, 110), (20, 446), (30, 650), (40, 736), (50, 650), (60, 446), (70, 239), (80, 100))
  let (sx, sy) = (0.068, 0.95)
  let P(x, u) = (x * sx, u * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  let xl = -72
  line(P(xl, 0), (92 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(xl, 0), (xl * sx, 4.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((92 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（nm）])
  content((xl * sx, 4.75 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$U \/ (k_upright(B) T)$])
  for x in (-60, -40, -20, 0, 20, 40, 60, 80) {
    line((x * sx, 0), (x * sx, -0.08), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  for u in (0, 1, 2, 3, 4) {
    line((xl * sx, u * sy), (xl * sx - 0.08, u * sy), stroke: st)
    content((xl * sx - 0.14, u * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#u$])
    if u > 0 { line((xl * sx, u * sy), (86 * sx, u * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  }
  // 底の近くの放物線
  curve(x => P(x, 0.5 * calc.pow((x + 40) / 10, 2)), -66, -14, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  curve(x => P(x, 1 + 0.5 * calc.pow((x - 40) / 20, 2)), -7, 85, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  let pts = data.map(d => P(d.at(0), calc.ln(2000 / d.at(1))))
  catmull(..pts, tension: 0.5, stroke: 1.2pt + c.ink)
  for p in pts { circle(p, radius: 0.06, fill: c.ink, stroke: none) }
  content(P(-46, 3.35), anchor: "center", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[$k_"左"$ の放物線]))
  content(P(52, 3.35), anchor: "center", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.orange)[$k_"右"$ の放物線]))
  content(P(0, 4.12), anchor: "south", lab(size: 8pt)[山 $4.0$])
  content(P(40, 0.86), anchor: "north", lab(size: 8pt)[右の底 $1.0$])
})

#solution([2], level: "hyojun", title: [見た場所の記録から、見えない力を描く], aim: [ボルツマン因子を逆に使い、いた回数からポテンシャルエネルギーと力を読みとること。どこにいやすいかが、谷の深さと広さの両方で決まることを確かめること。], fuda: "36-1, 36-5", back: [第1節の古典的な系の確率、第5節の2乗の項とガウス積分])[
  #plan[
    ボルツマン因子は、ポテンシャルエネルギーから確率を求める式です。ここでは逆に、確率（回数）の対数をとって、ポテンシャルエネルギーを求めます。底の近くの形からばね定数が、傾きから力が読めます。

    谷にいる割合は、底の1点ではなく、谷全体を足したもので決まります。(3) では、このことに注目します。
  ]
  #solve[
    #strong[(1)]　粒を系、まわりの水を温度 $T$ の熱浴とみます。粒のエネルギーは、運動エネルギーと $U(x)$ の和です。運動エネルギーの部分は $x$ によらないので、粒が $x$ の近くの決まった幅の区切りにいる確率は $ee^(-U(x) \/ (k_upright(B) T))$ に比例します。長い記録では、回数はこの確率に比例するので、比例の定数を $A$ として
    $ n(x) = A ee^(-U(x) \/ (k_upright(B) T)) $
    です。両辺の対数をとって $U$ について解くと、$U(x) = -k_upright(B) T ln n(x) + k_upright(B) T ln A$ で、最後の項は $x$ によらない定数です。

    定数は、左の底（$n = 2000$）で $U = 0$ となるように選びます。
    $ U(x) / (k_upright(B) T) = ln 2000 - ln n(x) = ln 2000 / n(x) $
    表の回数を入れると、$x = -60$~nm から順に
    $ 2.00, thin 0.50, thin 0, thin 0.50, thin 2.00, thin 3.22, thin 3.99, thin 2.90, thin 1.50, thin 1.12, thin 1.00, thin 1.12, thin 1.50, thin 2.12, thin 3.00 $
    です。グラフは図1のようになります。

    なお、この $U$ は、水の分子の細かい動きをならしたあとの、粒の位置だけのエネルギーです。温度を変えなければ、ふつうのポテンシャルエネルギーと同じように使えます。
    #zu([1], fig-well, [表の回数から求めた $U \/ (k_upright(B) T)$（点と実線）。破線は、それぞれの底の近くに合わせた放物線。右の谷は、左より浅くて広い。])
    #kotae[$U \/ (k_upright(B) T) = ln (2000 \/ n)$（図1）。山の高さは 4.0、右の底の高さは 1.0（左の底から、$k_upright(B) T$ を単位として）。]

    #strong[(2)]　左の谷では、底から 10 nm 離れると、左右どちらでも $U$ が $0.50 k_upright(B) T$ だけ増えます。$k (x - x_0)^2 \/ 2$ に入れると
    $ 1 / 2 k_"左" (10 times 10^(-9) "m")^2 = 0.50 k_upright(B) T $
    なので
    $ k_"左" = (4.14 times 10^(-21)) / (1.0 times 10^(-16)) "N/m" approx 4.1 times 10^(-5) "N/m" $
    です。20 nm 離れた $x = -60$~nm で $2.00$ になっているので、放物線とみてよいことも確かめられます。

    右の谷では、底から 20 nm 離れて、やっと $1.50 - 1.00 = 0.50$ だけ増えます。距離が2倍なので、ばね定数は4分の1です。
    $ k_"右" = (4.14 times 10^(-21)) / (4.0 times 10^(-16)) "N/m" approx 1.0 times 10^(-5) "N/m" $

    力は $-upright(d) U \/ upright(d) x = -k_"左" (x - x_0)$ です。$x = -50$~nm では $x - x_0 = -10$~nm なので、力は $+x$ の向き、つまり底へ押しもどす向きで、大きさは
    $ 4.14 times 10^(-5) times 10 times 10^(-9) "N" approx 4.1 times 10^(-13) "N" $
    です。目に見えない小さな力が、回数の表だけから読めました。
    #kotae[$k_"左" approx 4.1 times 10^(-5)$~N/m、$k_"右" approx 1.0 times 10^(-5)$~N/m。力は $+x$ の向き（底の向き）に約 $4.1 times 10^(-13)$~N。]

    #strong[(3)]　表の回数を足すと、$x < 0$ が 5048 回、$x = 0$ が 37 回、$x > 0$ が 3377 回です。右にいる割合は
    $ 3377 / (5048 + 37 + 3377) approx 0.40 $
    です。一方、底の深さの差 $1.0 k_upright(B) T$ だけで考えると、右と左の比は $ee^(-1.0) approx 0.37$ なので、割合は $0.37 \/ (1 + 0.37) approx 0.27$ になります。実際には、右にいる割合がずっと大きいのです。

    くい違うのは、底の1点の確率だけをくらべたからです。谷にいる確率は、谷の中の場所をすべて足したものです。右の谷は底が高い代わりに広く、低いエネルギーでいられる場所がたくさんあります。

    広さを入れて、予想を直します。それぞれの谷を放物線とみて、ボルツマン因子を足す（積分する）と、ガウス積分から
    $ integral_(-infinity)^infinity ee^(-U_"底" \/ (k_upright(B) T)) ee^(-k (x - x_0)^2 \/ (2 k_upright(B) T)) dif x = ee^(-U_"底" \/ (k_upright(B) T)) sqrt((2 pi k_upright(B) T) / k) $
    です（$U_"底"$ は底の高さ）。平方根が谷の広さを表し、$1 \/ sqrt(k)$ に比例します。右と左の比は
    $ ee^(-1.0) sqrt(k_"左" / k_"右") approx 0.368 times 2 = 0.736 $
    なので、右にいる割合は $0.736 \/ 1.736 approx 0.42$ です。記録の 0.40 に近い値になりました。残りの小さな差は、右の谷が広いために、すそが山にかかって切れることなどによります。
    #kotae[記録では 0.40、深さだけの予想では 0.27。右の谷は2倍広いので、広さも入れると 0.42 になり、記録に近づく。]

    #strong[(4)]　平衡の確率は $ee^(-U \/ (k_upright(B) T))$ に比例し、抵抗の係数 $b$ は入っていません。温度と光の力が同じなら、$U$ も同じです。したがって、(1) のグラフも (3) の割合も変わりません。

    変わるのは、動く速さです。同じ力を受けたときの速さ（力を $b$ で割ったもの）は半分になります。水にたたかれて広がる速さも、拡散係数が $D = k_upright(B) T \/ b$ なので半分です。粒の動きは、どこでも同じように2倍ゆっくりになり、谷から谷へ移る頻度はおよそ半分になります。平衡の分布を見るには、2倍長く記録しなければなりません。
    #kotae[グラフと割合は変わらない（平衡の確率は $U$ と $T$ だけで決まる）。谷から谷へ移る頻度は、およそ半分になる。]
  ]
  #verify(
    unit: [ばね定数は、J を m² で割ったものです。J は N·m なので、N/m になります。力は N/m に m をかけて N です。],
    limit: [もし2つの谷の広さが同じ（$k_"左" = k_"右"$）なら、(3) の比は $ee^(-1.0)$ だけになり、深さだけの予想に戻ります。],
    number: [等分配則では、左の谷の中のゆれの幅は $sqrt(k_upright(B) T \/ k_"左")$ です。(2) の値を入れるとちょうど 10 nm で、表で回数が $ee^(-1 \/ 2) approx 0.61$ 倍（2000 回から 1213 回）になる距離と一致します。],
  )
  #pitfall[
    #slip([$U = +k_upright(B) T ln n$ として、いた回数の多いところを山に描く], [粒は、エネルギーの低いところに多くいます。対数の前には、負の符号がつきます。], [$x = -50$~nm での力が底から遠ざかる向きになり、粒がそこに集まる理由がなくなります。])
    #slip([(2) で2分の1を落とし、$k (10 "nm")^2 = 0.50 k_upright(B) T$ とする], [ばねのエネルギーは $k (x - x_0)^2 \/ 2$ です。], [$k_"左" approx 2.1 times 10^(-5)$~N/m となり、等分配則のゆれの幅が約 14 nm になって、表の広がりと合いません。])
    #slip([(3) で、広さの比をばね定数の比の4倍とする], [谷の広さはガウス積分の値で、$1 \/ sqrt(k)$ に比例します。距離で見ると2倍です。], [右の割合が 0.60 になり、回数の多い左右が入れかわってしまいます。])
  ]
  #further[
    平衡では、左から右へ移る回数と、右から左へ移る回数が等しくなります。そのため、1回に谷にとどまる時間の平均は、いる割合に比例します。この粒は、左の谷に、右の約 $0.60 \/ 0.40 = 1.5$ 倍長くとどまります。
  ]
]
