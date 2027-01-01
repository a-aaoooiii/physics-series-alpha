#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左は海から見た図、右は A から見た図。どちらも 25 m を 1 cm で描く
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1 / 25
  let dot(p, col) = circle(p, radius: 0.075, fill: col, stroke: none)
  let ring(p, col) = circle(p, radius: 0.08, fill: white, stroke: (paint: col, thickness: 1pt))
  // ── 左：海から見た図
  line((0, 0), (130 * k, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line((100 * k, -50 * k), (100 * k, 45 * k), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  arr((0, 0), (1.3, 0), color: c.blue, w: 1.3pt)
  arr((100 * k, -50 * k), (100 * k, -50 * k + 0.98), color: c.orange, w: 1.3pt)
  ring((0, 0), c.blue)
  ring((100 * k, -50 * k), c.orange)
  dot((88 * k, 0), c.blue)
  dot((100 * k, 16 * k), c.orange)
  content((0, 0.15), anchor: "south", lab(fill: c.blue)[A（時刻 0）])
  content((100 * k, -50 * k - 0.14), anchor: "north", lab(fill: c.orange)[B（時刻 0）])
  content((0.65, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[4.0 m/s])
  content((100 * k - 0.1, -50 * k + 0.5), anchor: "east", lab(size: 8pt, fill: c.orange)[3.0 m/s])
  content((88 * k - 0.05, 0.13), anchor: "south-east", lab(size: 8pt, fill: c.blue)[22 s])
  content((100 * k + 0.12, 16 * k), anchor: "west", lab(size: 8pt, fill: c.orange)[22 s])
  content((2.0, -3.0), anchor: "north", lab[海から見た図])
  // ── 右：A から見た図
  let o = (7.6, 0)
  let q(x, y) = (o.at(0) + x * k, o.at(1) + y * k)
  line((o.at(0) - 1.1, 0), (o.at(0) + 4.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((o.at(0), -2.2), (o.at(0), 1.9), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((o.at(0) + 4.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[東])
  content((o.at(0), 1.95), anchor: "south", lab(size: 8pt, fill: c.sub)[北])
  line(q(100, -50), q(-20, 40), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  arr(q(100, -50), q(68, -26), color: c.orange, w: 1.3pt)
  content(q(86, -34), anchor: "south-west", lab(size: 8pt, fill: c.orange)[5.0 m/s])
  line((o.at(0), 0), q(12, 16), stroke: (paint: c.red, thickness: 1.4pt))
  // 直角の印（線の向き (−0.8, 0.6)、A へ向かう向き (−0.6, −0.8)）
  let s = 3.2
  line(q(12 + 0.8 * s, 16 - 0.6 * s), q(12 + 0.8 * s - 0.6 * s, 16 - 0.6 * s - 0.8 * s), q(12 - 0.6 * s, 16 - 0.8 * s), stroke: (paint: c.red, thickness: 0.6pt))
  ring(q(100, -50), c.orange)
  dot(q(12, 16), c.orange)
  dot((o.at(0), 0), c.blue)
  content((o.at(0) - 0.1, -0.08), anchor: "north-east", lab(fill: c.blue)[A])
  content(q(100, -53.5), anchor: "north", lab(fill: c.orange)[B（時刻 0）])
  content(q(15.5, 18), anchor: "south-west", lab(size: 8pt, fill: c.orange)[22 s：(12, 16)])
  content((o.at(0) - 0.12, 0.42), anchor: "east", lab(size: 8pt, fill: c.red)[20 m])
  content((o.at(0) + 1.7, -3.0), anchor: "north", lab[A から見た図])
})

#solution([6], level: "kihon", title: [2隻の船は、どこまで近づくか], aim: [動く2つの物体の問題を、片方に乗り移って「1つの点が直線を進む」問題に直し、最も近い距離と、ぶつかる条件を読むこと。], fuda: "7-5", back: [第5節のガリレイ変換と、速度の変わり方])[
  #plan[2隻がどちらも動いていると、最も近づく瞬間は図から読みにくくなります。そこで A といっしょに動く座標系に移ります。A は止まり、B だけが一定の速度でまっすぐ動くので、最も近い距離は、A から B の動く線へ下ろした垂線の長さになります。]
  #solve[
    #strong[(1)]　A は海に対して $(4.0, 0)$~m/s で動くので、A の座標系で見た速度は、海から見た速度からこれを引いたものです。B の速度は
    $ (0, 3.0) - (4.0, 0) = (-4.0, 3.0) "m/s" $
    で、大きさは $sqrt(4.0^2 + 3.0^2) = 5.0$~m/s です。時刻0の位置は $(100, -50)$~m なので、時刻 $t$（s）の B の位置は、次のとおりです。
    $ (x, y) = (100 - 4 t, -50 + 3 t) $

    B は図1の右の破線の上を、左上へ進みます。A からの距離の2乗は
    $ (100 - 4 t)^2 + (-50 + 3 t)^2 = 25 t^2 - 1100 t + 12500 = 25 (t - 22)^2 + 400 $
    です。最も小さくなるのは $t = 22$~s のときで、距離は $sqrt(400) = 20$~m です。そのときの B は $(12, 16)$~m、つまり A の東へ 12 m、北へ 16 m のところにいます。
    #kotae[西へ 4.0 m/s、北へ 3.0 m/s（大きさ 5.0 m/s）の一定の速度。最も近づくのは 22 s 後で、距離は 20 m。図は図1の右。]
    #zu([1], fig-k06a, [左：海から見た航路。白い丸が時刻0、色のついた点が 22 s 後の位置。右：A から見た B の動き。B は一定の速度でまっすぐ進み、A から線へ下ろした垂線の長さ 20 m が、最も近い距離になる。])

    #strong[(2)]　時刻0の A の位置を海の上の原点とすると、A の航路は直線 $y = 0$、B の航路は直線 $x = 100$~m なので、交点は $(100, 0)$ です。A が交点に着くのは $100 \/ 4.0 = 25$~s、B が着くのは $50 \/ 3.0 approx 16.7$~s です。

    ぶつかるには、2隻が同じ点に#strong[同じ時刻に]いなければなりません。航路の図には時刻が描かれていないので、交わっているだけでは、ぶつかるとは言えません。ここでは B が先に交点を通り、A が着くころには、もう北へ 25 m 進んでいます。A から見た図では、B の動く線が A を通らないことが、ぶつからないことを表しています。
    #kotae[A は 25 s、B はおよそ 16.7 s。交点を通る時刻が違うので、ぶつからない。]

    #strong[(3)]　A から見た B の位置を $bold(r)$、速度を $bold(v)$（一定）とします。方角が変わらないとは、$bold(r)$ の向きが変わらないことです。短い時間 $Delta t$ のあいだに $bold(r)$ は $bold(v) Delta t$ だけ変わるので、向きが変わらないためには、$bold(v)$ が $bold(r)$ と同じ直線の向きでなければなりません。

    しかも近づいてくるのですから、$bold(v)$ は $bold(r)$ と反対の向き、つまり A に向かう向きです。$bold(v)$ は一定なので、B は A に向かう直線の上をそのまま進み、いつか A に着きます。方角が変わるなら、$bold(v)$ は A からそれた向きなので、B の動く線は A を通りません。

    この問題では、B は、はじめ $(100, -50)$ で東より南寄りに見えます。16.7 s 後には $(33.3, 0)$ で真東、22 s 後には $(12, 16)$ で東より北寄りに見えます。方角が変わっていくので、ぶつかりません。
    #kotae[方角が変わらずに近づくなら、一定の速度 $bold(v)$ が A をまっすぐ向いているから。\ この問題の B の方角は、南寄りの東から北寄りの東へ変わる。]
  ]
  #verify(
    limit: [B がはじめ、東へ 100 m、南へ 75 m のところにいたとします。$(100, -75)$ は速度 $(-4, 3)$ の $-25$ 倍なので、B は A に向かって進み、25 s 後にぶつかります。海の上でも、2隻が交点に着く時刻は、どちらも 25 s です。],
    number: [22 s 後の B の位置 $(12, 16)$ と速度 $(-4, 3)$ の内積は $-48 + 48 = 0$ で、垂直です。垂線の足で最も近くなることと合っています。],
    other: [外積の大きさからも出せます。時刻0の位置と速度がつくる平行四辺形の面積は $abs(100 times 3 - (-50) times (-4)) = 100$ で、底辺を速さ 5 とすると、高さは $100 \/ 5 = 20$~m です。],
  )
  #pitfall[
    - 「航路の交点のあたりで、最も近づく」と考える→B が交点を通る 16.7 s の距離は 33.3 m、A が通る 25 s の距離は 25 m で、どちらも 20 m より遠くなっています。→1つの時刻だけでなく、少し前とあとの距離も計算すると気づけます。
    - B の速度から引くはずの A の速度を、足したり、逆に引いたりする→足して $(4, 3)$ とすると $t = -10$~s、逆に引いて $(4, -3)$ とすると $t = -22$~s で、最も近い時刻がどちらも負になります。→A が東へ進めば、止まっている物は西へ動いて見えるはず、と考えると向きを確かめられます。
  ]
  #further[A から見た図は、止まった的に粒子が飛んでくる図と同じです。A から B の動く線までの距離 20 m は、第7巻第9節「散乱と断面積」の衝突径数にあたります。2つの物体がどちらも動く衝突でも、片方に乗り移れば、「どれだけねらいがずれているか」を1つの長さで表せます。]
]
