#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：距離あたりのエネルギー（内側の表面で1）。左から、平行板（一定）、同軸（a/s、b = 4a）、球（(R/r)²）。塗った部分が全体の半分
#let k04-panel(ox, g, x0, xh, x1, sx, xl, ticks, open: false) = {
  import cetz.draw: *
  let sy = 2.1
  let P(x, y) = (ox + (x - x0) * sx, y * sy)
  let n = 40
  let pts = range(n + 1).map(i => { let x = x0 + (xh - x0) * i / n; P(x, g(x)) })
  line(P(x0, 0), ..pts, P(xh, 0), close: true, fill: c.blue-l, stroke: none)
  line(..range(81).map(i => { let x = x0 + (x1 - x0) * i / 80; P(x, g(x)) }), stroke: (paint: c.blue, thickness: 1.5pt))
  if not open { line(P(x1, 0), P(x1, g(x1)), stroke: (paint: c.blue, thickness: 0.8pt)) }
  line(P(xh, 0), P(xh, g(xh)), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.15, 0), (ox + (x1 - x0) * sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, 0), (ox, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + (x1 - x0) * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((ox - 0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  for (x, t, col) in ticks { content((ox + (x - x0) * sx, -0.1), anchor: "north", lab(size: 8pt, fill: col, t)) }
  content((ox + (xh - x0) * sx / 2, 0.2), anchor: "south", lab(size: 8pt, fill: c.blue)[半分])
}
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  k04-panel(0, x => 1, 0, 1.5, 3, 0.95, [距離], ((0, [0], c.sub), (1.5, [$d \/ 2$], c.orange), (3, [$d$], c.sub)))
  k04-panel(4.75, x => 1 / x, 1, 2, 4, 0.95, [$s$], ((1, [$a$], c.sub), (2, [$2 a$], c.orange), (4, [$b = 4 a$], c.sub)))
  k04-panel(9.5, x => 1 / (x * x), 1, 2, 4.4, 0.95, [$r$], ((1, [$R$], c.sub), (2, [$2 R$], c.orange), (3, [$3 R$], c.sub), (4, [$4 R$], c.sub)), open: true)
  content((1.45, -0.95), lab[(a) 平行板])
  content((6.2, -0.95), lab[(b) 同軸円筒])
  content((11.1, -0.95), lab[(c) 導体球])
})

