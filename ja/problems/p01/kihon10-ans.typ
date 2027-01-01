#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// U(x) の曲線：節点（x、U、傾き U'、2階微分 U''）を、区間ごとの5次式（5次のエルミート補間）でつなぐ。
// 傾きと曲がり方までつながるので、力 F = −dU/dx のグラフもなめらかになる。検算 check_p01_kihon.py と同じ節点
#let k10-knots = ((0.4, 7.4, -9.28, 5.65), (0.5, 6.5, -8.72, 5.74), (1, 3, -5, 8.55), (2, 1, 0, 4.37), (3, 3, 2.43, -2.89), (4, 4, 0, -1.71), (5, 3, -1.64, 0.05), (6, 2, 0, 2.03), (7, 3, 2.43, 4.72), (7.5, 5, 5.92, 8.65), (7.75, 6.75, 8.08, 8.5), (7.85, 7.6, 8.92, 8.47))
#let k10-eval(q, der) = {
  let out = none
  for i in range(k10-knots.len() - 1) {
    let (x0, y0, m0, a0) = k10-knots.at(i)
    let (x1, y1, m1, a1) = k10-knots.at(i + 1)
    if out == none and q >= x0 and q <= x1 {
      let h = x1 - x0
      let r = (q - x0) / h
      let (r2, r3, r4, r5) = (r * r, r * r * r, r * r * r * r, r * r * r * r * r)
      let H = if der == 0 {
        (1 - 10 * r3 + 15 * r4 - 6 * r5, r - 6 * r3 + 8 * r4 - 3 * r5, (r2 - 3 * r3 + 3 * r4 - r5) / 2, (r3 - 2 * r4 + r5) / 2, -4 * r3 + 7 * r4 - 3 * r5, 10 * r3 - 15 * r4 + 6 * r5)
      } else {
        (-30 * r2 + 60 * r3 - 30 * r4, 1 - 18 * r2 + 32 * r3 - 15 * r4, (2 * r - 9 * r2 + 12 * r3 - 5 * r4) / 2, (3 * r2 - 8 * r3 + 5 * r4) / 2, -12 * r2 + 28 * r3 - 15 * r4, 30 * r2 - 60 * r3 + 30 * r4)
      }
      let v = H.at(0) * y0 + H.at(1) * h * m0 + H.at(2) * h * h * a0 + H.at(3) * h * h * a1 + H.at(4) * h * m1 + H.at(5) * y1
      out = if der == 0 { v } else { v / h }
    }
  }
  out
}

