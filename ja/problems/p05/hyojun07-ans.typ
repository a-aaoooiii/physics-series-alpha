#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左は uv 平面の正方形と格子（1/4 ごと）、右は x + iy = (u + iv)² で移した先
#let fig-square = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.4)
  // 左：uv 平面
  let a = 2.5
  line((-0.25, 0), (a + 0.6, 0), stroke: st, mark: mk)
  line((0, -0.25), (0, a + 0.6), stroke: st, mark: mk)
  content((a + 0.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
  content((0, a + 0.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
  rect((0, 0), (a, a), fill: c.gray-l, stroke: none)
  for k in (1, 3) {
    line((a * k / 4, 0), (a * k / 4, a), stroke: (paint: c.blue, thickness: 0.4pt))
    line((0, a * k / 4), (a, a * k / 4), stroke: (paint: c.orange, thickness: 0.4pt, dash: "dashed"))
  }
  line((a / 2, 0), (a / 2, a), stroke: (paint: c.blue, thickness: 1.1pt))
  line((0, a / 2), (a, a / 2), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line((a, 0), (a, a), stroke: (paint: c.blue, thickness: 1.7pt))
  line((0, 0), (0, a), stroke: (paint: c.blue, thickness: 1.7pt))
  line((0, a), (a, a), stroke: (paint: c.orange, thickness: 1.7pt, dash: "dashed"))
  line((0, 0), (a, 0), stroke: (paint: c.orange, thickness: 1.7pt, dash: "dashed"))
  content((a / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  content((a, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, a / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  content((-0.12, a), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  // 矢印
  arr((a + 0.55, a / 2 + 0.25), (a + 1.55, a / 2 + 0.25), color: c.ink, w: 0.9pt)
  content((a + 1.05, a / 2 + 0.36), anchor: "south", lab(size: 8pt)[2乗])
  // 右：xy 平面
  group({
    translate((7.6, 0))
    let s = 2.5
    let f(u, v) = ((u * u - v * v) * s, 2 * u * v * s * 0.999)
    // D をぬる
    let pts = range(0, 31).map(i => f(1, i / 30)) + range(0, 31).map(i => f(1 - i / 30, 1))
    line(..pts, close: true, fill: c.gray-l, stroke: none)
    line((-s - 0.45, 0), (s + 0.55, 0), stroke: st, mark: mk)
    line((0, -0.25), (0, 2 * s + 0.45), stroke: st, mark: mk)
    content((s + 0.61, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((0, 2 * s + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    for k in (1, 3) {
      curve(t => f(k / 4, t), 0, 1, n: 40, stroke: (paint: c.blue, thickness: 0.4pt))
      curve(t => f(t, k / 4), 0, 1, n: 40, stroke: (paint: c.orange, thickness: 0.4pt, dash: "dashed"))
    }
    curve(t => f(0.5, t), 0, 1, n: 40, stroke: (paint: c.blue, thickness: 1.1pt))
    curve(t => f(t, 0.5), 0, 1, n: 40, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
    curve(t => f(1, t), 0, 1, n: 60, stroke: (paint: c.blue, thickness: 1.7pt))
    curve(t => f(0, t), 0, 1, n: 10, stroke: (paint: c.blue, thickness: 1.7pt))
    curve(t => f(t, 1), 0, 1, n: 60, stroke: (paint: c.orange, thickness: 1.7pt, dash: "dashed"))
    curve(t => f(t, 0), 0, 1, n: 10, stroke: (paint: c.orange, thickness: 1.7pt, dash: "dashed"))
    content((s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
    content((-s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1$])
    content((0.12, 2 * s + 0.12), anchor: "west", lab(size: 8pt, fill: c.sub)[$2$])
    content(((1 - 0.5) * s + 0.62, 1.42 * s + 0.1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$y^2 = 4 (1 - x)$])
    content((-(1 - 0.5) * s - 0.62, 1.42 * s + 0.1), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$y^2 = 4 (1 + x)$])
  })
})

#solution([7], level: "hyojun", title: [複素数の2乗で、格子を曲げる], aim: [倍率が場所によって変わる座標の取りかえを、図に描いて使うこと。ヤコビアンの意味を、複素数のかけ算（回転と拡大）から読み直すこと。], fuda: "5-7", back: [第7節のヤコビアン（平面）、第2巻第6節の回転と拡大としての積])[
  #plan[
    曲がった線を描くには、$u$ と $v$ の一方を決まった値にして、もう一方を消し、$x$ と $y$ の式にします。

    面積は、$u v$ 平面では正方形の上の積分になり、範囲がただの数で済みます。その代わりに、倍率 $|J|$ をかけます。$x y$ 平面で直接積分する方法では、横の帯で見ると、左右の端がどちらも $y$ の式で書けます。
  ]
  #solve[
    #strong[(1)]　$ii^2 = -1$ を使って2乗を展開します。
    $ (u + ii v)^2 = u^2 + 2 ii u v + ii^2 v^2 = (u^2 - v^2) + 2 u v ii $
    実部と虚部をくらべて、$x = u^2 - v^2$、$y = 2 u v$ です。ヤコビアンは
    $ J = (partial x) / (partial u) (partial y) / (partial v) - (partial x) / (partial v) (partial y) / (partial u) = 2 u times 2 u - (-2 v) times 2 v = 4 (u^2 + v^2) $
    です。原点から離れるほど、倍率は大きくなります。
    #kotae[$x = u^2 - v^2$、$y = 2 u v$、$J = 4 (u^2 + v^2)$。]

    #strong[(2)]　辺ごとに、決まっている値を入れます。
    - 辺 $u = 1$：$x = 1 - v^2$、$y = 2 v$ です。$v = y \/ 2$ を1つ目の式に入れて整理すると、$y^2 = 4 (1 - x)$ になります。点 $(1, 0)$ から $(0, 2)$ までの放物線です。
    - 辺 $v = 1$：$x = u^2 - 1$、$y = 2 u$ です。$u = y \/ 2$ を入れて整理すると、$y^2 = 4 (1 + x)$ になります。点 $(-1, 0)$ から $(0, 2)$ までの放物線です。
    - 辺 $v = 0$：$x = u^2$、$y = 0$ で、$x$ 軸の上の0から1まで。
    - 辺 $u = 0$：$x = -v^2$、$y = 0$ で、$x$ 軸の上の $-1$ から0まで。
    $D$ は、2つの放物線と $x$ 軸で囲まれた図形です（図1）。

    中の2本の線も、同じように計算します。
    - $u = 1 \/ 2$：$y = v$ なので $x = 1 \/ 4 - y^2$。$(1 \/ 4, 0)$ から $(-3 \/ 4, 1)$ までです。
    - $v = 1 \/ 2$：$y = u$ なので $x = y^2 - 1 \/ 4$。$(-1 \/ 4, 0)$ から $(3 \/ 4, 1)$ までです。
    2本は、$u = v = 1 \/ 2$ の行き先 $(0, 1 \/ 2)$ で交わります。

    次に、対応を調べます。複素数を2乗すると、絶対値は2乗に、偏角は2倍になります。正方形の点は $u >= 0$、$v >= 0$ なので、偏角は $0 degree$ から $90 degree$ までで、移った先の偏角は $0 degree$ から $180 degree$ までです。

    この範囲では、移った先の絶対値と偏角がわかれば、もとの絶対値（正の平方根）と偏角（半分）が1つに決まります。偏角の決まらない原点も、もとは原点だけです。したがって、点は1つずつ対応します。
    #kotae[図1。$D$ は、$y^2 = 4 (1 - x)$、$y^2 = 4 (1 + x)$（どちらも $y >= 0$）と $x$ 軸で囲まれる。偏角が $90 degree$ までなので、2倍しても重ならず、1つずつ対応する。]

    #zu([1], fig-square, [左の正方形の格子を2乗すると、右の曲がった格子になる。青の実線は $u$ が一定の線、橙の破線は $v$ が一定の線（細い線は $1 \/ 4$ と $3 \/ 4$）。原点から遠いところほど、大きく引きのばされる。])

    #strong[(3)]　ヤコビアンを使う方法では、正方形の上で $|J| = 4 (u^2 + v^2)$ を積分します。
    $ integral_0^1 (integral_0^1 4 (u^2 + v^2) dif u) dif v = 4 integral_0^1 (1 / 3 + v^2) dif v = 4 (1 / 3 + 1 / 3) = 8 / 3 $

    直接積分する方法では、高さ $y$（$0 <= y <= 2$）の横の帯で見ます。左の端は $x = y^2 \/ 4 - 1$、右の端は $x = 1 - y^2 \/ 4$ なので、帯の長さは $2 - y^2 \/ 2$ です。
    $ integral_0^2 (2 - y^2 / 2) dif y = 4 - 8 / 6 = 8 / 3 $
    2つの答えは一致します。
    #kotae[どちらの方法でも $8 \/ 3$。]

    #strong[(4)]　原点からの距離は、2乗する前の絶対値の2乗です。式でも確かめられます。
    $ sqrt(x^2 + y^2) = sqrt((u^2 - v^2)^2 + 4 u^2 v^2) = sqrt((u^2 + v^2)^2) = u^2 + v^2 $
    これに $|J|$ をかけて、正方形の上で積分します。
    $ integral.double_D sqrt(x^2 + y^2) dif A = integral_0^1 (integral_0^1 4 (u^2 + v^2)^2 dif u) dif v $
    $(u^2 + v^2)^2 = u^4 + 2 u^2 v^2 + v^4$ なので、項ごとに積分すると
    $ 4 (1 / 5 + 2 times 1 / 3 times 1 / 3 + 1 / 5) = 4 times 28 / 45 = 112 / 45 $
    です。面積 $8 \/ 3$ で割って、平均を求めます。
    $ 112 / 45 div 8 / 3 = 112 / 45 times 3 / 8 = 14 / 15 $
    #kotae[$14 \/ 15 approx 0.93$。]

    #strong[(5)]　点 $w$ のまわりの小さな矢印 $Delta w$ は、$2 w$ をかけた $2 w Delta w$ に移ります。複素数 $2 w$ をかけることは、長さを $|2 w|$ 倍にし、$2 w$ の偏角だけ回すことです。どの向きの矢印にも、同じ倍率と同じ回転がかかります。

    まず、面積です。2辺が $Delta u$ と $Delta v$ の小さな長方形は、2辺がそれぞれ $|2 w|$ 倍になり、向きが回るだけです。そのため、面積は $|2 w|^2$ 倍になります。$|w|^2 = u^2 + v^2$ なので、$|2 w|^2 = 4 (u^2 + v^2)$ で、(1) の $J$ と一致します。回すだけで裏返さないので、$J$ は正です。

    次に、角です。$u$ が一定の線と $v$ が一定の線は、$u v$ 平面で直角に交わっています。交わる点での2本の線の向きは、どちらも同じ角だけ回されるので、移った先でも直角のままです。原点では $2 w = 0$ なので、この近似では矢印が長さ0になってしまい、同じことは言えません。じっさい、原点では偏角が2倍になるので、直角が $180 degree$ に開き、2つの辺が $x$ 軸の上でまっすぐにつながります。
    #kotae[$2 w$ をかけると、どの向きの矢印も $|2 w|$ 倍に伸びて同じ角だけ回る。だから面積は $|2 w|^2 = 4 (u^2 + v^2)$ 倍で、直角は直角のまま（$w = 0$ を除く）。]
  ]
  #verify(
    limit: [$w = 1$ のそばの小さな正方形 $1 <= u <= 1 + delta$、$0 <= v <= delta$ では、$|J| approx 4$ なので、面積は約 $4 delta^2$ になるはずです。$delta = 0.01$ で積分すると $4.04 times 10^(-4)$ で、$4 delta^2 = 4 times 10^(-4)$ とほぼ等しくなります。],
    number: [(2) で中の2本の線が交わった点で、直角になっているかを、偏微分を使って確かめます。$u = v = 1 \/ 2$ を入れると、$u$ を増やす向きは $(2 u, 2 v) = (1, 1)$、$v$ を増やす向きは $(-2 v, 2 u) = (-1, 1)$ です。内積は $1 times (-1) + 1 times 1 = 0$ で、直交しています。],
    other: [#set par(justify: false);放物線 $y^2 = 4 (1 - x)$ の上では、原点からの距離は $sqrt(x^2 + 4 (1 - x)) = 2 - x$ で、$x <= 1$ なので1以上です。もう一方の放物線も同じです。つまり $D$ は、原点を中心とする半径1の半円板をすっぽりふくみます。面積 $8 \/ 3 approx 2.67$ は、半円板の $pi \/ 2 approx 1.57$ より大きく、合っています。],
  )
  #pitfall[
    #slip([ヤコビアンの2つ目の項の符号をまちがえて、$J = 4 (u^2 - v^2)$ とする。], [$partial x \/ partial v = -2 v$ の負号と、引き算の負号が重なって、正になります。], [正方形の上で積分すると0になり、面積がなくなってしまいます。])
    #slip([(4) で、倍率をかけずに、$u v$ 平面の正方形の上で $u^2 + v^2$ を平均する。], [正方形の同じ面積でも、移った先の広さは場所でちがいます。広く引きのばされるところほど、重く数えなければなりません。], [$2 \/ 3$ となります。これは半径1の半円板での距離の平均と同じ値です。$D$ には、そのほかに距離が1以上の部分もあるので、平均はもっと大きいはずです。])
  ]
  #further[
    どの点のまわりでも「同じ倍率の拡大と、同じ角の回転」になる取りかえは、角の大きさを変えません。複素数の関数が作るこのような取りかえは、第25巻第13節「等角写像」で、流れや静電ポテンシャルの問題を解く道具になります。
  ]
]
