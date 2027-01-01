#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let k09-car(x, y, col) = {
  import cetz.draw: *
  rect((x - 0.17, y + 0.05), (x + 0.17, y + 0.22), fill: col, stroke: none, radius: 1.5pt)
  circle((x - 0.09, y + 0.05), radius: 0.045, fill: c.ink, stroke: none)
  circle((x + 0.09, y + 0.05), radius: 0.045, fill: c.ink, stroke: none)
}
// 図2：上は時刻 t、下は t + Δt。区間（緑）は、新しい最後尾から、もとの最後尾まで
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (n, o) = (-0.9, 1.5)
  rect((n, -2.2), (o, 0.62), fill: c.green-l, stroke: none)
  for (y, tail, lab-t) in ((0, o, [時刻 $t$]), (-1.8, n, [時刻 $t + Delta t$])) {
    line((-4.6, y), (4.6, y), stroke: (paint: c.ink, thickness: 1pt))
    content((-4.75, y + 0.12), anchor: "east", lab(lab-t))
    line((tail, y - 0.1), (tail, y + 0.6), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  }
  for x in (-4.1, -1.7 + 0.0, 0.7) { k09-car(x, 0, c.orange); arr((x + 0.25, 0.13), (x + 0.75, 0.13), color: c.orange, w: 0.9pt) }
  for k in range(7) { k09-car(1.7 + 0.4 * k, 0, c.blue) }
  for x in (-3.5,) { k09-car(x, -1.8, c.orange); arr((x + 0.25, -1.67), (x + 0.75, -1.67), color: c.orange, w: 0.9pt) }
  for k in range(13) { k09-car(-0.7 + 0.4 * k, -1.8, c.blue) }
  arr((o, -0.75), (n, -0.75), color: c.red, w: 1.2pt)
  content(((n + o) / 2, -0.82), anchor: "north", lab(fill: c.red)[$W Delta t$])
  arr((n - 1.0, -0.6), (n - 0.05, -0.6), color: c.ink, w: 1.1pt)
  content((n - 1.05, -0.6), anchor: "east", lab(size: 8pt)[入る：$1200 Delta t$ 台])
  content((o + 0.15, -0.6), anchor: "west", lab(size: 8pt)[出る：0台])
})

