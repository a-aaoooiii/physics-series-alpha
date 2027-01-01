#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸は xy 平面の中の、音の進む向き（n の xy 平面の成分の向き）s、縦軸は z。
// n+ = (√5/3, +2/3)、n− = (√5/3, −2/3)。2つの波面は、xy 平面（s 軸）をいつも同じ点で横切る。
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let ns = calc.sqrt(5) / 3
  let nz = 2 / 3
  line((-3.6, 0), (4.6, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  content((4.7, 0), anchor: "west", lab(size: 8pt)[$x y$ 平面を横から見た線])
  line((-3.2, -1.7), (-3.2, 1.8), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-3.2, 1.86), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  let q = 1.75
  for (s0, w, ds) in ((-1.0, 0.7pt, "dashed"), (1.2, 1.3pt, "solid")) {
    // 波面（n+ に垂直）：向き (−nz, ns)。n− に垂直：向き (nz, ns)
    line((s0 + q * nz, -q * ns), (s0 - q * nz, q * ns), stroke: (paint: c.blue, thickness: w, dash: ds))
    line((s0 - q * nz, -q * ns), (s0 + q * nz, q * ns), stroke: (paint: c.orange, thickness: w, dash: ds))
    circle((s0, 0), radius: 0.09, fill: c.red, stroke: none)
  }
  // 進む向き（波面の上の点から出す）
  let u = 0.95
  let a = (1.2 - 0.85 * q * nz, 0.85 * q * ns)
  let b = (1.2 - 0.85 * q * nz, -0.85 * q * ns)
  arr(a, (a.at(0) + u * ns, a.at(1) + u * nz), color: c.blue, w: 1.2pt)
  arr(b, (b.at(0) + u * ns, b.at(1) - u * nz), color: c.orange, w: 1.2pt)
  content((a.at(0) + u * ns + 0.06, a.at(1) + u * nz), anchor: "west", lab(size: 8pt, fill: c.blue)[$n_z = +2 \/ 3$ の音])
  content((b.at(0) + u * ns + 0.06, b.at(1) - u * nz), anchor: "west", lab(size: 8pt, fill: c.orange)[$n_z = -2 \/ 3$ の音])
  arr((-0.8, 0.0), (1.02, 0.0), color: c.red, w: 1.0pt, s: 0.45)
  content((2.3, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[横切る点は同じ])
})

#solution([9], level: "kihon", title: [3つのマイクで、音の来る向きを知る], aim: [到着の時間差を、進む向きの成分に直すこと。平面波を平面や直線の上だけで見たときに、何がわかって何がわからないかを区別すること。], fuda: "11-10", back: [第10節の平面波、波面と波数ベクトル])[
  #plan[波面は平らなので、O と A への到着の時間差は、O から A へのベクトルを、進む向き $bold(n)$ の成分で測った距離で決まります。その距離は内積で書けます。2つの成分がわかれば、残りは $bold(n)$ の大きさが1であることから出ます。波数ベクトルは、向きが $bold(n)$、大きさが $2 pi \/ lambda$ です。]
  #solve[
    #strong[(1)]　波面は $bold(n)$ に垂直な平面で、$bold(n)$ の向きに速さ $v = 340$~m/s で進みます。O を通った波面が、位置 $bold(r)$ の点に届くまでに進む距離は、$bold(r)$ の $bold(n)$ の向きの成分 $bold(n) dot bold(r)$ です。おくれは、これを $v$ で割ったものです。

    A では $bold(n) dot bold(r) = 0.51 n_x$ (m)、B では $0.51 n_y$ (m) です。これが（速さ）×（おくれ）に等しいので、次のように求まります。
    $ n_x = (340 times 1.0 times 10^(-3)) / 0.51 = 0.34 / 0.51 = 2 / 3, quad n_y = (340 times 0.50 times 10^(-3)) / 0.51 = 0.17 / 0.51 = 1 / 3 $
    #kotae[$n_x = 2 \/ 3$、$n_y = 1 \/ 3$。]

    #strong[(2)]　$bold(n)$ の大きさは1なので、成分の2乗の和は1です。
    $ n_z^2 = 1 - (2 / 3)^2 - (1 / 3)^2 = 4 / 9 quad "より" quad |n_z| = 2 / 3 $
    しかし、符号は、この記録からは決まりません。その理由を考えます。$n_z$ の符号だけが違う2つの音は、$x y$ 平面を鏡にして、たがいに映したものです。$x y$ 平面そのものは、鏡に映しても動きません。そのため、2つの波面は、$x y$ 平面をいつも同じ直線で横切り、その直線は同じ速さで進みます（図1）。3つのマイクはどれも $x y$ 平面にあるので、届く時刻はまったく同じです。
    #zu([1], fig-k09a, [$x y$ 平面を真横から見た図。上へ進む音（青）と下へ進む音（橙）の波面を、少し前（破線）と今（実線）について描いた。どちらの波面も、$x y$ 平面を同じ点（赤）で横切る。])

    区別するには、$x y$ 平面の外にマイクを置きます。たとえば、$z$ 軸の上の $z = 0.51$~m の点なら、$bold(n) dot bold(r) = 0.51 n_z$ (m) なので、$n_z = +2 \/ 3$ のときは O より 1.0 ms おくれ、$n_z = -2 \/ 3$ のときは O より 1.0 ms 早く届きます。
    #kotae[$|n_z| = 2 \/ 3$。$n_z = plus.minus 2 \/ 3$ の2つの波面は、$x y$ 平面を同じように通りすぎるので、符号は決まらない。4つ目のマイクは、$x y$ 平面の外（たとえば $z$ 軸の上）に置く。]

    #strong[(3)]　波数ベクトルの向きは $bold(n)$ で、大きさは
    $ |bold(k)| = (2 pi f) / v = (2 pi times 510) / 340 "rad/m" = 3 pi "rad/m" $
    です。$bold(n)$ の成分をかけると、次のようになります。
    $ bold(k) = 3 pi (2 / 3, 1 / 3, plus.minus 2 / 3) "rad/m" = (2 pi, pi, plus.minus 2 pi) "rad/m" $
    #kotae[$bold(k) = (2 pi, pi, plus.minus 2 pi)$~rad/m（$z$ 成分の符号は、$n_z$ の符号と同じ）。]

    #strong[(4)]　$x$ 軸の上では $y = z = 0$ なので、位相 $bold(k) dot bold(r) - omega t$ は $2 pi x - omega t$（$x$ は m で測った数）です。$x$ が 1.0 m 増えるごとに位相が $2 pi$ 進むので、山は 1.0 m おきに並びます。1秒に 510 回振動するので、山が動いて見える速さは $510 times 1.0 = 510$~m/s です。

    $x$ 軸の上を動いて見える山は、斜めに進む波面と $x$ 軸の交わる点です。波面が軸に対して斜めなので、波面が 340 m 進むあいだに、交わる点は軸の上を 510 m 動きます。何か1つの物や、音のエネルギーが、$x$ 軸に沿って 510 m/s で動いているのではありません。音のエネルギーは、$bold(n)$ の向きに 340 m/s で運ばれています。$x$ 軸の上の離れた点には、波面の別々の部分が、それぞれ 340 m/s で届いているのです。
    #kotae[1.0 m おきに並び、510 m/s で動いて見える。動いているのは波面と $x$ 軸の交わる点で、物やエネルギーが $x$ 軸に沿ってこの速さで進むのではない。]
  ]
  #verify(
    limit: [音が $x$ 軸に沿って進む（$bold(n) = (1, 0, 0)$）なら、A でのおくれは $0.51 \/ 340$~s $= 1.5$~ms で、これがいちばん長いおくれです。測った 1.0 ms はこれより短く、ありうる値です。逆に、$x$ 軸に垂直に進む音なら、O と A に同時に届きます。],
    number: [(4) の 510 m/s で、点が O から A まで 0.51 m 動く時間は、ちょうど 1.0 ms です。A での測ったおくれと一致します。],
  )
  #pitfall[
    #slip([(4) の速さを、音の速さの $x$ 成分と考えて $340 times 2 \/ 3 approx 227$~m/s とする], [山は点ではなく、面です。面と軸の交わる点は、面が斜めなほど速く動くので、$n_x$ はかけるのではなく、割ります。], [この速さで O から A まで 0.51 m 動くと、約 2.25 ms かかることになり、測った 1.0 ms と合いません。])
    #slip([音の来る向き（音源の向き）を $bold(n)$ と答える], [$bold(n)$ は、音が進んでいく向きです。音源は、その逆の $-bold(n)$ の向きにあります。], [音は O に先に届き、A と B には、あとから届きました。音源は、$x$ も $y$ も負の側にあるはずです。])
  ]
  #further[人が音の来る向きを感じとるときも、左右の耳への到着のわずかな時間差を使っています。耳は2つしかなく、前から来る音と後ろから来る音が、同じ時間差になることがあります。(2) と同じ理由で決まらない向きを、頭を動かしたり、耳の形による聞こえ方の違いを使ったりして補っています。]
]
