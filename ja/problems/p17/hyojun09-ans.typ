#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) そろった向きのまわり（もどす向きのトルク）、(b) 逆向きのまわり（ずれを広げるトルク）。左が Q の側
#let rod(al, flip) = {
  import cetz.draw: *
  let hd = 1.0
  let u = (calc.cos(al), calc.sin(al))
  let pr = (hd * u.at(0), hd * u.at(1))
  let pl = (-hd * u.at(0), -hd * u.at(1))
  line((-1.75, 0), (2.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(pl, pr, stroke: (paint: c.ink, thickness: 1.3pt))
  // 電場は右向き。+ は右へ、− は左へ押される
  let (plus, minus) = if flip { (pl, pr) } else { (pr, pl) }
  arr((plus.at(0) + 0.16, plus.at(1)), (plus.at(0) + 0.95, plus.at(1)), color: c.orange, w: 1.2pt)
  arr((minus.at(0) - 0.16, minus.at(1)), (minus.at(0) - 0.95, minus.at(1)), color: c.orange, w: 1.2pt)
  circle(plus, radius: 0.15, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content(plus, lab(size: 8pt, fill: c.red)[+])
  circle(minus, radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content(minus, lab(size: 8pt, fill: c.blue)[−])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
}
#let fig-stable = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rod(24deg, false)
  content((1.5, 0.52), anchor: "south", lab(size: 8pt, fill: c.orange)[$q E$])
  content((-1.5, -0.52), anchor: "north", lab(size: 8pt, fill: c.orange)[$q E$])
  arc((0, 0), start: 100deg, stop: 40deg, radius: 0.62, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((-0.08, 0.72), anchor: "south", lab(size: 8pt, fill: c.green)[もどす])
})
#let fig-unstable = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rod(24deg, true)
  content((0.52, 0.56), anchor: "south", lab(size: 8pt, fill: c.orange)[$q E$])
  content((-0.52, -0.56), anchor: "north", lab(size: 8pt, fill: c.orange)[$q E$])
  arc((0, 0), start: 60deg, stop: 125deg, radius: 0.62, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((-0.42, 0.62), anchor: "south-east", lab(size: 8pt, fill: c.green)[広げる])
})

#solution([9], level: "hyojun", title: [まず向きをそろえ、それから引かれる], aim: [双極子の「向きの運動」と「位置の運動」を、別々の運動方程式で調べ、2つの速さの違いを比で見積もること。], fuda: "17-10, 3-11", back: [第10節の電場の中の双極子（力・トルク）、第3巻第11節の平衡点の安定性と微小振動])[
  #plan[
    棒の運動を、「中心のまわりの回転」と「中心の移動」の2つに分けます。回転では、2つの粒が受ける力 $q E$ が、どちらも同じ向きのトルクを生みます。移動を引き起こすのは、2つの力の差だけです。この違いが、2つの運動の速さの違いになります。(3) では、時間の比だけを知りたいので、$omega$ と時間の積を作ると、電荷や質量が消えて、長さの比だけが残ります。
  ]
  #solve[
    #strong[(1)]　2つの粒は、棒の中心から $d \/ 2$ ずつ離れています。$q$ は電場の向き（$Q$ から遠ざかる向き）に、$-q$ はその逆向きに、どちらも大きさ $q E$ の力を受けます。棒が $alpha$ だけ傾くと、中心からそれぞれの力の作用線までの距離は $(d \/ 2) sin alpha$ です。2つの力は、どちらも $alpha$ を減らす向きに棒を回そうとします（図2(a)）。$alpha$ は小さいので、1次の近似で $sin alpha approx alpha$ とすると、中心のまわりのトルクは次のようになります。
    $ N = -2 times q E times d / 2 sin alpha = -q d E sin alpha approx -q d E alpha $

    中心のまわりの慣性モーメントは、2つの粒の分の和です。
    $ I = 2 times m (d / 2)^2 = (m d^2) / 2 $
    回転の運動方程式 $I upright(d)^2 alpha \/ upright(d) t^2 = N$ に入れて、両辺を $I$ で割ります。
    $ (upright(d)^2 alpha) / (dif t^2) = -(q d E) / (m d^2 \/ 2) alpha = -(2 q E) / (m d) alpha $
    これは単振動の式です。
    #kotae[$omega = sqrt(2 q E \/ (m d))$]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
        fig-stable, fig-unstable,
        [(a) $-q$ が $Q$ に近い側], [(b) $+q$ が $Q$ に近い側],
      )
    }, [棒が受ける力とトルク。$Q$ は左の遠くにあり、電場は右向き。(a) では傾きをもどす向きに、(b) では傾きを広げる向きに回される。])

    #strong[(2)]　2つの粒を合わせた質量は $2 m$ なので、与えられた力を $2 m$ で割ります。
    $ A = 1 / (2 m) times (2 q d E) / r = (q d E) / (m r) $
    力の合計は、1つの粒が受ける力 $q E$ の $(2 q d E \/ r) \/ (q E) = 2 d \/ r$ 倍です。$r$ が $d$ よりずっと大きいので、とても小さくなります。

    そうなるのは、$-q$ が $Q$ に引かれる力と、$q$ が $Q$ から押される力が、ほとんど打ち消し合うからです。残るのは、$-q$ のほうが $d$ だけ $Q$ に近く、そこの電場が少しだけ強いことによる差だけです。
    #kotae[$A = q d E \/ (m r)$。力は $q E$ の $2 d \/ r$ 倍で、引く力と押す力がほとんど打ち消し合い、棒の両端の電場の差の分だけが残るから。]

    #strong[(3)]　静かに放して、一定の加速度 $A$ で距離 $r$ を進む時間を $t_0$ とすると、$r = (1 \/ 2) A t_0^2$ です。
    $ t_0 = sqrt((2 r) / A) = sqrt((2 m r^2) / (q d E)) = r sqrt((2 m) / (q d E)) $
    このあいだに、振動の位相は $omega t_0$ だけ進みます。
    $ omega t_0 = sqrt((2 q E) / (m d)) times r sqrt((2 m) / (q d E)) = r sqrt(4 / d^2) = (2 r) / d $
    電荷も質量も電場も消えて、長さの比だけになりました。1回の振動で位相は $2 pi$ 進むので、回数は $r \/ (pi d)$ です。$r = 100 d$ なら、$100 \/ pi$ で約32回です。棒の向きは、移動のほうから見れば、あっという間に変わります。
    #kotae[$t_0 = r sqrt(2 m \/ (q d E))$、回数は $r \/ (pi d)$ で、$r = 100 d$ なら約32回。向きの運動のほうがずっと速い。]

    #strong[(4)]　棒が逆向きにそろっているときは、(2) の $q$ と $-q$ が入れかわります。$Q$ から押される $+q$ のほうが $Q$ に近く、電場が少し強いので、力の合計は $Q$ から遠ざかる向きで、大きさは同じ $2 q d E \/ r$ です。

    次に、向きを調べます。逆向きの状態からの傾きを $beta$ とします。2つの力は、こんどは $beta$ を増やす向きに棒を回そうとします（図2(b)）。トルクの大きさは (1) と同じ形なので、$beta$ が小さいあいだは
    $ (upright(d)^2 beta) / (dif t^2) = +(2 q E) / (m d) beta = omega^2 beta $
    です。右辺の符号が (1) と逆なので、振動にはなりません。静かに放したときの解は $beta = beta_0 (ee^(omega t) + ee^(-omega t)) \/ 2$ で（$beta_0$ ははじめの傾き）、傾きは指数関数で大きくなっていきます。ちょうど逆向きならトルクは0ですが、この向きは不安定な平衡点なのです。

    傾きが大きくなる速さの目安も $1 \/ omega$ なので、棒は、遠くへ押しやられるよりずっと前に、向きを変えます。たとえば $beta_0 = 0.001$~rad でも、$beta$ が 1 rad くらいになるのは $omega t approx 7.6$ のときです。$r = 100 d$ なら $omega t_0 = 200$ なので、そのあいだに中心が動く距離は、$r$ の $(7.6 \/ 200)^2 approx 0.0014$ 倍しかありません。
    #kotae[力は $Q$ から遠ざかる向きに $2 q d E \/ r$。この向きは不安定で、わずかな傾きは $ee^(omega t)$ の形で大きくなり、棒は向きを変える。]
  ]
  #verify(
    unit: [$q E \/ (m d)$ は、力（N = kg·m/s²）を kg·m で割ったものなので 1/s² で、$omega$ は 1/s です。$A$ は、力 $q E$ を質量で割り、長さの比 $d \/ r$ をかけたものなので、m/s² です。],
    limit: [$r$ を限りなく大きくすると、$Q$ の電場は棒のまわりで一様に近づき、力の合計は $q E$ に比べて0に近づきます（$2 d \/ r -> 0$）。一様な電場の中の双極子は、トルクを受けるだけで、全体としては引かれないことと合います。],
    number: [力の式 $2 q d E \/ r$ を、2つの粒の力の差を近似なしで計算したものと比べると、$r = 100 d$ でのずれは 0.005% です。(3) の見積もりには十分です。],
  )
  #pitfall[
    #slip([「どちらの粒も、力 $q E$ で $Q$ に引かれる」として、棒の全体が $q E$ くらいの力を受けると考える], [$+q$ は $Q$ から押されます。引く力と押す力は、ほとんど打ち消し合います。], [全体の力を $q E$ とすると $omega t_0 = sqrt(8 r \/ d)$ になり、$r = 100 d$ で約4.5回です。一様な電場では力の合計が0になるはずなのに、そうならないことから気づけます。])
    #slip([慣性モーメントを $m d^2$ とする], [回転の中心は棒の中心なので、中心からの距離は $d$ ではなく $d \/ 2$ です。粒は2つあります。], [$omega$ が $1 \/ sqrt(2)$ 倍になり、回数は約23回と出ます。「長さ $d \/ 2$、質量 $m$ の粒が1つ、力 $q E$ を受ける振り子」と見ても、$omega^2 = q E \/ (m d \/ 2)$ となるはずです。])
    #slip([(3) で、$omega t_0 = 200$ をそのまま「200回」とする], [$omega t_0$ は、振動の回数ではなく、進んだ位相（rad）です。], [1回の振動で位相は $2 pi approx 6.3$ 進むので、割り算を忘れると約6倍も多く数えてしまいます。])
  ]
  #further[
    じっさいには、引く力は、$Q$ に近づくほど、$r$ の3乗に反比例して強くなります。それを入れて計算すると、$Q$ に届くまでの時間は、(3) の見積もりの約0.71倍（$1 \/ sqrt(2)$ 倍）です。また、(4) の棒は、摩擦がないと、そろった向きで止まらずに通りすぎ、回り続けたり大きく揺れたりします。逆向きの近くではゆっくり動くので、そこにいる時間が長く、平均すると遠ざけられます。まわりに空気があって動きが弱められると、そろった向きに落ち着き、引かれるようになります。
  ]
]
