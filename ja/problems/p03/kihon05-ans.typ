#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：a = 4.0 mm、ω = 70 rad/s。板（青）と、x = 2.0 mm で離れた砂粒（橙）の高さ。横軸は t（s）を 0.01 s ごと
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (95, 0.34)
  let (a, w, g) = (4.0, 70.0, 9800.0)          // mm、rad/s、mm/s²
  let tl = calc.pi * 2 / 3 / w                  // t = 0 がいちばん低いところ：x = −a cos ωt。x = +2 は ωt = 2π/3
  let vl = a * w * calc.sin((calc.pi * 2 / 3) * 1rad)
  let ta = tl + vl / g                          // いちばん高いところに着く時刻
  let sand = t => 2.0 + vl * (t - tl) - g * (t - tl) * (t - tl) / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (0.079 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.6 * sy), (0, 6.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.079 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 6.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$（mm）])
  for (tt, s, an, dy) in ((0.02, [0.02], "south-east", 0.1), (0.04, [0.04], "north", -0.14), (0.06, [0.06], "north", -0.14)) {
    line((tt * sx, -0.06), (tt * sx, 0.06), stroke: st)
    content((tt * sx, dy), anchor: an, lab(size: 8pt, fill: c.sub, s))
  }
  for yy in (-4, 2, 4, 5) {
    line((-0.06, yy * sy), (0.06, yy * sy), stroke: st)
    content((-0.12, yy * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#yy$])
  }
  line((0, 2 * sy), (0.074 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(t => -a * calc.cos(w * t * 1rad), 0, 0.074, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(sand, tl, ta + 0.0175, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((tl * sx, 2 * sy), radius: 0.07, fill: c.red, stroke: none)
  circle((ta * sx, 5 * sy), radius: 0.07, fill: c.orange, stroke: none)
  content((tl * sx - 0.12, 2 * sy + 0.08), anchor: "south-east", lab(fill: c.red)[離れる])
  content((ta * sx + 0.1, 5 * sy + 0.08), anchor: "south-west", lab(fill: c.orange)[砂粒])
  content((0.066 * sx, 1.0 * sy), anchor: "south-west", lab(fill: c.blue)[板])
})

#solution([5], level: "kihon", title: [はね上がる砂], aim: [単振動の加速度 $-omega^2 x$ を力と結びつけ、「離れる」を「垂直抗力が0になる」と読みかえること。], fuda: "3-5", back: [第5節の単振動の速度と加速度])[
  #plan[砂粒が板といっしょに動くあいだは、砂粒の加速度も $x'' = -omega^2 x$ です。運動方程式から $N$ を求め、板は引っ張れないので $N >= 0$ という条件をつけます。離れたあとの砂粒には重力しかはたらかないので、離れた瞬間の高さと速さから、力学的エネルギー保存則で届く高さを求めます。]
  #solve[
    #strong[(1)]　上向きを正とした砂粒の運動方程式は $m x'' = N - m g$ です。板といっしょに動くので $x'' = -omega^2 x$ で、これを入れて $N$ について解きます。
    $ N = m g + m x'' = m (g - omega^2 x) $
    #kotae[$N = m (g - omega^2 x)$。]

    #strong[(2)]　板は砂粒を引っ張れないので、いっしょに動くには $N >= 0$ が必要です。(1) の $N$ は $x$ が大きいほど小さく、$x = a$ でいちばん小さい $m (g - a omega^2)$ になります。ここで $N >= 0$ なら、ほかの高さでも $N >= 0$ なので、条件は $a omega^2 <= g$ です。

    $a = 2.0 times 10^(-3)$~m では、$omega^2 <= 9.8 \/ (2.0 times 10^(-3)) = 4900$（単位は 1/s²）から、$omega <= 70$~rad/s です。振動数は $omega \/ (2 pi)$ なので、約 11 Hz までです。
    #kotae[$a omega^2 <= g$。$a = 2.0$~mm なら、$omega$ は 70 rad/s、振動数は約 11 Hz まで。]

    #strong[(3)]　いちばん低い $x = -a$ では $N = m (g + a omega^2) > 0$ なので、砂粒は板に押されて上がっていきます。$N$ は上がるにつれて小さくなり、0になるのは
    $ x = g / omega^2 = 9.8 / 4900 = 2.0 times 10^(-3) "m" $
    のときです。板のいちばん高いところ（4.0 mm）より下で、砂粒は離れます。

    このときの速さは、$x = a cos omega t$、$v = -a omega sin omega t$ から $v^2 = omega^2 (a^2 - x^2)$ となることを使って
    $ v^2 = 4900 times (16 - 4.0) times 10^(-6) = 0.0588 quad "より" quad v = 70 times 2 sqrt(3) times 10^(-3) approx 0.24 "m/s" $
    です。離れたあとは重力だけなので、砂粒はさらに
    $ v^2 / (2 g) = 0.0588 / 19.6 = 3.0 times 10^(-3) "m" $
    だけ上がり、中心から $2.0 + 3.0 = 5.0$~mm の高さに届きます。

    板がいちばん高くなる前に離れるのは、離れるかどうかを決めるのが、板の速度の向きではなく、加速度だからです。離れた砂粒の下向きの加速度は $g$ です。板の下向きの加速度 $omega^2 x$ は、$x = 2.0$~mm でちょうど $g$ になり、それより上では $g$ をこえます。板のほうが急に遅くなるので、砂粒は板より速いまま上がり、板から離れていきます。

    上がる途中で、板に追いつかれることもありません。板が $x = 2.0$~mm より上にいるあいだは、板の下向きの加速度のほうが大きいので、砂粒と板のあいだは開き続けます。この時間は、$cos omega t$ が $1 \/ 2$ より大きい、角 $omega t$ で $2 pi \/ 3$ の分で、約 0.030 s です。砂粒は、それより早く、離れてから $v \/ g approx 0.025$~s 後に、いちばん高いところに着きます。
    #kotae[高さ 2.0 mm で、速さ約 0.24 m/s で離れ、高さ 5.0 mm まで届く。\ 離れるのは、板の下向きの加速度が $g$ に届いたとき。板が止まるときではない。]
  ]
  #zu([2], fig-k05a, [$a = 4.0$~mm、$omega = 70$~rad/s のときの、板（青）と砂粒（橙の破線）の高さ。いちばん低いところを $t = 0$ とした。砂粒は $x = 2.0$~mm で板から離れ、板より高い 5.0 mm まで上がる。])
  #verify(
    unit: [$g \/ omega^2$ の単位は $("m/s"^2) \/ (1 \/ "s"^2) = "m"$、$v^2 \/ (2 g)$ の単位は $("m"^2\/"s"^2) \/ ("m/s"^2) = "m"$ で、どちらも長さです。],
    limit: [(3) を文字で計算すると、届く高さは $g \/ (2 omega^2) + a^2 omega^2 \/ (2 g)$ です。離れるか離れないかの境目の $a = g \/ omega^2$ では $a \/ 2 + a \/ 2 = a$ となり、板のいちばん高いところと一致します。],
  )
  #pitfall[
    #slip([「板がいちばん高くなって下がりはじめるとき、砂粒は離れる」と考える], [そこまでいっしょに動くと、(1) から $N = m (g - 2 g) = -m g$ で、板が砂粒を下へ引っ張ることになります。], [届く高さが、板と同じ 4.0 mm になります。はね上がった砂粒が板より高く上がらないのは、おかしいとわかります。])
    #slip([力の向きを取りちがえて、$N = m (g + omega^2 x)$ とする], [$x > 0$ では加速度は下向きなので、$N$ は重力より小さくなります。], [離れるのが中心より下の $x = -2.0$~mm になります。そこでは板が上向きに加速していて、砂粒をいちばん強く押すはずのほうです。])
  ]
  #further[$n = a omega^2 \/ g$ とおくと、届く高さは板の振幅の $(n + 1 \/ n) \/ 2$ 倍です（$n >= 1$）。この問題は $n = 2$ で、$5 \/ 4$ 倍でした。板の加速度が $g$ の何倍かという1つの数だけで、はね上がり方が決まります。]
]
