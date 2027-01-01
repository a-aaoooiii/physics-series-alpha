#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：r = R/2（境の角 60°）で、θ = 35°、60°、80° のときの糸の力の作用線。接点 P との位置を見比べる
#let fig-lines = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (R, r) = (1.05, 0.525)
  for (k, th, nm, col) in ((0, 35deg, [$theta < theta_0$], c.blue), (1, 60deg, [$theta = theta_0$], c.ink), (2, 80deg, [$theta > theta_0$], c.green)) {
    let x0 = k * 4.0
    line((x0 - 1.35, 0), (x0 + 1.75, 0), stroke: (paint: c.ink, thickness: 0.8pt))
    circle((x0, R), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    circle((x0, R), radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
    circle((x0, R), radius: 0.045, fill: c.ink, stroke: none)
    content((x0 - 0.06, R + 0.04), anchor: "south-east", lab(size: 8pt)[G])
    let u = (calc.cos(th), calc.sin(th))
    let q = (x0 + r * u.at(1), R - r * u.at(0))
    // 作用線：床の高さより少し下まで延ばす
    let tb = (q.at(1) + 0.45) / u.at(1)
    let tb2 = calc.min(tb, 1.75)
    line((q.at(0) - tb2 * u.at(0), q.at(1) - tb2 * u.at(1)), q, stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
    arr(q, (q.at(0) + 1.35 * u.at(0), q.at(1) + 1.35 * u.at(1)), color: c.red, w: 1.2pt)
    content((q.at(0) + 1.42 * u.at(0) + 0.05, q.at(1) + 1.42 * u.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$F$])
    circle((x0, 0), radius: 0.06, fill: c.orange, stroke: none)
    content((x0 + if k == 2 { -0.1 } else { 0.1 }, -0.08), anchor: if k == 2 { "north-east" } else { "north-west" }, lab(size: 8pt, fill: c.orange)[P])
    content((x0, 2.75), anchor: "south", lab(size: 8.5pt)[#nm])
    // 転がる向き
    if k == 0 {
      arr((x0 - 0.45, -0.72), (x0 + 0.45, -0.72), color: col, w: 1.1pt)
      content((x0, -0.86), anchor: "north", lab(size: 8pt, fill: col)[右へ転がる])
    } else if k == 1 {
      content((x0, -0.86), anchor: "north", lab(size: 8pt, fill: col)[転がり出さない])
    } else {
      arr((x0 + 0.45, -0.72), (x0 - 0.45, -0.72), color: col, w: 1.1pt)
      content((x0, -0.86), anchor: "north", lab(size: 8pt, fill: col)[左へ転がる])
    }
  }
})

#solution([2], level: "hyojun", title: [糸巻きは、引く向きしだいで前にも後ろにも転がる], display: [糸巻きは、引く向きしだいで\ 前にも後ろにも転がる], aim: [重心の運動方程式と重心のまわりの回転の式を組み合わせ、力の作用線と接点の位置から、転がる向きを見抜くこと。], fuda: "7-2", back: [第2節の、重心の運動と重心のまわりの回転の2つの式、すべらない条件])[
  #plan[
    水平な力は、糸の力の水平成分と床の摩擦力の2つです。摩擦力の向きは、解く前にはわかりません。そこで、右向きを正として $f$ と置き、答えの符号に向きを教えてもらいます。重心の式、重心のまわりの回転の式、すべらない条件の3つから $f$ を消すと、糸の力が接点のまわりに回そうとするはたらきだけが残ります。
  ]
  #solve[
    #strong[(1)]　右へ転がるときに回る向き（時計回り）を、角速度と角加速度 $alpha$ の正の向きにとります。床の摩擦力を、右向きを正として $f$ とすると、重心の運動方程式は次のようになります。
    $ M A = F cos theta + f $

    次に、重心のまわりのトルクを考えます。糸は軸に接しているので、重心から糸の力の作用線までの距離は、$theta$ によらず $r$ です。糸は軸の下側を右へ引くので、反時計回りに回そうとし、トルクは $-F r$ です。摩擦力は、重心の真下 $R$ のところを右向きに押すので、これも反時計回りで $-f R$ です。重力と垂直抗力の作用線は重心を通るので、トルクは0です。したがって、重心のまわりの回転の式は次のようになります。
    $ I_upright(G) alpha = -F r - f R $

    すべらない条件から $A = R alpha$ なので、2つ目の式で $alpha = A \/ R$ とし、両辺を $R$ で割ると
    $ f = -(F r) / R - I_upright(G) / R^2 A $
    です。これを1つ目の式に入れて、$A$ の項を左辺に集めます。
    $ (M + I_upright(G) / R^2) A = F cos theta - (F r) / R $
    #kotae[$A = F (cos theta - r \/ R) \/ (M + I_upright(G) \/ R^2)$]

    #strong[(2)]　(1) の分母は正なので、$A$ の符号は $cos theta - r \/ R$ の符号で決まります。$cos theta > r \/ R$ なら右へ、$cos theta < r \/ R$ なら左へ転がります。$cos theta$ は $theta$ が大きいほど小さいので、境の角は $cos theta_0 = r \/ R$ で決まり、$theta < theta_0$ なら右へ、$theta > theta_0$ なら左へ転がります。

    この条件を図で読みます。接点 P を通って、水平と角 $theta$ をなす直線を引くと、重心 G からこの直線までの距離は $R cos theta$ です（G は P の真上 $R$ のところにあります）。糸の力の作用線は、これに平行で、G からの距離が $r$ の直線です。どちらの直線も、G の右下を通ります。したがって
    - $theta < theta_0$ では $r < R cos theta$ なので、作用線は、P を通る直線よりも G に近く、P の上側を通ります。
    - $theta = theta_0$ では $r = R cos theta$ なので、2本の直線は重なり、作用線は P を通ります。
    - $theta > theta_0$ では $r > R cos theta$ なので、作用線は、P を通る直線よりも G から遠く、P の右下を通ります。
    3つの場合を図2に描きました。

    #zu([2], fig-lines, [$r = R \/ 2$ の糸巻きで、糸の力の作用線（赤の破線）と接点 P（橙）の位置を見比べる。左は $theta = 35 degree$、中は $60 degree$、右は $80 degree$。作用線が P の上側を通れば右へ、右下を通れば左へ転がる。])

    作用線が P のどちら側を通るかで向きが決まる理由は、(1) の2つの式からわかります。重心の式の両辺に $R$ をかけて、回転の式に足すと、$f$ が消えて
    $ M R A + I_upright(G) alpha = F (R cos theta - r) $
    となり、$A = R alpha$ から $(M R^2 + I_upright(G)) alpha = F (R cos theta - r)$ です。右辺の $R cos theta - r$ は、P から作用線までの距離に符号をつけたものなので、右辺は、糸の力の、P のまわりのトルクです。

    P にはたらく摩擦力と垂直抗力、P の真上にはたらく重力は、P のまわりのトルクをもちません。残るのは糸の力だけです。糸の力が P のまわりに時計回りに回そうとすれば右へ、反時計回りに回そうとすれば左へ転がります。
    #kotae[$cos theta_0 = r \/ R$。糸の力の作用線が P の上側を通れば右へ、P の右下を通れば左へ転がる。]

    #strong[(3)]　$cos theta_0 = 1 \/ 2$ なので、$theta_0 = 60 degree$ です。

    水平に引くときは $theta = 0 < theta_0$ なので、糸巻きは右へ転がります。重心の速さを $V$ とすると、角速度は時計回りに $omega = V \/ R$ です。糸が離れる、軸のいちばん下の点は、重心から見ると左向きに $r omega$ で動くので、床に対する速度は、右向きに
    $ V - r omega = V (1 - r / R) = V / 2 $
    です。糸は伸び縮みしないので、手の速さもこれに等しく、重心の速さの半分です。重心のほうが手より速く進むので、軸と手のあいだの糸は短くなっていきます。引いているのに、糸は巻き取られるのです。
    #kotae[$theta_0 = 60 degree$。手の速さは重心の速さの $1 \/ 2$ 倍で、糸は巻き取られていく。]

    #strong[(4)]　$theta = theta_0$ では (1) から $A = 0$ で、止まっていた糸巻きは止まったままです。このとき摩擦力は、重心の式から $f = -F cos theta_0$ で、左向きに大きさ $F cos theta_0$ です。垂直抗力 $N$ は、鉛直の力のつり合いから
    $ N = M g - F sin theta_0 $
    です。糸が上向きにも引くので、$N$ は $M g$ より小さくなります。すべらない条件 $F cos theta_0 <= mu N$（$mu = 0.40$）に入れて、$F$ について解きます。
    $ F cos theta_0 <= mu (M g - F sin theta_0), quad F <= (mu M g) / (cos theta_0 + mu sin theta_0) $
    $cos theta_0 = 0.50$、$sin theta_0 = sqrt(3) \/ 2 approx 0.865$ を入れると、右辺は
    $ (0.40 M g) / (0.50 + 0.40 times 0.865) = 0.40 / 0.846 M g approx 0.47 M g $
    です。$F sin theta_0 approx 0.41 M g < M g$ なので、床から浮き上がる心配はありません。

    $F$ がこれをこえると、静止摩擦力では支えきれなくなり、接点が右へすべります。動摩擦係数は静止摩擦係数より大きくならないので、このときの摩擦力は $mu N$ 以下で、$F cos theta_0$ より小さくなっています。

    重心のまわりのトルクを比べます。糸の力は反時計回りに $F r$、摩擦力は時計回りに（摩擦力）×$R$ です。$r = R cos theta_0$ なので、$F r = F cos theta_0 times R$ です。摩擦力は $F cos theta_0$ より小さいので、糸の力のトルクのほうが大きく、糸巻きは反時計回り（糸がほどける向き）に回り始めます。
    #kotae[$F$ が $M g$ の約 0.47 倍をこえたところ。糸巻きは反時計回りに回り始める。]
  ]
  #verify(
    unit: [$A$ の分子は N、分母は $I_upright(G) \/ R^2$ が（kg·m²）÷（m²）なので kg です。N/kg は m/s² で、加速度の単位です。],
    limit: [$r -> 0$ とすると、$A = F cos theta \/ (M + I_upright(G) \/ R^2)$ で、いつも右へ転がります。車輪の車軸を引くのと同じで、もっともらしい結果です。$r -> R$ で $theta = 0$ とすると $A = 0$ です。糸が床に沿って接点を引くので、P のまわりに回すはたらきがなくなります。],
    number: [水平に引くとき、手が1秒あたりにする仕事は $F V (1 - r \/ R)$ です。運動エネルギー $(1 \/ 2) (M + I_upright(G) \/ R^2) V^2$ が1秒あたりに増える量は $(M + I_upright(G) \/ R^2) V A$ で、(1) の $A$ を入れると、同じ $F V (1 - r \/ R)$ になります。],
  )
  #pitfall[
    #slip([糸のトルクを、右へ転がす向き（時計回り）に $+F r$ とする], [「右へ引くのだから、右へ転がすはたらきをする」と考えてしまう誤りです。$A$ の分子が $F (cos theta + r \/ R)$ になります。これは、糸が軸の上側から出ているときの式です。], [分子がいつも正なので、転がる向きが変わる角がなくなり、(2) の問いと合いません。])
    #slip([(4) で、垂直抗力を $M g$ のままにする], [糸の力の上向きの成分を忘れています。$F$ の限界が $0.40 M g \/ 0.50 = 0.80 M g$ と、大きく出てしまいます。], [鉛直の力を書き出すと気づけます。$F = 0.80 M g$ なら、上向きの成分は約 $0.69 M g$ にもなり、無視できません。])
  ]
  #further[
    糸を軸の上側から出すと、$A$ の分子は $F (cos theta + r \/ R)$ になり、$0 <= theta < 90 degree$ のどの角で引いても右へ転がります。床に落ちた糸巻きを引き寄せたいときは、糸を低く寝かせて引くか、糸が上側から出るように置き直すとよいことがわかります。
  ]
]
