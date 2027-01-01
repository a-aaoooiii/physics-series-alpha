#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ω を d の関数として描く。横は d/ℓ、縦は ωℓ/v = u/(u² + 1/12)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 11.0
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let f(u) = u / (u * u + 1 / 12)
  let um = 1 / calc.sqrt(12)
  line((-0.2, 0), (0.56 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.56 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$d$])
  content((0, 2.15 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  line((um * sx, 0), (um * sx, f(um) * sy), (0, f(um) * sy), stroke: dot)
  line((0.5 * sx, 0), (0.5 * sx, 1.5 * sy), (0, 1.5 * sy), stroke: dot)
  fplot(f, 0, 0.5, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((um * sx, f(um) * sy), radius: 0.06, fill: c.red, stroke: none)
  circle((0.5 * sx, 1.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((um * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$ell \/ (2 sqrt(3)) approx 0.29 ell$])
  content((0.5 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$ell \/ 2$（端）])
  content((-0.12, f(um) * sy + 0.04), anchor: "east", lab(size: 8pt, fill: c.sub)[$sqrt(3) v \/ ell$])
  content((-0.12, 1.5 * sy - 0.02), anchor: "east", lab(size: 8pt, fill: c.sub)[$3 v \/ (2 ell)$])
  content((um * sx, f(um) * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.red)[いちばん速い])
})

// 図3：棒の動き（単位 m。1 m = 3.4 cm）。くぎは原点。ω = 2.5 rad/s、V = 1.5 m/s
#let fig3 = cetz.canvas(length: 3.4cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let rod(cx, cy, a, paint, dash: none, w: 1.6pt) = {
    line((cx - 0.6 * calc.cos(a), cy - 0.6 * calc.sin(a)), (cx + 0.6 * calc.cos(a), cy + 0.6 * calc.sin(a)), stroke: (paint: paint, thickness: w, dash: dash))
    circle((cx, cy), radius: 0.018, fill: paint, stroke: none)
  }
  // 軸
  line((-1.85, 0), (1.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.5), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.47, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.37), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 中心の道すじ
  let path = (paint: c.orange, thickness: 1.1pt, dash: "dashed")
  line((0.6, -0.42), (0.6, 0), stroke: path)
  arc((0, 0), start: 0deg, stop: 90deg, radius: 0.6, anchor: "origin", stroke: path)
  line((0, 0.6), (-1.85, 0.6), stroke: path, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  // 棒
  rod(0.6, -0.36, 0deg, c.sub, w: 1.2pt)
  rod(0.6, 0, 0deg, c.blue)
  rod(0.6 * calc.cos(45deg), 0.6 * calc.sin(45deg), 45deg, c.blue, w: 1.1pt)
  rod(0, 0.6, 90deg, c.blue)
  let h = 1.5 * (calc.pi / 4) / 2.5
  rod(-h, 0.6, 135deg, c.green, w: 1.1pt)
  rod(-2 * h, 0.6, 180deg, c.green)
  // くぎ
  circle((0, 0), radius: 0.028, fill: c.red, stroke: none)
  content((-0.05, -0.04), anchor: "north-east", lab(size: 8pt, fill: c.red)[くぎ])
  // 文字
  content((1.22, -0.36), anchor: "west", lab(size: 8pt, fill: c.sub)[引っかかる前])
  content((0.95, 0.04), anchor: "south", lab(size: 8pt, fill: c.blue)[引っかかった瞬間])
  content((0.88, 0.86), anchor: "west", lab(size: 8pt, fill: c.blue)[$45 degree$])
  content((0.06, 1.16), anchor: "west", lab(size: 8pt, fill: c.blue)[$90 degree$（くぎが抜ける）])
  content((-0.93, 1.06), anchor: "south", lab(size: 8pt, fill: c.green)[$135 degree$])
  content((-1.3, 0.56), anchor: "north", lab(size: 8pt, fill: c.green)[$180 degree$])
})

#solution([3], level: "hatten", title: [くぎに引っかかった棒：いちばん速く回るのは、どこを引っかけたとき？], display: [くぎに引っかかった棒：いちばん速く\ 回るのは、どこを引っかけたとき？], aim: [大きさのわからない一瞬の力がはたらく場面で、保存される量と基準の点を自分で選ぶこと。棒の運動を、重心の運動と重心から見た運動に分けて追うこと。], fuda: "5-4, 5-5, 5-9, 5-10", back: [第4・5節のトルクと角運動量保存則、第9節の棒の慣性モーメントと平行軸の定理、第10節の重心運動と相対運動の分離])[
  #plan[
    引っかかる瞬間、くぎは棒を、短い時間に大きな力で押します。力の大きさはわかりません。そこで、その力では変化しない量を探します。くぎの力はくぎの位置にはたらくので、くぎのまわりのトルクはいつも0です。だから、くぎのまわりの角運動量に注目します。

    (3) では、くぎが抜けたあとの棒に、水平の力ははたらきません。棒の運動を、重心の運動と、重心から見た運動に分けると、それぞれが単純な運動になります。
  ]
  #solve[
    #strong[(1)]　保存されるかどうかを、1つずつ調べます。棒の重心は中心にあり、これを G とします。

    - #strong[運動量]：保存されません。くぎが棒を押す力は、棒にとって外力です。時間は短くても力が大きいので、力積は無視できません。
    - #strong[運動エネルギー]：保存されるとはかぎりません。くぎに引っかかった点は、速さ $v$ から一瞬で0になります。くっつく衝突と同じように、熱や棒の変形に変わる分があるからです（(2) で、実際に減ることを確かめます）。
    - #strong[くぎのまわりの角運動量]：保存されます。くぎの力は、大きさや向きがどう変わっても、くぎの位置にはたらくので、くぎのまわりのトルクは0です。重力と面が押し上げる力は、打ち消し合います。

    引っかかる直前の、くぎのまわりの角運動量を求めます。くぎの真横に来た棒は、$x$ 軸の上にあり、どの部分も速度は $y$ 軸の正の向きに $v$ です。位置 $x$ の小さな部分（質量 $Delta m$）の角運動量は、反時計回りを正として $x v Delta m$ です。全部を足すと、$sum x Delta m = M X$（$X$ は重心の $x$ 座標）なので
    $ L = v sum x Delta m = M v X = M v d $
    になります。全質量が重心にあるとしたときの角運動量と同じです。

    引っかかった直後は、棒はくぎのまわりに角速度 $omega$ で回ります。くぎを通る軸のまわりの慣性モーメント $I$ は、重心を通る軸のまわりの $M ell^2 \/ 12$ と、平行軸の定理から
    $ I = 1 / 12 M ell^2 + M d^2 $
    です。角運動量は $I omega$ なので、$M v d = I omega$ と書けます。これを $omega$ について解くと
    $ omega = (M v d) / (M (d^2 + ell^2 \/ 12)) = (v d) / (d^2 + ell^2 \/ 12) $
    で、棒の質量にはよりません。

    $omega$ がいちばん大きくなる $d$ を求めます。分子にも分母にも $d$ があるので、逆数をとって、分子の2つの項をそれぞれ $d$ で割ると見やすくなります。
    $ 1 / omega = 1 / v (d + ell^2 / (12 d)) $
    かっこの中が最小のとき、$omega$ は最大です。かっこの中を $d$ で微分して0とおくと
    $ 1 - ell^2 / (12 d^2) = 0 quad "より" quad d = ell / sqrt(12) = ell / (2 sqrt(3)) approx 0.29 ell $
    です。微分した値は、$d$ がこれより小さいと負、大きいと正なので、ここで最小になります。この点は、棒の中心と端のあいだにあります。このとき $ell^2 \/ 12 = d^2$ なので
    $ omega = (v d) / (2 d^2) = v / (2 d) = (sqrt(3) v) / ell $
    です。端（$d = ell \/ 2$）では $omega = 3 v \/ (2 ell)$ で、これより小さくなります（図2）。

    #zu([2], fig2, [引っかかった直後の角速度 $omega$ と、中心からくぎまでの距離 $d$ の関係。端より内側の、中心から約 $0.29 ell$ の点で、いちばん大きい。])

    理由を言葉でまとめます。くぎを中心から遠ざけると、角運動量 $M v d$ は $d$ に比例して増えます。けれども、回しにくさにあたる慣性モーメント $M (d^2 + ell^2 \/ 12)$ には、$d$ の2乗で増える部分があります。中心に近いうちは、決まった値 $M ell^2 \/ 12$ が大きいので、角運動量の増え方が勝ちます。遠くなると、慣性モーメントの増え方のほうが勝って、回り方は遅くなります。

    #kotae[
      保存されるのは、くぎのまわりの角運動量だけ。$omega = v d \/ (d^2 + ell^2 \/ 12)$。\
      最大は $d = ell \/ (2 sqrt(3)) approx 0.29 ell$ で $omega = sqrt(3) v \/ ell$。遠すぎると、慣性モーメントの増え方が勝つ。
    ]

    #strong[(2)]　直後の運動エネルギーは $(1 \/ 2) I omega^2$、直前は $(1 \/ 2) M v^2$ です。(1) の $I$ と $omega$ を入れて比をとると
    $ ((1 \/ 2) I omega^2) / ((1 \/ 2) M v^2) = (d^2 + ell^2 / 12) times d^2 / (d^2 + ell^2 \/ 12)^2 = (12 d^2) / (12 d^2 + ell^2) $
    です。最後に、分母と分子を12倍しました。$ell > 0$ なので1より小さく、運動エネルギーは減ります。

    くぎが棒におよぼした力積は、棒の運動量の変化です。直後の重心は、くぎから $d$ だけ離れて、角速度 $omega$ で回り始めるので、速さは
    $ omega d = v d^2 / (d^2 + ell^2 \/ 12) = (12 d^2) / (12 d^2 + ell^2) v $
    で、向きは直前と同じ $y$ 軸の正の向きです。したがって、力積の $y$ 成分は
    $ M omega d - M v = -(M v ell^2) / (12 d^2 + ell^2) $
    です。力積は棒の進む向きと逆で、大きさは $M v ell^2 \/ (12 d^2 + ell^2)$ です。3つの場合をくらべます。

    #table(columns: (1.5fr, 1fr, 1fr), align: (left, center, center), inset: (x: 8pt, y: 5pt), stroke: 0.5pt + c.sub,
      [#strong[引っかける点]], [#strong[運動エネルギーの比]], [#strong[力積の大きさ]],
      [中心のすぐ近く（$d -> 0$）], [0], [$M v$],
      [$d = ell \/ (2 sqrt(3))$（$12 d^2 = ell^2$）], [$1 \/ 2$], [$M v \/ 2$],
      [端（$12 d^2 = 3 ell^2$）], [$3 \/ 4$], [$M v \/ 4$],
    )

    中心の近くでは、棒は回らずにほとんど止まり、運動エネルギーのほぼすべてが失われます。端に近いほど、棒は向きを変えながら動き続けられるので、くぎの力積は小さく、残る運動エネルギーは多くなります。

    #kotae[
      運動エネルギーは $12 d^2 \/ (12 d^2 + ell^2)$ 倍。3つの場合の順に0、$1 \/ 2$、$3 \/ 4$。\
      力積は、進む向きと逆に $M v ell^2 \/ (12 d^2 + ell^2)$。順に $M v$、$M v \/ 2$、$M v \/ 4$。
    ]

    #strong[(3)]　$d = 0.60$~m なので、引っかかった直後の角速度は
    $ omega = (2.0 times 0.60) / (0.60^2 + 1.2^2 \/ 12) = 1.2 / 0.48 = 2.5 "rad/s" $
    です。くぎが抜けるまでは、くぎのまわりのトルクが0のままなので、$omega$ は変わりません。

    $90 degree$ 回ると、棒は $y$ 軸の上にあり、重心 G は $(0, 0.60)$~m にあります。G は半径 0.60 m の円を反時計回りに回っているので、速さは $2.5 times 0.60 = 1.5$~m/s で、向きは $x$ 軸の負の向きです。くぎは棒を押さずに抜けるので、棒のどの部分の速度も、抜けた瞬間に変わりません。

    そのあとの棒には、水平の力がはたらきません。運動を2つに分けて考えます。

    - #strong[重心の運動]：外力の和が0なので、G は $x$ 軸の負の向きに、1.5 m/s のまままっすぐ進みます。はじめの進む向きとは、直角の向きです。
    - #strong[重心から見た運動]：重心のまわりのトルクも0なので、重心のまわりの角運動量は変わらず、棒は 2.5 rad/s のまま回り続けます。棒がくぎのまわりに回っていたときも、棒の向きは 2.5 rad/s で変わっていました。抜ける前後で、この回り方は変わりません。

    さらに $90 degree$（$pi \/ 2$~rad）回るのにかかる時間は $(pi \/ 2) \/ 2.5 approx 0.628$~s です。そのあいだに G は $1.5 times 0.628 approx 0.94$~m 進むので、中心の位置は $(-0.94, 0.60)$~m です。棒は、$x$ 軸に平行になっています（図3）。

    #zu([3], fig3, [真上から見た棒の動き。橙の破線は棒の中心の道すじで、くぎが抜けるまでは円の一部、抜けたあとは直線。角度は、引っかかってから回った角。])

    #kotae[
      中心は $x$ 軸の負の向きに 1.5 m/s でまっすぐ進み、棒は 2.5 rad/s で回り続ける。\
      さらに $90 degree$ 回ったとき、中心は $(-0.94, 0.60)$~m。動きは図3。
    ]
  ]
  #verify(
    unit: [$omega = v d \/ (d^2 + ell^2 \/ 12)$ は $("m"^2"/s") div "m"^2 = "1/s"$ で、rad/s と同じです（rad は単位のない数）。力積の $M v$ には単位のない比がかかるので、kg·m/s です。],
    limit: [$ell -> 0$ とすると、棒は、くぎから $d$ だけ離れた質点のようになります。式の上では $omega -> v \/ d$、運動エネルギーの比は1、力積は0になります。速度と垂直な、軽い糸につかまった質点と同じで、速さを変えずに回り始めることと合います。],
    number: [(3) で、重心を通る軸のまわりの慣性モーメントは $M ell^2 \/ 12 = 0.060 "kg" dot "m"^2$ です。くぎが抜けたあとの運動エネルギーを、重心の運動の分と、重心のまわりに回る分に分けて足すと
      $ 1 / 2 times 0.50 times 1.5^2 + 1 / 2 times 0.060 times 2.5^2 approx 0.56 + 0.19 = 0.75 "J" $
      です。引っかかる前の 1.0 J の $3 \/ 4$ で、(2) と合います。くぎの位置のまわりの角運動量も
      $ 0.50 times 1.5 times 0.60 + 0.060 times 2.5 = 0.60 "kg" dot "m"^2"/s" $
      で、はじめの $M v d = 0.50 times 2.0 times 0.60 = 0.60 "kg" dot "m"^2"/s"$ のままです。],
  )
  #pitfall[
    - 運動量が保存されるとして、重心の速さを $v$ のままにする誤り：$omega = v \/ d$ となり、(3) の数値では約 3.3 rad/s です。運動エネルギーは $(1 \/ 2) times 0.24 times 3.33^2 approx 1.3$~J で、はじめの 1.0 J より増えてしまいます。くぎが外から棒を押すことを思い出すと、気づけます。
    - 運動エネルギーが保存されるとする誤り：$omega = v \/ sqrt(d^2 + ell^2 \/ 12)$ となり、(3) の数値では約 2.9 rad/s です。$d -> 0$ とすると $omega -> 2 sqrt(3) v \/ ell$ で、中心を引っかけても回り続けることになります。左右が同じなのに、どちら向きに回るかが決まらないので、おかしいと気づけます。
    - (3) で、くぎが抜けると速く回り出すとする誤り：角運動量 $0.60 "kg" dot "m"^2"/s"$ を、重心のまわりの慣性モーメント $0.060 "kg" dot "m"^2$ だけで割ると、10 rad/s になります。角運動量のうち、重心の運動の分を忘れています。回る分のエネルギーだけで 3.0 J になり、抜ける前の 0.75 J をこえることで気づけます。
  ]
  #further[
    $d$ が $ell \/ 6$ 以上なら、引っかかった瞬間に、速度がまったく変わらない点が棒の上にあります。中心から、くぎと反対側に $ell^2 \/ (12 d)$ だけ離れた点です（$d$ がもっと小さいと、この点は棒の外に出てしまいます）。端を引っかけたときは、中心から $ell \/ 6$ の点です。逆に、止まっている棒のその点を横から短くたたくと、くぎの位置の点は動き出しません。決まった軸のまわりの回転は、第7巻第1節「固定軸のまわりの回転とつり合い」で詳しく扱います。
  ]
]