#solution([4], level: "kihon", title: [エネルギーの半分は、どこまでにあるか], aim: [エネルギー密度に、その場所の殻の体積をかけて足すこと。電場の弱まり方と、殻の広がり方の競争で、エネルギーの置き場所を読むこと。], fuda: "18-3", back: [第3節の電場のエネルギー密度と、球殻ごとの足し算])[
  #plan[エネルギー密度 $u$ に、薄い殻の体積（球では $4 pi r^2 dif r$、長さ $ell$ の円筒では $2 pi s ell dif s$）をかけて足します。割合を求めるので、共通の係数は最後に約分されます。(3) では、足す前の「殻1枚分」のグラフを描きます。グラフの下の面積が、エネルギーです。]
  #solve[
    #strong[(1)]　導体球の中では電場が0で、エネルギーはありません。外の電場は $Q \/ (4 pi epsilon_0 r^2)$ なので、半径 $r$、厚さ $dif r$ の殻のエネルギーは
    $ u times 4 pi r^2 dif r = epsilon_0 / 2 (Q / (4 pi epsilon_0 r^2))^2 times 4 pi r^2 dif r = Q^2 / (8 pi epsilon_0) (dif r) / r^2 $
    です。距離 $r$ までの和は、積分する変数を $r'$ と書いて（微分の印ではありません）
    $ Q^2 / (8 pi epsilon_0) integral_R^r (dif r') / r'^2 = Q^2 / (8 pi epsilon_0) (1 / R - 1 / r) $
    です。$r -> infinity$ とすると、全体は $Q^2 \/ (8 pi epsilon_0 R)$ です。割り算をすると、割合は $1 - R \/ r$ になります。

    半分になるのは $R \/ r = 1 \/ 2$、9割になるのは $R \/ r = 1 \/ 10$ のときです。
    #kotae[割合は $1 - R \/ r$。半分は $2 R$ まで、9割は $10 R$ まで。]

    #strong[(2)]　長さ $ell$ の部分で、半径 $s$、厚さ $dif s$ の円筒の殻のエネルギーは
    $ u times 2 pi s ell dif s = epsilon_0 / 2 (lambda / (2 pi epsilon_0 s))^2 times 2 pi s ell dif s = (lambda^2 ell) / (4 pi epsilon_0) (dif s) / s $
    です。$1 \/ s$ の積分は対数なので、$a$ から $s$ までの和は $ln (s \/ a)$ に、全体は $ln (b \/ a)$ に比例します。割合は $ln (s \/ a) \/ ln (b \/ a)$ です。これを $1 \/ 2$ とおくと
    $ ln s / a = 1 / 2 ln b / a = ln sqrt(b / a) quad "より" quad s = a sqrt(b / a) = sqrt(a b) $
    です。$a = 0.50$~mm、$b = 2.0$~mm では、$sqrt(0.50 times 2.0) = 1.0$~mm です。

    体積は断面積に比例するので、$s$ までの空間の割合は、$s^2 = a b$ を入れて
    $ (s^2 - a^2) / (b^2 - a^2) = (a (b - a)) / ((b + a) (b - a)) = a / (a + b) = 0.50 / 2.50 = 0.20 $
    です。あいだの体積の2割に、エネルギーの半分があります。
    #kotae[軸から $sqrt(a b) = 1.0$~mm まで。その空間は、あいだの体積の $a \/ (a + b) = 0.20$。]

    #strong[(3)]　(1) と (2) の途中の式から、半径あたりのエネルギーは、球では $1 \/ r^2$、同軸円筒では $1 \/ s$ に比例します。内側の表面での値を1とすると、球は $(R \/ r)^2$、同軸円筒は $a \/ s$ です。$b = 4 a$ なので、同軸円筒の半分の距離は $sqrt(a b) = 2 a$ です。グラフは図1の (b)(c) です。平行板コンデンサーでは電場が一様なので、距離あたりのエネルギーはどこでも同じで、半分は間隔のちょうどまん中までにあります（図1(a)）。

    違いは、電場の弱まり方から出てきます。平行板では、電場の流線は平行なままで、混み方が変わりません。円筒や球では、流線が外へ行くほど広がります。電場は、円筒では $1 \/ s$、球では $1 \/ r^2$ に比例して弱まり、エネルギー密度はその2乗の $1 \/ s^2$、$1 \/ r^4$ で弱まります。

    一方、殻の体積は、外へ行くほど $s$、$r^2$ に比例して大きくなります。けれども、エネルギー密度の弱まり方のほうが速いので、かけ合わせても $1 \/ s$、$1 \/ r^2$ で減り、エネルギーは内側にかたよります。
    #kotae[図1。球は $(R \/ r)^2$、同軸円筒は $a \/ s$。\ 外へ行くほど、殻の体積の増え方より、電場の2乗の弱まり方のほうが速いから。]
  ]
  #zu([1], fig-k04, [距離あたりのエネルギー（内側の表面での値を1とした。平行板では、片方の板からの距離で測る）。塗った部分が、全体の半分。(a) 平行板は一定。(b) 同軸円筒（$b = 4 a$）は $1 \/ s$ に比例。(c) 導体球は $1 \/ r^2$ に比例し、右へどこまでも続く。])
  #verify(
    limit: [同軸円筒のすき間 $d = b - a$ が、$a$ よりずっと小さいとします。すると、半分の距離は
      $ sqrt(a b) = a sqrt(1 + d / a) approx a + d / 2 $
      で、すき間のまん中に近づきます。体積の割合 $a \/ (a + b)$ も $1 \/ 2$ に近づきます。すき間がせまいと、曲がりが見えなくなり、平行板に戻ります。],
    number: [同軸円筒のエネルギー密度は $1 \/ s^2$ に比例するので、導線の表面では、外の円筒のところの $(b \/ a)^2 = 4^2 = 16$ 倍です。半径あたりのエネルギーでは、体積の分だけ差が縮まり、$b \/ a = 4$ 倍です。図1(b) の右の端の高さが、左の端の $1 \/ 4$ になっています。],
  )
  #pitfall[
    #slip([$1 \/ s$ のグラフの半分の位置を、半径の平均 $(a + b) \/ 2$ とする], [半分に分けるのは、距離ではなく、グラフの下の面積です。], [$s = 1.25$~mm を (2) の割合の式に入れると $ln 2.5 \/ ln 4 approx 0.66$ で、もう半分をこえています。])
    #slip([球で、$u$ をそのまま $dif r$ で積分する], [$u$ は体積あたりなので、殻の体積 $4 pi r^2 dif r$ をかけてから足します。], [$u dif r$ の単位は J/m² で、エネルギーになりません。割合は $1 - (R \/ r)^3$ になり、半分の距離が $1.26 R$ と、短く出てしまいます。])
  ]
  #further[長い1本の導線だけ（$b -> infinity$）では、$ln (b \/ a)$ が限りなく大きくなり、長さあたりのエネルギーも限りなく大きくなります。$1 \/ s$ の弱まり方では、距離を2倍にするたびに同じ量が足され、和が止まりません。球の $1 \/ r^2$ なら、遠くまで足しても有限です。]
]