// 図2：上は U(x) と E = 3 J・5 J の線（E = 3 J で左の谷に閉じこめられる範囲に色）、下は F(x) = −dU/dx
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.85, 0.4)
  let gst = (paint: c.line, thickness: 0.4pt)
  for k in range(1, 8) { line((0, k * sy), (8 * sx, k * sy), stroke: gst) }
  let well = range(0, 81).map(i => 1 + 2 * i / 80).map(q => (q * sx, k10-eval(q, 0) * sy))
  line(..well, close: true, fill: c.blue-l, stroke: none)
  xy-axes(x0: 0, x1: 8, y0: 0, y1: 7, sx: sx, sy: sy, xt: range(1, 9), yt: range(1, 8), xl: [$x$（m）], yl: [$U$（J）])
  let pts = range(0, 741).map(i => 0.4 + 7.4 * i / 740).filter(q => k10-eval(q, 0) != none and k10-eval(q, 0) <= 7.0).map(q => (q * sx, k10-eval(q, 0) * sy))
  line(..pts, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0.3 * sx, 3 * sy), (8 * sx, 3 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  line((0.3 * sx, 5 * sy), (8 * sx, 5 * sy), stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed"))
  content((8 * sx + 0.1, 3 * sy), anchor: "west", lab(fill: c.red)[$E = 3$~J])
  content((8 * sx + 0.1, 5 * sy), anchor: "west", lab(fill: c.purple)[$E = 5$~J])
  for q in (1, 3) { circle((q * sx, 3 * sy), radius: 0.06, fill: c.red, stroke: none) }
  for q in (0.684, 7.5) { circle((q * sx, 5 * sy), radius: 0.06, fill: c.purple, stroke: none) }
  // 下の段：F(x)
  let oy = -2.75
  let fy = 0.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, oy), (8 * sx + 0.35, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, oy - 7 * fy), (0, oy + 9.5 * fy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8 * sx + 0.41, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, oy + 9.5 * fy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$F$（N）])
  for k in (-4, 4, 8) {
    line((-0.06, oy + k * fy), (0.06, oy + k * fy), stroke: st)
    content((-0.12, oy + k * fy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for q in (2, 4, 6) {
    line((q * sx, k10-eval(q, 0) * sy), (q * sx, oy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((q * sx, oy), radius: 0.05, fill: c.ink, stroke: none)
  }
  let fpts = range(0, 701).map(i => 0.5 + 7 * i / 700).map(q => (q * sx, oy - k10-eval(q, 1) * fy))
  line(..fpts, stroke: (paint: c.orange, thickness: 1.3pt))
})

#solution([10], level: "kihon", title: [エネルギー図だけで運動を語る], aim: [エネルギー図から、動ける範囲・速さ・力の大きさと向きを読み取り、速さが0の折り返し点でも力は0でないことを確かめること。], fuda: "1-10", back: [第10節のエネルギー図と折り返し点、$F = -upright(d) U \/ upright(d) x$])[
  #plan[運動エネルギー $K = E - U(x)$ は負になれないので、動けるのは $U(x) <= E$ の範囲で、$U = E$ のところが折り返し点です。速さは $U$ がいちばん低いところでいちばん大きくなります。力 $F = -upright(d) U \/ upright(d) x$ はグラフの坂を下る向きにはたらき、坂が急なほど大きくなります。]
  #solve[
    #strong[(1)]　図に高さ 3 J の線を引くと（図2の赤い破線）、曲線がその下にあるのは $1 <= x <= 3$ と $5 <= x <= 7$ です。物体ははじめ $x = 2$~m の近くにいるので、$1 <= x <= 3$ の範囲を動きます。

    いちばん速いのは $U$ がいちばん低い $x = 2$~m で、$K = 3 - 1 = 2$~J です。$(1 \/ 2) times 1 times v^2 = 2$ より $v^2 = 4$ なので、速さは 2 m/s です。
    #kotae[$1 <= x <= 3$（両端が折り返し点）。いちばん速いのは $x = 2$~m で、2 m/s。]

    #strong[(2)]　$F$ は、$U$ の傾きの符号を変えたものです。グラフの形は、次の3つで決まります（図2の下の段）。
    - $F = 0$ になる位置：$U$ が平らな、谷の底と山の頂上（$x = 2$、4、6~m）
    - $F$ の符号：$U$ が下っているところ（$x < 2$ と $4 < x < 6$）では正、上っているところ（$2 < x < 4$ と $x > 6$）では負
    - $F$ の大きさ：坂の急な両側の壁の近くで大きく、山のまわりの、ゆるやかな坂では小さい

    (1) の範囲 $1 <= x <= 3$ で坂がいちばん急なのは、左の折り返し点 $x = 1$~m です（右の折り返し点 $x = 3$~m のまわりは、ゆるやかな坂です）。ここでは $U$ が右へ下っているので、力は正の向き、つまり谷の底のほうを向いています。図で接線を引いて傾きを読むと、1 m あたりおよそ 5 J 下がっているので、力はおよそ 5 N です。

    速さが0の折り返し点で、力はいちばん大きいのです。運動方程式が決めるのは加速度なので、速さが0でも力は大きくてかまいません。この力が、物体を谷のほうへ引き返させます。
    #kotae[グラフは図2の下の段。力は $x = 1$~m でいちばん大きく、正の向き。]

    #strong[(3)]　$x = 6$~m の近くにいる $E = 3$~J の物体は、$5 <= x <= 7$ の範囲しか動けません。$x = 2$~m の谷へ行くには、$U = 4$~J の山（$x = 4$~m）を通らなければならず、そこでは $K = 3 - 4 < 0$ になってしまうからです。$U$ の低い谷が向こうにあっても、あいだの山をこえるエネルギーがなければ行けません。

    $E = 5$~J の物体では、山の高さ 4 J が $E$ より低いので、物体は山をこえて右へ進み、右の壁の $U = 5$~J の位置 $x = 7.5$~m で折り返します。そのあと、もう一度山をこえて、左の壁の $U = 5$~J の位置（およそ $x = 0.7$~m）で折り返し、この2点のあいだを行き来します。

    $x = 4$~m では $K = 5 - 4 = 1$~J なので、$(1 \/ 2) times 1 times v^2 = 1$ より $v^2 = 2$ です。
    #kotae[$E = 3$~J では、4 J の山をこえられないので行けない。$E = 5$~J では、$x = 7.5$~m で折り返し、$x = 4$~m を $sqrt(2) approx 1.4$~m/s で通る。]
  ]
  #zu([2], fig-k10a, [上：$U(x)$ と、$E = 3$~J（赤）・$E = 5$~J（紫）の線。点が折り返し点で、色をつけたところが (1) で動ける範囲。下：力 $F(x) = -upright(d) U \/ upright(d) x$。$U$ が平らなところ（点線）で $F = 0$ になり、急な壁の近くで大きい。])
  #verify(
    unit: [$v = sqrt(2 K \/ m)$ の単位は、$"J" = "kg" dot "m"^2\/"s"^2$ なので $sqrt("J"\/"kg") = sqrt("m"^2\/"s"^2) = "m/s"$、$F = -upright(d) U \/ upright(d) x$ の単位は J/m $=$ N です。],
    limit: [$E$ を谷の底の 1 J に近づけると、動ける範囲は $x = 2$~m の1点に縮み、物体は底で止まったままになります。],
  )
  #pitfall[
    - 「$x = 6$~m の物体も、$U$ の低い $x = 2$~m の谷へ転がっていく」→あいだの山で $U > E$ になるので通れません。→行き先までの道のりのすべてで $U <= E$ かを確かめます。
    - 「折り返し点では速さが0なので、力も0」→力は $U$ の傾きで決まり、左の折り返し点では、動ける範囲の中でいちばん大きくなっています。→力が0なら、物体はそこに止まり続けてしまい、引き返せません。
  ]
  #further[エネルギー図で動ける範囲と折り返し点を読むやり方は、惑星の軌道を調べる第6巻第5節「有効ポテンシャル」で、そのまま使います。]
]
