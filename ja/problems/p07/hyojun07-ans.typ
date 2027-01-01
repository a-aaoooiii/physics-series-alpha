#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上から見た円盤の道すじ。半径 1.5 cm、中心は出発点の南
#let fig-circle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.6, 0), (3.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.35), (0, 0.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（東）])
  content((0, 0.94), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（北）])
  circle((0, -r), radius: r, stroke: (paint: c.blue, thickness: 1.3pt))
  // はじめの速度と、途中の速度・コリオリ力
  arr((0, 0), (1.25, 0), color: c.orange, w: 1.4pt)
  content((0.12, 0.1), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[はじめの速度 $v$])
  for a in (-35deg, 200deg) {
    let p = (r * calc.cos(a), -r + r * calc.sin(a))
    arr(p, (p.at(0) + 1.05 * calc.sin(a), p.at(1) - 1.05 * calc.cos(a)), color: c.orange, w: 1.1pt)
    line(p, (p.at(0) - 0.72 * calc.cos(a), p.at(1) - 0.72 * calc.sin(a)), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.45))
    circle(p, radius: 0.07, fill: c.ink, stroke: none)
  }
  circle((0, -r), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -r + 0.06), anchor: "south-east", lab(size: 8pt)[中心])
  content((1.75, -2.35), anchor: "west", lab(size: 8pt, fill: c.red)[破線：コリオリ力])
  content((1.75, -2.75), anchor: "west", lab(size: 8pt, fill: c.orange)[実線：速度])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  line((0, -r), (r * calc.cos(35deg), -r + r * calc.sin(35deg)), stroke: st)
  content((0.5, -1.22), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[$v \/ (2 Omega)$])
})

