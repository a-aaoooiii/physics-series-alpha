#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上は φ(t) = arctan 2t、下は dφ/dt = 2/(1 + 4t²)
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  let gst = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let x0 = -2.25 * sx
  // 上の段
  let sy = 0.72
  let oy = 0
  line((x0, oy), (2.3 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, oy - 1.75 * sy), (x0, oy + 1.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.3 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((x0, oy + 1.95 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi$（rad）])
  let P = calc.pi
  for (v, t) in ((P / 2, [$pi \/ 2$]), (P / 4, [$pi \/ 4$]), (0, [$0$]), (-P / 4, [$-pi \/ 4$]), (-P / 2, [$-pi \/ 2$])) {
    line((x0 - 0.06, oy + v * sy), (x0 + 0.06, oy + v * sy), stroke: st)
    content((x0 - 0.12, oy + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for v in (P / 2, -P / 2) { line((x0, oy + v * sy), (2.2 * sx, oy + v * sy), stroke: gst) }
  curve(t => (t * sx, oy + calc.atan(2 * t).rad() * sy), -2, 2, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  // 下の段
  let sy2 = 0.78
  let oy2 = -3.6
  line((x0, oy2), (2.3 * sx, oy2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, oy2 - 0.1), (x0, oy2 + 2.35 * sy2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.3 * sx + 0.06, oy2), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((x0 - 0.1, oy2 + 2.35 * sy2 + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$upright(d) phi \/ upright(d) t$（rad/s）])
  for k in (1, 2) {
    line((x0 - 0.06, oy2 + k * sy2), (x0 + 0.06, oy2 + k * sy2), stroke: st)
    content((x0 - 0.12, oy2 + k * sy2), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
    line((x0, oy2 + k * sy2), (if k == 1 { 0.5 } else { 0 } * sx, oy2 + k * sy2), stroke: gst)
  }
  curve(t => (t * sx, oy2 + 2 / (1 + 4 * t * t) * sy2), -2, 2, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  // 目盛り
  for (v, t) in ((-2, [$-2$]), (-1, [$-1$]), (-0.5, [$-0.5$]), (0, [$0$]), (0.5, [$0.5$]), (1, [$1$]), (2, [$2$])) {
    line((v * sx, oy2 - 0.06), (v * sx, oy2 + 0.06), stroke: st)
    content((v * sx, oy2 - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    line((v * sx, oy - 0.06), (v * sx, oy + 0.06), stroke: st)
  }
  // 上下をつなぐ線と点
  for v in (-0.5, 0, 0.5) {
    let up = calc.atan(2 * v).rad() * sy
    line((v * sx, oy + up), (v * sx, oy2), stroke: gst)
    circle((v * sx, oy + up), radius: 0.06, fill: c.blue, stroke: none)
    circle((v * sx, oy2 + 2 / (1 + 4 * v * v) * sy2), radius: 0.06, fill: c.orange, stroke: none)
  }
})

// 図3：速度 v を、見ている線に沿った分と、直角な分に分ける
#let fig-k04b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, x) = (2.1, 2.1)
  let L = calc.sqrt(a * a + x * x)
  line((-0.8, a), (6.4, a), stroke: (paint: c.ink, thickness: 1pt))
  line((0, 0), (0, a), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (x, a), stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.14, -0.05), anchor: "west", lab[カメラ])
  content((-0.1, a / 2), anchor: "east", lab[$a$])
  content((x / 2 + 0.12, a / 2 - 0.1), anchor: "north-west", lab(fill: c.blue)[$L$])
  // 角 φ
  let ph = calc.atan2(a, x)
  line(..range(21).map(i => { let q = ph * i / 20; (0.7 * calc.sin(q), 0.7 * calc.cos(q)) }), stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.38, 0.92), lab[$phi$])
  // 速度 v と、2つの分
  let V = 2.2
  let (ux, uy) = (x / L, a / L)
  let par = V * ux
  let tip = (x + V, a)
  let foot = (x + par * ux, a + par * uy)
  arr((x, a), tip, color: c.orange, w: 1.3pt)
  content((x + V + 0.08, a + 0.05), anchor: "south-west", lab(fill: c.orange)[$v$])
  arr((x, a), foot, color: c.sub, w: 0.9pt)
  line(foot, tip, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  // 直角な分（車の位置から描く）
  let perp = V * uy
  let pt = (x + perp * uy, a - perp * ux)
  arr((x, a), pt, color: c.green, w: 1.3pt)
  line(pt, tip, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((pt.at(0) + 0.1, pt.at(1) - 0.02), anchor: "north-west", lab(fill: c.green)[直角な分 $v cos phi = v dot a \/ L$])
  content((foot.at(0) + 0.05, foot.at(1) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[見ている線に沿った分])
  circle((x, a), radius: 0.08, fill: c.orange, stroke: none)
  content((x - 0.1, a + 0.1), anchor: "south-east", lab[車])
})

#solution([4], level: "kihon", title: [走る車を追うカメラの、向きの変わる速さ], aim: [角を $arctan$ で書いて合成関数の微分で変わる速さを求め、その式を、図形の意味がわかる形に読みかえること。], fuda: "2-3, 1-3", back: [第3節の $(arctan x)' = 1 \/ (1 + x^2)$ と、第1巻の合成関数の微分])[
  #plan[カメラから道までの $a$ と、車が真正面から進んだ $v t$ が、直角三角形の2辺です。$tan phi = v t \/ a$ から $phi$ を $arctan$ で書き、中の関数の導関数 $v \/ a$ を忘れずに微分します。(3) は、式の $a^2 + v^2 t^2$ が、三平方の定理で $L^2$ であることに気づくと、図と結びつきます。]
  #solve[
    #strong[(1)]　時刻 $t$ に、車は真正面から $v t$ だけ進んでいます（$t < 0$ なら手前にいて、$v t$ は負です）。図1の直角三角形から $tan phi = v t \/ a$ で、$phi$ は $-pi \/ 2$ と $pi \/ 2$ のあいだにあるので
    $ phi = arctan (v t) / a $
    です。$u = v t \/ a$ とおくと、$arctan u$ の導関数は $1 \/ (1 + u^2)$、$u$ を $t$ で微分すると $v \/ a$ なので、合成関数の微分から
    $ (dif phi) / (dif t) = 1 / (1 + (v t \/ a)^2) dot v / a $
    です。分子と分母に $a^2$ をかけると、次の形になります。
    $ (dif phi) / (dif t) = (a^2) / (a^2 + v^2 t^2) dot v / a = (v a) / (a^2 + v^2 t^2) $
    #kotae[$phi = arctan (v t \/ a)$、$upright(d) phi \/ upright(d) t = v a \/ (a^2 + v^2 t^2)$。]

    #strong[(2)]　$v \/ a = 24 \/ 12 = 2$（1/s）なので、$t$ を s で測ると
    $ phi = arctan 2 t, quad (dif phi) / (dif t) = 2 / (1 + 4 t^2) $
    です。$1 + 4 t^2$ がいちばん小さい $t = 0$ で、$upright(d) phi \/ upright(d) t$ はいちばん大きく、2 rad/s です。

    半分の 1 rad/s になるのは $1 + 4 t^2 = 2$、つまり $t = plus.minus 0.5$~s のときです。このとき $2 t = plus.minus 1$ なので、$phi = plus.minus pi \/ 4$（$plus.minus 45 degree$）です。

    グラフは図2です。$phi$ は増え続け、$t = 0$ で傾きがいちばん急です。時間がたつと $pi \/ 2$ に近づきますが、道と平行な向きより先は向かないので、こえることはありません。$upright(d) phi \/ upright(d) t$ は左右対称の山で、両端の $t = plus.minus 2$~s では $2 \/ 17 approx 0.12$~rad/s です。
    #kotae[グラフは図2。いちばん大きいのは $t = 0$ の 2 rad/s。\ 半分の 1 rad/s になるのは $t = plus.minus 0.5$~s で、$phi = plus.minus pi \/ 4$。]

    #zu([2], fig-k04a, [上：カメラの向きの角 $phi$。下：その変わる速さ $upright(d) phi \/ upright(d) t$。$t = plus.minus 0.5$~s（$phi = plus.minus pi \/ 4$）で、変わる速さはいちばん大きな値の半分になる。])

    #strong[(3)]　三平方の定理から $L^2 = a^2 + v^2 t^2$ なので、(1) の分母は $L^2$ で、$upright(d) phi \/ upright(d) t = v a \/ L^2$ です。これを $v dot (a \/ L)$ と $1 \/ L$ の積に分けて読みます。

    図3で、車の速度を、カメラと車を結ぶ線に沿った分と、その線に直角な分に分けます。沿った分は、車までの距離を変えるだけで、カメラの向きを変えません。向きを変えるのは、直角な分です。車の進む向き（道の向き）と、線に直角な向きのなす角は $phi$ なので、直角な分は $v cos phi$ です。図1の直角三角形から $cos phi = a \/ L$ なので、これが $v dot a \/ L$ です。

    残りの $1 \/ L$ は、「同じ動きでも、遠いほど小さな角に見える」ことを表します。短い時間 $Delta t$ に、車が線に直角な向きに $s = v (a \/ L) Delta t$ だけ動くと、$s$ は半径 $L$ の円の短い弧とみなせます。弧度法では、角は「弧の長さ $div$ 半径」なので、向きの変化は $Delta phi approx s \/ L$ です。
    #kotae[$L^2 = a^2 + v^2 t^2$ から $upright(d) phi \/ upright(d) t = v a \/ L^2$。\ $v dot a \/ L$ は、速度のうち、カメラと車を結ぶ線に直角な分。あとの $1 \/ L$ は、直角な動きを角に直すときに距離で割る分。]

    #zu([3], fig-k04b, [車の速度 $v$（橙）を、見ている線に沿った分（灰色）と、直角な分（緑）に分ける。カメラの向きを変えるのは、直角な分。])
  ]
  #verify(
    unit: [$v a \/ L^2$ の単位は $("m/s" dot "m")\/"m"^2 = 1\/"s"$ です。角は単位のない数なので、角の変わる速さの単位 rad/s と合います。],
    number: [$t = -0.5$~s から 0.5 s までの 1 s で、$phi$ は $pi \/ 2 approx 1.57$~rad 変わります。平均の速さ 1.57 rad/s は、この区間のいちばん小さい値 1 rad/s と、いちばん大きい値 2 rad/s のあいだにあります。],
    limit: [車が限りなく遠くから来て限りなく遠くへ去るまで、$upright(d) phi \/ upright(d) t$ を全部の時刻で積分すると、$phi$ の変化 $pi \/ 2 - (-pi \/ 2) = pi$ です。片方の端の向きから反対の端の向きまで、ちょうど半回転することと合います。],
  )
  #pitfall[
    #slip([中の関数の導関数 $v \/ a$ をかけ忘れて、$1 \/ (1 + v^2 t^2 \/ a^2)$ とする], [$phi$ を $t$ で微分するには、$u = v t \/ a$ の導関数も要ります。], [この式には単位がなく、角の変わる速さの単位 1/s になりません。$t = 0$ での値も、2 rad/s でなく1になります。])
    #slip([車の速さ $v$ を、そのまま距離で割って $v \/ L$ とする], [向きを変えるのは、速度のうち、見ている線に直角な分だけです。], [$t = 0$ では $L = a$ で、同じ 2 rad/s になり、気づけません。$t = 0.5$~s では、$L = 12 sqrt(2)$~m から約 1.41 rad/s となり、(2) の 1 rad/s と合いません。])
  ]
  #further[いちばん大きな値は $v \/ a$ なので、道までの距離を半分の 6 m にすると、カメラは2倍の 4 rad/s で向きを変えなければなりません。「速度の直角な分を距離で割ると、角の変わる割合になる」ことは、惑星の動きを調べる第6巻第4節「極座標の運動方程式」でも使います。]
]