#solution([9], level: "kihon", title: [車の列の、最後尾の速さ], aim: [「中の量の変化 $=$ 入る量 $-$ 出る量」を、密度がとぶところと、なめらかなところの両方で使うこと。密度の模様の動きと、物の動きを区別すること。], fuda: "15-9", back: [第9節の流れの密度 $j = rho v$ と、連続の式の導き方])[
  #plan[車は増えも減りもしないので、区間の中の車の数は、両端から出入りする分だけ変わります。(2) の区間は、新しい最後尾の位置から、もとの最後尾の位置までにとります。はじめは「走っている車の密度」、あとは「列の密度」で埋まるので、増えた数がわかります。]
  #solve[
    #strong[(1)]　流れは $j = rho v$ です。走っているところでは $20 times 60 = 1200$ 台/\u{2060}h です。列の中では、密度は大きくても速さが0なので、$j = 0$ です。
    #kotae[走っているところは 1200台/\u{2060}h、列の中は 0。]

    #strong[(2)]　$Delta t$（単位は h）のあいだに、最後尾は $W Delta t$ だけ後ろへ動きます。そこで、新しい最後尾の位置から、もとの最後尾の位置までの、長さ $W Delta t$ の区間を考えます（図2の緑）。

    1つ目の数え方は、密度の変化です。この区間は、はじめは密度20台/\u{2060}km、あとでは120台/\u{2060}km なので、車の数は次の分だけ増えます。
    $ 120 times W Delta t - 20 times W Delta t = 100 W Delta t $

    2つ目の数え方は、出入りです。後ろの端には、最後尾がそこに届くまで、走っている車が来続けるので、$1200 Delta t$ 台が入ります。前の端は、列の中なので、出ていく車はありません。2つの数は等しいので
    $ 100 W Delta t = 1200 Delta t quad "より" quad W = 12 "km/h" $
    です。5分は $1 \/ 12$~h なので、列は $12 times 1 \/ 12 = 1.0$~km のびます。

    列に加わった車を数え直します。5分間に後ろの端から来た車は $1200 \/ 12 = 100$ 台、はじめからこの 1.0 km の区間にいた車は20台で、合わせて120台です。のびた 1.0 km に、列の密度120台/\u{2060}km をかけた数と一致します。
    #kotae[$W = 12$~km/h。5分間で 1.0 km のびる。加わった車は $100 + 20 = 120$ 台で、$120 times 1.0$ と合う。]

    #zu([2], fig-k09a, [最後尾（赤の破線）が、$Delta t$ のあいだに後ろへ $W Delta t$ 動く。緑の区間は、はじめは走っている車、あとでは列の車で埋まる。])

    #strong[(3)]　区間 $x$ から $x + Delta x$ までの車の数は、およそ $rho Delta x$ です。$Delta t$ のあいだに、後ろの端 $x$ から $j(x, t) Delta t$ 台が入り、前の端から $j(x + Delta x, t) Delta t$ 台が出ます。増えた数は、入る数から出る数を引いたものなので
    $ (partial rho) / (partial t) Delta t Delta x approx [j(x, t) - j(x + Delta x, t)] Delta t approx -(partial j) / (partial x) Delta x Delta t $
    です（$Delta x$、$Delta t$ について1次の近似）。両辺を $Delta x Delta t$ で割り、区間と時間を小さくした極限をとって、右辺を左へ移すと、問題文の式になります。

    動いているのは、密度の低いところと高いところの境目です。最後尾の位置を決めているのは、そのときに、いちばん後ろで止まっている車です。新しい車が後ろにつくたびに、「最後尾の車」は別の車に入れかわり、境目が後ろへ移ります。列の中の車は、1台も後ろへ動いていません。
    #kotae[「増えた数 $=$ 入る数 $-$ 出る数」から $partial rho \/ partial t = -partial j \/ partial x$。\ 動くのは密度の境目で、車そのものではない。]
  ]
  #verify(
    unit: [$W$ は流れを密度で割ったもので、(台/\u{2060}h) $div$ (台/\u{2060}km) $=$ km/h です。(3) の式は、$partial rho \/ partial t$ も $partial j \/ partial x$ も、台/(km·h) でそろいます。],
    limit: [来る車の密度を $rho_1$ とすると、$W = 60 rho_1 \/ (120 - rho_1)$ です。$rho_1$ を0に近づけると、来る車がなくなり、$W$ は0に近づきます。最後尾は動きません。],
    number: [最後尾といっしょに動く人から見ると、車は $60 + 12 = 72$~km/h で近づき、1時間に $20 times 72 = 1440$ 台が列につきます。列は1時間に 12 km のび、$120 times 12 = 1440$ 台ふえるので、一致します。],
  )
  #pitfall[
    - 来る車の数を列の密度で割って、$1200 \/ 120 = 10$~km/h とする→列がのびる区間には、はじめから走っている車がいます。その分も列に加わります。→5分間では、列が約 0.83 km のびて、来た100台でちょうど埋まることになります。その区間に、はじめからいた約17台の行き場がないので、気づけます。
    - (3) の符号を逆にして、$partial rho \/ partial t = partial j \/ partial x$ とする→前へ行くほど流れが減っている（$partial j \/ partial x < 0$）ところでは、入る車のほうが多く、車がたまります。→逆の符号では、車がたまるところで密度が減ることになるので、気づけます。
  ]
  #further[(2) と同じ数え方で、密度がとぶ境目の速度（$x$ 軸の正の向きを正とします）は、いつも「流れの差 $div$ 密度の差」になります。ここでは $(0 - 1200) \/ (120 - 20) = -12$~km/h です。水や空気の密度、インクの濃さがとぶところでも、保存する量なら、同じ式が使えます。]
]
