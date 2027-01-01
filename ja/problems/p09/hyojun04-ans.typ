#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：x_n = a cos(nθ − ωt)（θ = 60°）の t = 0、T/6、T/3。山のおもり（橙）は 6 → 1 → 2 と移る
#let fig-move = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.62
  let panel(ox, ph, peak, ttl) = {
    line((ox + 0.4 * sx, 0), (ox + 6.7 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt))
    line((ox + 0.4 * sx, -1.15 * sy), (ox + 0.4 * sx, 1.25 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    curve(u => (ox + u * sx, calc.cos((60 * u - ph) * 1deg) * sy), 0.5, 6.6, n: 80, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    for n in range(1, 7) {
      let v = calc.cos((60 * n - ph) * 1deg)
      let col = if n == peak { c.orange } else { c.blue }
      line((ox + n * sx, 0), (ox + n * sx, v * sy), stroke: (paint: col, thickness: 0.8pt))
      circle((ox + n * sx, v * sy), radius: if n == peak { 0.1 } else { 0.075 }, fill: col, stroke: none)
      content((ox + n * sx, -1.2 * sy), anchor: "north", lab(size: 8pt, fill: if n == peak { c.orange } else { c.sub })[#n])
    }
    content((ox + 3.5 * sx, 1.45 * sy), anchor: "south", lab(size: 8.5pt)[#ttl])
  }
  panel(0, 0, 6, [$t = 0$])
  panel(4.5, 60, 1, [$t = T \/ 6$])
  panel(9.0, 120, 2, [$t = T \/ 3$])
  content((0.4 * sx - 0.08, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a$])
  content((0.4 * sx - 0.08, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  content((0.4 * sx - 0.08, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-a$])
})

#solution([4], level: "hyojun", title: [縮退した2つの形を重ねると、山が輪を回る], aim: [同じ角振動数をもつ2つの基準振動を、位相をずらして重ねると、形が動いていくことを示すこと。山の動きと、おもりの動きを区別すること。], fuda: "9-3, 9-9", back: [第3節の固有値の縮退、第9節の輪のようにつながった列と $cos n theta$・$sin n theta$ の形])[
  #plan[
    角振動数の同じ基準振動は、どんな割合で足しても、また同じ角振動数の振動です。2つの基準振動の時間の変化を $cos omega t$ と $sin omega t$ のように4分の1周期ずらしておくと、加法定理で1つの $cos(n theta - omega t)$ にまとまります。

    「山」は、いちばんずれの大きいおもりの番号のことで、おもりそのものではありません。(3) では $n$ を止めて1つのおもりを追い、(2) では $t$ を止めて全体の形を見ます。
  ]
  #solve[
    #strong[(1)]　加法定理から $cos(n theta + theta) + cos(n theta - theta) = 2 cos theta cos n theta$ です。$sin$ でも同じように $sin(n theta + theta) + sin(n theta - theta) = 2 cos theta sin n theta$ です。$theta = 60 degree$ では $2 cos theta = 1$ なので、どちらの形でも
    $ x_(n + 1) - 2 x_n + x_(n - 1) = x_n - 2 x_n = -x_n $
    です。$6 theta = 360 degree$ なので、$x_0 = x_6$、$x_7 = x_1$ も満たします。この形に $cos(omega t - phi)$ をかけた動きを運動方程式に入れると $-m omega^2 x_n = -k x_n$ となり、$omega = sqrt(k \/ m)$ です。2つの形は、同じ角振動数をもつ、縮退した基準振動です。

    $n = 1, dots, 6$ の値を並べると、2つの形は次のとおりです。
    $ cos n theta : quad (1 / 2, -1 / 2, -1, -1 / 2, 1 / 2, 1), quad quad sin n theta : quad (sqrt(3) / 2, sqrt(3) / 2, 0, -sqrt(3) / 2, -sqrt(3) / 2, 0) $
    内積は $sqrt(3) \/ 4 - sqrt(3) \/ 4 + 0 + sqrt(3) \/ 4 - sqrt(3) \/ 4 + 0 = 0$ です。

    最後に、$cos(n theta - omega t)$ を加法定理で開きます。
    $ x_n = a cos(n theta - omega t) = a cos n theta cos omega t + a sin n theta sin omega t $
    1つ目は、形 $cos n theta$ が $cos omega t$ で振動する基準振動、2つ目は、形 $sin n theta$ が $sin omega t$ で振動する基準振動です。
    #kotae[どちらも $omega = sqrt(k \/ m)$ で、内積は0。\ $a cos(n theta - omega t)$ は、$cos n theta cos omega t$ と $sin n theta sin omega t$ をそれぞれ $a$ 倍した和。]

    #strong[(2)]　$omega t$ は、$t = 0$ で0、$t = T \/ 6$ で $60 degree$、$t = T \/ 3$ で $120 degree$ です。$x_n \/ a = cos(n times 60 degree - omega t)$ の値は、次のようになります。
    #align(center, table(
      columns: 7,
      stroke: none,
      inset: (x: 9pt, y: 4.5pt),
      align: center,
      fill: (_, y) => if calc.even(y) { c.gray-l } else { none },
      [$n$], [1], [2], [3], [4], [5], [6],
      [$t = 0$], [$1 \/ 2$], [$-1 \/ 2$], [$-1$], [$-1 \/ 2$], [$1 \/ 2$], [$1$],
      [$t = T \/ 6$], [$1$], [$1 \/ 2$], [$-1 \/ 2$], [$-1$], [$-1 \/ 2$], [$1 \/ 2$],
      [$t = T \/ 3$], [$1 \/ 2$], [$1$], [$1 \/ 2$], [$-1 \/ 2$], [$-1$], [$-1 \/ 2$],
    ))
    図2のとおり、同じ形が、$T \/ 6$ ごとに番号の増える向きへ1つずつずれます。山は $n = 6$、1、2 と移るので、反時計回りです。$omega t$ が $60 degree$ 増えるごとに隣へ移り、6回で1周するので、かかる時間は $6 times T \/ 6 = T$ です。
    #kotae[山は6、1、2番のおもりへと、反時計回りに移る。1周の時間は、おもりの振動の周期と同じ $T$。]

    #zu([2], fig-move, [ずれ $x_n$（輪に沿ったずれを、縦に描いた）。橙が、ずれのいちばん大きいおもり。破線は $cos(n theta - omega t)$ を $n$ の連続な関数として描いたもの。])

    #strong[(3)]　速度は、$t$ で微分して $x'_n = a omega sin(n theta - omega t)$ です。輪の向かい側のおもり $n$ と $n + 3$ を組にします。$3 theta = 180 degree$ なので
    $ sin((n + 3) theta - omega t) = sin(n theta - omega t + 180 degree) = -sin(n theta - omega t) $
    で、2つの速度はいつも逆向きで同じ大きさです。1と4、2と5、3と6の3組とも和が0なので、6つの和もいつも0です。

    1つのおもり（$n$ を決めたもの）だけを追うと、$x_n = a cos(omega t - n theta)$ です。これは、自分のつり合いの位置のまわりの、振幅 $a$ の単振動です。どのおもりも同じ単振動をしていて、違うのは位相だけです。隣のおもりは、$60 degree$ だけ（時間にして $T \/ 6$ だけ）遅れて同じ動きをします。「順番に、少しずつ遅れて最大になる」ことが、山が輪を回るように見えるのです。
    #kotae[向かい合うおもりの速度が、いつも打ち消し合うから。\ どのおもりも自分の位置のまわりを往復し、隣は $T \/ 6$ だけ遅れて同じ動きをする。]

    #strong[(4)]　まず、2乗の和を用意します。$sin^2 phi = (1 - cos 2 phi) \/ 2$ なので
    $ sum_(n = 1)^6 sin^2(n theta - omega t) = 6 / 2 - 1 / 2 sum_(n = 1)^6 cos(2 n theta - 2 omega t) $
    です。右の和の角は、$n$ が1増えるごとに $120 degree$ ずつ進みます。$120 degree$ ずつずれた3つの $cos$ の和は0なので、6つの和も0です。したがって、この和はいつも3です。$cos^2 = 1 - sin^2$ なので、$cos^2$ の和も $6 - 3 = 3$ です。

    運動エネルギーの和は、$m omega^2 = k$ を使って
    $ sum_(n = 1)^6 1 / 2 m x'_n^2 = 1 / 2 m a^2 omega^2 times 3 = 3 / 2 k a^2 $
    です。ばねの伸びは、差を積に直す公式から
    $ x_(n + 1) - x_n = -2 a sin theta / 2 sin((n + 1 / 2) theta - omega t) = -a sin((n + 1 / 2) theta - omega t) $
    です（$2 sin 30 degree = 1$）。角が $theta \/ 2$ ずれただけなので、2乗の和は同じように $3 a^2$ です。ばねのポテンシャルエネルギーの和は $(1 \/ 2) k times 3 a^2 = (3 \/ 2) k a^2$ です。どちらも時間によらず、全体では $3 k a^2$ です。

    その場で振動する $x_n = a cos n theta cos omega t$ では、$cos^2 n theta$ の和も3なので
    $ "運動エネルギーの和" = 3 / 2 k a^2 sin^2 omega t, quad "ポテンシャルエネルギーの和" = 3 / 2 k a^2 cos^2 omega t $
    です（こちらの伸びは $-a sin (n + 1 \/ 2) theta cos omega t$ です）。2つは0と $(3 \/ 2) k a^2$ のあいだを入れかわりながら変わり、和が $(3 \/ 2) k a^2$ で一定です。すべてのおもりが同時に止まる瞬間があるので、運動エネルギーは0になります。山が回る動きでは、どの瞬間にも、速いおもりと遅いおもりが混ざっていて、2乗の和が変わりません。
    #kotae[山が回る動きでは、どちらも $(3 \/ 2) k a^2$ で一定。その場の振動では、0と $(3 \/ 2) k a^2$ のあいだを、和を一定に保って入れかわる。]
  ]
  #verify(
    unit: [$k a^2$ は（N/m）× m² で J です。$n theta$ と $omega t$ は、どちらも単位のない角です。],
    limit: [隣との位相のずれ $theta$ を0にすると、角振動数 $omega = 2 sqrt(k \/ m) sin(theta \/ 2)$ も0で、$x_n = a$ です。6つが同じだけずれて止まったままで、ばねは伸びず、エネルギーも0です。隣とのずれがないので、回る山もありません。],
    number: [(4) の全体のエネルギー $3 k a^2$ は、(1) の2つの基準振動のエネルギー $(3 \/ 2) k a^2$ を2つ足したものです。直交する基準振動どうしでは、エネルギーがただ足されることと合います。],
  )
  #pitfall[
    #slip([$cos(n theta - omega t)$ のマイナスを見て、山は番号の減る向きに回ると答える], [山は $n theta - omega t = 0$ となる $n$ にあります。$t$ が増えると、$n = omega t \/ theta$ も増えます。], [$t = T \/ 6$ のずれを1つ計算します。$n = 1$ で $cos 0 degree = 1$ となり、山は6番の次の1番に移っています。$n theta + omega t$ なら逆に回ります。])
    #slip([ばねのポテンシャルエネルギーを、$(1 \/ 2) k$ とずれの2乗の和の積とする], [ばねのエネルギーは、ずれそのものでなく、隣との差（伸び）で決まります。], [この問題では、伸びの2乗の和もずれの2乗の和も $3 a^2$ で、答えが同じになって気づけません。$theta = 120 degree$ なら、伸びの2乗の和は $9 a^2$、ずれの2乗の和は $3 a^2$ と違うので、気づけます。])
  ]
  #further[
    山が回れるのは、2つの形の角振動数が等しく、位相の差がいつまでも変わらないからです。おもりの1つを少し重くすると、2つの角振動数がわずかに分かれ、回る動きは長くは続きません。量子力学でも、縮退したエネルギーが小さな力で分かれるようすを、同じように調べます（第43巻第3節「縮退のある摂動論」）。
  ]
]
