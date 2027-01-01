#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つの時刻に効く部分。P を中心とする半径 ct の円（青の破線）の内側にある輪の部分（橙の太線）。1b = 0.95 cm
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.95
  let panel(ox, T, half, gam, ttl, sub) = {
    let P = (ox + 2 * b, 0)
    circle((ox, 0), radius: b, stroke: (paint: c.line, thickness: 1.2pt))
    if half > 0deg {
      arc((ox, 0), start: -half, stop: half, radius: b, anchor: "origin", stroke: (paint: c.orange, thickness: 3pt))
    }
    arc(P, start: 180deg - gam, stop: 180deg + gam, radius: T * b, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
    circle((ox, 0), radius: 0.035, fill: c.ink, stroke: none)
    content((ox + 0.07, -0.03), anchor: "north-west", lab(size: 8pt)[O])
    circle(P, radius: 0.055, fill: c.blue, stroke: none)
    content((P.at(0) + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[P])
    content((ox + 0.5 * b, -1.45), anchor: "north", lab(size: 8.5pt, ttl))
    content((ox + 0.5 * b, -1.9), anchor: "north", lab(size: 8pt, fill: c.sub, sub))
  }
  panel(0, 1, 0deg, 62deg, [$c t = b$], [いちばん近い点に触れる])
  arr((2 * 0.95, 0), (0.98, 0), color: c.blue, w: 0.7pt, s: 0.4)
  content((1.45, 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[$c t$])
  panel(4.7, calc.sqrt(5), 90deg, 36deg, [$c t = sqrt(5) b$], [P の側のちょうど半分])
  line((4.7, 0.95), (4.7, -0.95), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  panel(9.4, 3, 180deg, 25deg, [$c t = 3 b$], [輪の全体])
})

// 図3：A_y の時間変化。縦軸の単位は μ0 I0/(4π)。A(T) = 2∫_0^α cosφ/√(5−4cosφ) dφ、cosα = (5 − T²)/4、T = ct/b
#let ay(T) = {
  if T <= 1 { return 0 }
  let ca = (5 - T * T) / 4
  let al = if ca <= -1 { calc.pi } else { calc.acos(ca).rad() }
  let n = 60
  let s = 0
  for i in range(n) {
    let f = (i + 0.5) / n * al
    s += calc.cos(f) / calc.sqrt(5 - 4 * calc.cos(f))
  }
  2 * s * al / n
}
#let fig-k01b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 1.0
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.7, sx: sx, sy: sy, xl: [$t$], yl: [$A_y$])
  let s5 = calc.sqrt(5)
  for (v, lb) in ((1, [$b \/ c$]), (s5, [$sqrt(5) b \/ c$]), (3, [$3 b \/ c$])) {
    line((v * sx, 0), (v * sx, 1.75 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, lb))
  }
  line((0, 0), (sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  curve(u => { let T = 1 + (s5 - 1) * u * u; (T * sx, ay(T) * sy) }, 0, 1, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(u => { let T = 3 - (3 - s5) * u * u; (T * sx, ay(T) * sy) }, 0, 1, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  line((3 * sx, ay(3) * sy), (4 * sx, ay(3) * sy), stroke: (paint: c.blue, thickness: 1.4pt))
  content(((1 + s5) / 2 * sx, 0.45), lab(size: 8pt, fill: c.red)[$E_y < 0$])
  content(((3 + s5) / 2 * sx, 0.45), lab(size: 8pt, fill: c.green)[$E_y > 0$])
  content((3.52 * sx, 0.45), lab(size: 8pt, fill: c.sub)[$E_y = 0$])
  content((0.5 * sx, 0.45), lab(size: 8pt, fill: c.sub)[$E_y = 0$])
})

#solution([1], level: "kihon", title: [スイッチを入れた輪の知らせ：いつ始まり、いつ終わるか], display: [スイッチを入れた輪の知らせ：\ いつ始まり、いつ終わるか], aim: [遅れた時刻の条件を「どの部分が積分に入るか」の図に直し、ポテンシャルと電場の変わり方を、計算せずに読むこと。], fuda: "28-1", back: [第1節の遅延ポテンシャルと、時刻0に電流を流し始めた導線])[
  #plan[$I(t - R \/ c)$ が0でないのは、遅れた時刻 $t - R \/ c$ が0より大きいところだけです。この条件を $R < c t$ と書き直すと、P を中心とする半径 $c t$ の円の内側、という図になります。あとは、円が広がるにつれて新しく加わる部分が、$A_y$ を増やすか減らすかを、電流の向きから読みます。]
  #solve[
    #strong[(1)]　輪の、P から距離 $R$ の部分が時刻 $t$ の積分に入るとき、使うのは遅れた時刻 $t - R \/ c$ の電流です。電流は時刻0より前には0なので
    $ t - R / c > 0, quad "つまり" quad R < c t $
    の部分だけが積分に入ります。それより遠い部分からは、電流が流れ始めた知らせが、まだ P に届いていません。

    輪の点のうち、P にいちばん近いのは $x = b$ の点（距離 $b$）、いちばん遠いのは $x = -b$ の点（距離 $3 b$）です。$y$ 軸の上の点 $(0, plus.minus b)$ から P までの距離は、直角三角形の斜辺で
    $ sqrt((2 b)^2 + b^2) = sqrt(5) b $
    です。P からの距離は、$x = b$ の点から輪にそって $x = -b$ の点まで回るあいだ、増え続けます。そこで、積分する部分は図2のようになります。$c t = sqrt(5) b$ では、円が $y$ 軸の上の2点を通るので、輪の $x > 0$ の半分（P の側の半分）が積分に入ります。

    #zu([2], fig-k01a, [青の破線は P を中心とする半径 $c t$ の円の一部、橙の太線は、その内側にある輪の部分。])
    #kotae[$t - R \/ c > 0$ の部分だけが電流 $I_0$ として積分に入るから。\ $c t = b$ では触れるだけ、$sqrt(5) b$ では P の側の半分、$3 b$ では輪の全体（図2）。]

    #strong[(2)]　$phi = 0$ なので、電場は $bold(A)$ が変わっているあいだだけ現れます。$t < b \/ c$ では、輪のどの部分も積分に入らず $bold(A) = bold(0)$ です。$t > 3 b \/ c$ では、輪の全体がいつも同じ $I_0$ で積分に入るので、$bold(A)$ は一定です。

    そのあいだは、新しい部分が次々に加わるので、$bold(A)$ が変わります。$b \/ c = 0.30 \/ (3.0 times 10^8)$~s $= 1.0 times 10^(-9)$~s なので、値は次のようになります。
    $ b / c = 1.0 "ns", quad (sqrt(5) b) / c approx 2.2 "ns", quad (3 b) / c = 3.0 "ns" $
    #kotae[$b \/ c < t < 3 b \/ c$ のあいだ。$b = 0.30$~m なら 1.0 ns から 3.0 ns まで。\ $c t = sqrt(5) b$ となるのは約 2.2 ns。]

    #strong[(3)]　図1で、$x$ 軸をはさんで上下に対称な2つの部分は、P からの距離が同じなので、同時に積分に入り、$1 \/ R$ の重みも同じです。2つの部分の電流は、$x$ 成分が逆向き、$y$ 成分が同じ向きです。足すと $x$ 成分が消え、$y$ 成分だけが残るので、$bold(A)$ は $y$ 軸に平行です。

    電流の $y$ 成分は、輪の $x > 0$ の半分で正、$x < 0$ の半分で負です。円が広がるにつれて、$A_y$ は次のように変わります。
    - $b \/ c < t < sqrt(5) b \/ c$：加わるのは $x > 0$ の部分だけで、$A_y$ は0から増えます。
    - $sqrt(5) b \/ c < t < 3 b \/ c$：加わるのは $x < 0$ の部分で、$A_y$ は最大の値から減ります。
    - $t > 3 b \/ c$：$A_y$ は一定です。

    最後の一定値は正です。$y$ 軸をはさんで左右に対称な2つの部分は、電流の $y$ 成分の大きさが同じで逆向きですが、$x > 0$ の部分のほうが P に近く、$1 \/ R$ が大きいからです。

    電場は $E_y = -partial A_y \/ partial t$ です。$A_y$ が増えるあいだは負、減るあいだは正なので、向きは $t = sqrt(5) b \/ c$ で逆になります（図3）。

    #zu([3], fig-k01b, [$A_y$ の時間変化（式を数値で積分して描いた）。最後の一定値は、最大の値の約0.55倍。])
    #kotae[$x$ 軸をはさんで対称な部分で、電流の $x$ 成分が打ち消し合うから。\ $A_y$ は $t = sqrt(5) b \/ c$ まで増え、$3 b \/ c$ まで減って、正の一定値に落ち着く。\ 電場は、はじめ $-y$ の向き（近い側の電流と逆）、$t = sqrt(5) b \/ c$ からは $+y$ の向き。]
  ]
  #verify(
    limit: [P を中心 O に近づけると、輪のどの部分までの距離も $b$ になり、知らせの始まりと終わりが、どちらも $b \/ c$ にそろいます。知らせが $2 b \/ c$ のあいだ続くのは、輪の両側までの距離に $2 b$ の差があるからです。],
    other: [$A_y$ は0から始まって正の値で終わるので、$E_y$ を時間で積分した値は負です。図3で、上がった高さより下がった高さのほうが小さいことと合います。],
  )
  #pitfall[
    #slip([積分する部分が半分になるのは、$c t = 2 b$（中心 O までの距離）のときとする], [半径 $2 b$ の円は O を通りますが、輪の上では、$y$ 軸の上の点より P に近いところまでしか届きません。], [$b = 0.30$~m で 2.0 ns となります。図に描くと、このとき積分に入るのは、輪の約42%（P の側の半分より短い部分）だとわかります。])
    #slip([電流が流れ続けているのだから、電場も続くとする], [電場をつくるのは $bold(A)$ の変化です。知らせが輪の全体から届き終わると、$bold(A)$ は変わりません。], [電場が続くなら、$A_y$ は変わり続けるはずです。$t > 3 b \/ c$ に、新しく積分に入る部分があるかをさがすと、1つもありません。])
  ]
  #further[積分する部分の中心角の半分を $alpha$ とすると、知らせが届いているあいだの $E_y$ は、$cos alpha \/ sin alpha$ に $-mu_0 I_0 c \/ (4 pi b)$ をかけたものです。$alpha = 90 degree$（半分が積分に入るとき）で0になり、そこで向きが変わることが、式からも読めます。知らせの始まりと終わり（$alpha$ が $0 degree$ と $180 degree$ に近いとき）には限りなく大きくなりますが、これは、限りなく細い導線に一瞬で電流を流すとしたためです。]
]
