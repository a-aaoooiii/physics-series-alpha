#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.2 は、小さな双極子2つのエネルギーから、引き合うか反発するかを決める。第5節・確認問題5.3・6.3 は、ソレノイドの軸の上と軸の近くの磁場。ここは、長い磁石を双極子の積み重ねとみて、外のどの点でも両端だけで決まる磁場を導き、近くの逆2乗から遠くの4乗までの力をつなぐ。

#let odot(p, r: 0.07, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.7pt))
  circle(p, radius: r * 0.3, fill: col, stroke: none)
}
#let otimes(p, r: 0.07, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.7pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.7pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.7pt))
}
// 横向きに描いたソレノイド（z 軸を右向き）。+z の側から見て反時計回りの電流は、紙面の上側で手前向き（⊙）、下側で奥向き（⊗）。
// （z 軸を右、x 軸を上にとると、e_y = e_z × e_x は手前向き。x > 0 の側の e_φ は e_y）
#let sol(x0, x1, n: 14, b: 0.16) = {
  import cetz.draw: *
  rect((x0, -b), (x1, b), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.6pt))
  for k in range(n) {
    let x = x0 + (k + 0.5) * (x1 - x0) / n
    odot((x, b), r: 0.055)
    otimes((x, -b), r: 0.055)
  }
}
// 図1：左 (1) 1本の細いソレノイドと点 P、右 (3) 同じ軸に並べた2本
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (1)
  line((-0.55, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  sol(0, 3.0)
  let p = (3.7, 1.6)
  arr((3.0, 0), p, color: c.blue, w: 0.9pt)
  arr((0, 0), p, color: c.blue, w: 0.9pt)
  circle(p, radius: 0.055, fill: c.ink, stroke: none)
  content((p.at(0) + 0.1, p.at(1) + 0.05), anchor: "west", lab(size: 8.5pt)[P])
  content((3.5, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(u)_+$])
  content((1.55, 0.86), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$bold(u)_-$])
  line((0, -0.5), (3.0, -0.5), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((1.5, -0.56), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$L$])
  content((1.9, -1.25), lab(size: 8.5pt)[(1) 1本のソレノイドと点 P])
  // (3)
  let ox = 6.3
  line((ox - 0.25, 0), (ox + 5.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 5.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  sol(ox, ox + 1.9, n: 9)
  sol(ox + 2.7, ox + 4.6, n: 9)
  for (a, b, t) in ((0, 1.9, [$L$]), (1.9, 2.7, [$d$]), (2.7, 4.6, [$L$])) {
    line((ox + a, -0.5), (ox + b, -0.5), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content((ox + (a + b) / 2, -0.56), anchor: "north", lab(size: 8.5pt, fill: c.sub, t))
  }
  content((ox + 2.3, -1.25), lab(size: 8.5pt)[(3) 同じ軸に並べた2本])
})

#problem([5], level: "hatten", title: [磁石の両端は、なぜ「極」に見えるのか], fuda: "19-5, 19-6, 19-10, 17-10", time: [70分], types: ([長い計算], [説明]))[
  断面積 $S$、長さ $L$ の、まっすぐで細いソレノイドがあります。長さあたり $n$ 回の割合で導線が巻いてあり、一定の電流 $I$ が流れます。細いソレノイドは、棒磁石と同じはたらきをします。断面の大きさは、$L$ や、磁場を調べる点までの距離、下のすき間 $d$ よりずっと小さいとします。ソレノイドの軸を $z$ 軸とし、電流は、$z$ 軸の正の側から見て反時計回りとします。$kappa = n I S$ とおきます。$z$ の大きいほうの端を右の端、小さいほうの端を左の端と呼びます（図1では $z$ 軸を右向きに描いています）。

  #zu([1], fig1, [(1) 右の端と左の端から点 P へ向かうベクトルを、$bold(u)_+$、$bold(u)_-$ とする。(3) 同じソレノイドを2本、すき間 $d$ をあけて並べる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ソレノイドを、小さな円電流が軸にそって並んだものとみます。ソレノイドの外の点 P の磁場 $bold(B)$ を、$kappa$ と、両端から P へ向かうベクトル $bold(u)_+$、$bold(u)_-$ で表しなさい。途中の巻き線を表す項が残らない理由も述べなさい。],
    [(2)　(1) の式の磁場について、右の端だけを囲む閉じた面から出ていく流束を求めると、0になりません。その値を求めなさい。磁場には湧き出しがないことと矛盾しない理由を、流束の値を使って説明しなさい。],
    [(3)　同じソレノイドをもう1本、同じ軸の上に、電流の回る向きをそろえて、すき間 $d$ をあけて並べます。2本が及ぼし合う力の向きと大きさを求めなさい。力は、$d$ が $L$ よりずっと小さいときと、ずっと大きいときに、それぞれ $d$ の何乗に反比例しますか。$n I = 1.0 times 10^6$~A/m、$S = 1.0 space "cm"^2$、$d = 5.0$~cm で、$L$ がこれよりずっと長いときの力の大きさを求めなさい（$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$）。最後に、磁石を「2つの極」とみてよいのはどんなときか、「1つの双極子」とみてよいのはどんなときかを説明しなさい。],
  )
]