#solution([7], level: "hyojun", title: [氷の上の円盤は、円を描いてもどる], aim: [コリオリ力だけがはたらく運動を複素数でまとめて解き、遠心力が「水平」の決め方の中に入っていることを言葉で説明すること。], fuda: "7-7, 7-8, 2-7", back: [第7節のコリオリ力と回る円板の上の運動、第8節の見かけの重力とフーコーの振り子の解き方、第2巻第7節の複素指数関数])[
  #plan[
    水平な力がコリオリ力だけになることを、まず確かめます。コリオリ力はいつも速度に垂直なので、速さは変わらず、向きだけが変わるはずです。2つの式を $zeta = x + ii y$ で1つにまとめると、速度 $zeta'$ についての簡単な微分方程式になり、「速度の矢印が一定の速さで回る」ことが読めます。
  ]
  #solve[
    #strong[(1)]　コリオリ力は $-2 m bold(omega) times bold(v)$ です。$bold(omega) = (0, omega cos lambda, omega sin lambda)$ と $bold(v) = (x', y', 0)$ の外積を、成分ごとに計算します。
    $ bold(omega) times bold(v) = (-omega sin lambda space y', space omega sin lambda space x', space -omega cos lambda space x') $
    したがって、コリオリ力の水平な成分は、$Omega = omega sin lambda$ を使って $(2 m Omega y', -2 m Omega x')$ と書けます。

    ほかの力を調べます。重力と遠心力を合わせた見かけの重力は、氷の面に垂直なので、水平な成分をもちません。垂直抗力も面に垂直で、摩擦はありません。水平な力はコリオリ力だけなので、水平な運動方程式 $m x'' = 2 m Omega y'$、$m y'' = -2 m Omega x'$ を $m$ で割ると、問題文の式になります。
    #kotae[コリオリ力の水平な成分は $(2 m Omega y', -2 m Omega x')$。水平な力はこれだけなので、$m$ で割ると問題文の式になる。]

    #strong[(2)]　2つ目の式に $ii$ をかけて、1つ目の式に足します。$ii^2 = -1$ を使うと
    $ zeta'' = x'' + ii y'' = 2 Omega (y' - ii x') = -2 ii Omega (x' + ii y') = -2 ii Omega zeta' $
    です。これは、速度を表す複素数 $zeta'$ についての、「微分すると $-2 ii Omega$ 倍になる」という式です。$t = 0$ で $zeta' = v$（東向き、つまり実軸の正の向き）なので、解は
    $ zeta' = v ee^(-2 ii Omega t) $
    です。$ee^(-2 ii Omega t)$ の絶対値は1なので、速さ $abs(zeta') = v$ は変わりません。速度の向きは、上から見て時計回りに、角速度 $2 Omega$ で回ります。

    もう1回積分します。$t = 0$ で $zeta = 0$ なので
    $ zeta = integral_0^t v ee^(-2 ii Omega s) dif s = v / (-2 ii Omega) (ee^(-2 ii Omega t) - 1) = -ii v / (2 Omega) + ii v / (2 Omega) ee^(-2 ii Omega t) $
    です（$1 \/ (-2 ii) = ii \/ 2$ を使いました）。1つ目の項は動かない点で、2つ目の項は、長さが $v \/ (2 Omega)$ で時計回りに回る矢印です。

    つまり円盤は、出発点から南（はじめの進む向きの右）へ $v \/ (2 Omega)$ 離れた点を中心とする、半径 $v \/ (2 Omega)$ の円を、時計回りに描きます（図1）。1周の時間は、角 $2 Omega t$ が $2 pi$ になる $t = pi \/ Omega$ です。
    #kotae[$zeta = -ii (v \/ (2 Omega)) (1 - ee^(-2 ii Omega t))$。速さ $v$ のまま、半径 $v \/ (2 Omega)$ の円を、上から見て時計回りに、時間 $pi \/ Omega$ で1周する。]

    #zu([1], fig-circle, [上から見た円盤の道すじ（青）。コリオリ力（赤の破線）は、いつも速度（橙）の右向きで、円の中心を向く。円盤は時計回りに回って、出発点にもどる。])

    #strong[(3)]　北緯 $45 degree$ では $Omega = 7.29 times 10^(-5) times 0.707 approx 5.15 times 10^(-5)$~rad/s です。半径と、1周の時間は
    $ v / (2 Omega) = 0.10 / (2 times 5.15 times 10^(-5)) approx 970 "m", quad pi / Omega = 3.14 / (5.15 times 10^(-5)) approx 6.1 times 10^4 "s" $
    です。$6.1 times 10^4$~s は、3600 で割ると約 17 時間です。円の直径は 2 km ほどなので、緯度の変わりを無視したこととも合います。

    石がすべる 20 s のあいだに、速度の向きは $2 Omega t approx 2 times 10^(-3)$~rad しか変わりません。このあいだ、コリオリ力の加速度は、大きさ $2 Omega v$ で、いつも進む向きの右を向いているとみなせます。一定の加速度の運動なので、右へのずれは
    $ 1 / 2 times 2 Omega v times t^2 = Omega v t^2 = 5.15 times 10^(-5) times 2.0 times 20^2 approx 0.041 "m" $
    です。40 m すべるあいだに、4 cm ほど右へずれます。
    #kotae[半径は約 970 m、1周は約 17 時間。石は、進む向きの右へ約 4.1 cm ずれる。]

    #strong[(4)]　回る円板の面は、本当の重力に垂直です。円板といっしょに回る座標系では、重力は面に沿った成分をもたないので、軸から遠ざかる向きの遠心力が、そのまま残ります。円板の上の物体は、コリオリ力で曲げられながらも、遠心力で外へ押し出され、速くなりながら遠ざかっていきます。

    氷の面は、見かけの重力に垂直です。見かけの重力は、地球の引力に、遠心力を足したものです。つまり遠心力は、「どちらが鉛直で、どの面が水平か」を決めるときに、もう使われています。氷の面に沿った遠心力の成分は、引力の面に沿った成分と、ちょうど打ち消し合っています。

    残る水平な力はコリオリ力だけです。コリオリ力は速度に垂直なので、速さを変えず、向きだけを同じ割合で変え続けます。そのため、円盤は円を描いてもどってきます。
    #kotae[氷の水平な面は、遠心力まで含めた見かけの重力に垂直なので、面に沿った遠心力は残らない。水平な力は、速度に垂直なコリオリ力だけになる。]
  ]
  #verify(
    unit: [$v \/ (2 Omega)$ は（m/s）÷（1/s）で m、$pi \/ Omega$ は s、$Omega v t^2$ は（1/s）×（m/s）×（s²）で m です。],
    limit: [赤道に近づけると $Omega -> 0$ で、半径 $v \/ (2 Omega)$ は限りなく大きくなり、円盤はまっすぐ進みます。赤道では、水平に動く物体に、水平なコリオリ力がはたらかないことと合います。],
    number: [半径 $r$ の円を速さ $v$ で回る物体の、中心向きの加速度は $v^2 \/ r$ です。これがコリオリ力の加速度 $2 Omega v$ に等しいとすると、$r = v \/ (2 Omega)$ で、(2) と一致します。],
  )
  #pitfall[
    #slip([フーコーの振り子と同じく、角速度 $Omega$ で回るとする], [振り子の振動面が回る角速度は $Omega$ ですが、氷の上の円盤の速度の向きは、その2倍の $2 Omega$ で回ります。取りちがえると、半径は約 1940 m、1周は約 34 時間と、どちらも2倍になります。], [中心向きの加速度を比べると気づけます。半径が $v \/ Omega$ の円では $v^2 \/ r = Omega v$ で、コリオリ力の加速度 $2 Omega v$ の半分しかありません。])
    #slip([運動方程式に、遠心力の南向きの成分を書き加える], [遠心力は、見かけの重力の中に入っています。もう1回書くと、二重に数えることになります。], [大きさを比べます。北緯 $45 degree$ では、この成分の加速度は約 0.017 m/s² で、コリオリ力の加速度（約 $1.0 times 10^(-5) space "m/s"^2$）の約 1600 倍です。これが残っていたら、止めて置いた円盤も、南へすべり出してしまいます。])
  ]
  #further[
    フーコーの振り子の式から、引き戻す力の項を消すと、(1) の式になります。北緯 $45 degree$ の振り子の振動面は、約 34 時間で1回転します。氷の上の円盤が1周する時間は、そのちょうど半分です。
  ]
]
