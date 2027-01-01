#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：2人の x-t グラフ（A は破線の直線、B は t = 4 s まで放物線、そのあと水平）。曲線は式から描く
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.5, 0.14)
  xy-axes(x0: 0, x1: 10, y0: 0, y1: 21, sx: sx, sy: sy, xt: (2, 4, 6, 8, 10), yt: (4, 8, 12, 16, 20), xl: [$t$（s）], yl: [$x$（m）])
  fplot(t => 8 * t - t * t, 0, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  line((4 * sx, 16 * sy), (10 * sx, 16 * sy), stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, 0), (10 * sx, 20 * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  // t = 3 s で B のグラフに接する直線（傾き 2 m/s。A の直線と平行）
  line((1.5 * sx, 12 * sy), (4.5 * sx, 18 * sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  // いちばん離れる時刻の縦の開き
  line((3 * sx, 6 * sy), (3 * sx, 15 * sy), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
  content((3 * sx + 0.1, 10.5 * sy), anchor: "west", lab(fill: c.red)[9 m])
  circle((8 * sx, 16 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((8 * sx + 0.05, 16 * sy - 0.16), anchor: "north-west", lab[追いつく])
  content((10 * sx + 0.08, 20 * sy), anchor: "west", lab(fill: c.orange)[A])
  content((10 * sx + 0.08, 16 * sy), anchor: "west", lab(fill: c.blue)[B])
})

#solution([1], level: "kihon", title: [2人が出会うとき、いちばん離れるとき], aim: [位置の差の導関数（速度の差）の符号から、差がいちばん大きい時刻を読むこと。式を使ってよい範囲に気をつけること。], fuda: "1-1, 1-2", back: [第1節の位置の関数、第2節の速度と導関数])[
  #plan[2人の距離は位置の差 $L(t) = x_B (t) - x_A (t)$ です。$L$ の変化の割合は速度の差 $v_B - v_A$ なので、その符号が変わる時刻に、差がいちばん大きくなります。B は $t = 4$~s に止まるので、その前とあとで式を分けます。]
  #solve[
    #strong[(1)]　B は $t = 4$~s に $x_B (4) = 32 - 16 = 16$~m で止まるので、$t >= 4$ では $x_B (t) = 16$ です。位置は次の表のとおりです。
    #align(center, table(columns: 7, align: center, inset: (x: 8pt, y: 4pt), stroke: 0.5pt + c.sub,
      [$t$（s）], [0], [2], [4], [6], [8], [10],
      [$x_A$（m）], [0], [4], [8], [12], [16], [20],
      [$x_B$（m）], [0], [12], [16], [16], [16], [16],
    ))
    A は直線、B は $t = 4$~s まで上に凸の放物線で、そのあとは水平な直線です。B の速度 $v_B = 8 - 2 t$ は $t = 4$~s でちょうど0なので、放物線と水平な直線は、折れずにつながります。
    #kotae[$t >= 4$ で $x_B (t) = 16$。2人の位置は上の表、グラフは図1のとおり。]

    #strong[(2)]　B が動いている $0 < t <= 4$ で $x_A = x_B$ とおくと
    $ 2 t = 8 t - t^2 quad "より" quad t (t - 6) = 0 $
    で、$t = 0$ か $t = 6$ です。どちらも $0 < t <= 4$ に入らないので、このあいだは追いつきません。

    B が止まったあとの $t >= 4$ では、$2 t = 16$ から $t = 8$ です。A の位置は $2 times 8 = 16$~m で、B が止まっている位置と合います。
    #kotae[A が B に追いつくのは $t = 8$~s、位置は $x = 16$~m。]

    #strong[(3)]　$t = 2$~s には B が前にいて、(2) から2人は $t = 8$~s まで出会わないので、$0 < t < 8$ では B がずっと前にいます。2人の距離は $L = x_B - x_A$ です。B が動いている $0 <= t <= 4$ では
    $ L = 8 t - t^2 - 2 t = 6 t - t^2, quad (dif L) / (dif t) = 6 - 2 t $
    です。$dif L \/ upright(d) t$ は $t < 3$ で正（距離が広がる）、$t > 3$ で負（距離が縮む）なので、$L$ は $t = 3$~s でいちばん大きく、$L(3) = 18 - 9 = 9$~m です。B が止まったあとの $4 <= t <= 8$ では $L = 16 - 2 t$ で、8 m から 0 m へ減るだけなので、9 m をこえません。

    $t = 3$~s の速度は、$v_B (3) = 8 - 6 = 2$~m/s で、$v_A = 2$~m/s と等しくなっています。等しくなる理由は、距離の変化の割合が速度の差だからです。足し算と定数倍の規則から
    $ (dif L) / (dif t) = (dif x_B) / (dif t) - (dif x_A) / (dif t) = v_B - v_A $
    と書けます。

    グラフで見ると、図1の縦の開きが $L$ です。縦の開きは、B のグラフの傾きが A の直線の傾きより大きいあいだは増え、小さくなると減ります。その変わり目で開きがいちばん大きくなり、そこでは2つの傾きが等しい（B のグラフの接線が A の直線と平行になる）のです。
    #kotae[$t = 3$~s に、9 m。距離の変化の割合は速度の差なので、距離が増えるのをやめて減りはじめるその時刻に、2人の速度が等しい。]
  ]
  #zu([1], fig-k01a, [2人の $x$-$t$ グラフ。A（破線）は傾き 2 m/s の直線、B（実線）は放物線のあと水平。縦の開きは $t = 3$~s に 9 m でいちばん大きく、そこで B のグラフに接する直線（点線）は A の直線と平行。])
  #verify(
    unit: [ブレーキの加速度の大きさ $b = 2 space "m/s"^2$ と、はじめの速度の差 6 m/s で書くと、$L = 6 t - (b \/ 2) t^2$ で、いちばん大きな距離は（$t = 6 \/ b$ での値）$6^2 \/ (2 b) = 9$~m です。単位は $("m/s")^2 \/ ("m/s"^2) = "m"$ で、距離になっています。],
    limit: [A の速さを $u$ とすると、いちばん離れるのは $t = (8 - u) \/ 2$、距離は $(8 - u)^2 \/ 4$ です。$u -> 0$（A が動かない）では 4 s・16 m で、B が止まる時刻と位置に戻ります。],
  )
  #pitfall[
    - 「$2 t = 8 t - t^2$ を解いて、$t = 6$~s に追いつく」→$x_B = 8 t - t^2$ は $t <= 4$ だけの式で、$t = 6$ で使うと、16 m で止まったはずの B が、12 m まで戻ってくることになります。→答えの時刻が、式を使ってよい範囲に入っているかを確かめます。
  ]
  #further[ブレーキがゆるく、B が $x_B = 8 t - t^2 \/ 2$ で進んで $t = 8$~s に 32 m で止まるなら、式だけを解いた $t = 12$~s ではなく、$t = 16$~s に追いつきます（いちばん離れるのは $t = 6$~s で、18 m）。]
]
