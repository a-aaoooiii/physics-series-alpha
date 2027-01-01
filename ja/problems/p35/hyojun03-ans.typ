#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：粒子の集まり。長さは L、運動量は p_m を1とする。輪の上では、高さ u = |p|/p_m の粒子は Q = z u だけ進む（z = p_m t/(mL)）
// 帯 |Q − z u + 2k| ≤ 1/2 を、a ≤ Q ≤ b の範囲で切りとった多角形の並び
#let clip-side(pts, keep, cut) = {
  let out = ()
  for i in range(pts.len()) {
    let p = pts.at(i)
    let q = pts.at(calc.rem(i + 1, pts.len()))
    if keep(p) { out.push(p) }
    if keep(p) != keep(q) {
      let s = (cut - p.at(0)) / (q.at(0) - p.at(0))
      out.push((cut, p.at(1) + s * (q.at(1) - p.at(1))))
    }
  }
  out
}
#let bands(z, a, b) = {
  let res = ()
  for k in range(-1, calc.ceil(z / 2) + 2) {
    let p = ((-0.5 - 2 * k, 0), (0.5 - 2 * k, 0), (z + 0.5 - 2 * k, 1), (z - 0.5 - 2 * k, 1))
    p = clip-side(p, v => v.at(0) >= a, a)
    if p.len() > 2 { p = clip-side(p, v => v.at(0) <= b, b) }
    if p.len() > 2 { res.push(p) }
  }
  res
}
#let fig-stripes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sq = 2.0
  let sp = 1.55
  let dash = (paint: c.blue, thickness: 1.0pt, dash: "dashed")
  // (a) 輪の座標
  let ox = 0
  for p in bands(2, -1, 1) { line(..p.map(v => (ox + v.at(0) * sq, v.at(1) * sp)), close: true, fill: c.orange-l, stroke: 0.7pt + c.orange) }
  rect((ox - sq, 0), (ox + sq, sp), stroke: st)
  rect((ox - 0.5 * sq, 0), (ox + 0.5 * sq, sp), stroke: dash)
  line((ox - sq - 0.15, 0), (ox + sq + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + sq + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Q$])
  content((ox - sq - 0.1, sp), anchor: "east", lab(size: 8pt, fill: c.sub)[$p_upright(m)$])
  for (x, t) in ((-1, $-L$), (-0.5, $-L \/ 2$), (0, $0$), (0.5, $L \/ 2$), (1, $L$)) { content((ox + x * sq, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  content((ox, sp + 0.42), anchor: "south", lab(size: 8.5pt)[(a) 輪の座標、$z = 2$])
  // (b)(c) もとの座標
  let panel(ox, z, name) = {
    for p in bands(z, 0, 1) { line(..p.map(v => (ox + v.at(0) * sq, v.at(1) * sp)), close: true, fill: c.orange-l, stroke: 0.5pt + c.orange) }
    for p in bands(z, -1, 0) { line(..p.map(v => (ox - v.at(0) * sq, -v.at(1) * sp)), close: true, fill: c.orange-l, stroke: 0.5pt + c.orange) }
    rect((ox, -sp), (ox + sq, sp), stroke: st)
    rect((ox, -sp), (ox + 0.5 * sq, sp), stroke: dash)
    line((ox, 0), (ox + sq + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + sq + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
    content((ox - 0.1, sp), anchor: "east", lab(size: 8pt, fill: c.sub)[$p_upright(m)$])
    content((ox - 0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
    content((ox - 0.1, -sp), anchor: "east", lab(size: 8pt, fill: c.sub)[$-p_upright(m)$])
    content((ox + 0.5 * sq, -sp - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$L \/ 2$])
    content((ox + sq, -sp - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
    content((ox + 0.5 * sq, sp + 0.42), anchor: "south", lab(size: 8.5pt, name))
  }
  panel(3.95, 2, [(b) もとの座標、$z = 2$])
  panel(7.65, 12, [(c) もとの座標、$z = 12$])
})

#solution([3], level: "hyojun", title: [体積は変わらないのに、なぜ広がるのか], aim: [相空間の体積が変わらないこと（リウヴィルの定理）と、エントロピーが増えることが、どうして両立するのかを、しまの模様を自分で描いて納得すること。], fuda: "35-2, 35-3, 35-4", back: [第2節の等重率の原理、第3節の相空間とリウヴィルの定理、第4節のボルツマンのエントロピー])[
  #plan[
    壁での折り返しをそのまま追うと、場合分けが増えていきます。輪に開くと、どの粒子も「一定の速さで進むだけ」になり、集まりは横にずれるだけです。

    左半分にいるかどうかは、輪の上の2つの弧の重なりで決まります。(3) と (4) では、しまの1本ずつを区別するか、ならして見るかで、数える状態が変わることに注目します。
  ]
  #solve[
    #strong[(1)]　時刻0に、右へ進む粒子は $0 <= Q <= L \/ 2$、左へ進む粒子は $-L \/ 2 <= Q <= 0$ にいます。合わせると、集まりは $-L \/ 2 <= Q <= L \/ 2$、$0 <= abs(p) <= p_upright(m)$ の長方形です（図1(a) の破線）。

    $p > 0$ なら $q$ が増え、$p < 0$ なら $q$ が減るので、どちらも $Q$ は増えます。右の端に着いた粒子は $Q = L$ で向きを変えますが、向きを変えたあとの座標は $Q = -L$ で、輪の上では同じ点です。左の端では、向きを変える前もあとも $Q = 0$ です。だから、どの粒子も輪の上を速さ $abs(p) \/ m$ で進み続けます。

    時刻 $t$ には、高さ $abs(p)$ の粒子が $abs(p) t \/ m$ だけ右へずれます。$p_upright(m) t \/ m = 2 L$ では、いちばん下は動かず、いちばん上は1周してもとの場所にもどります。集まりは傾いた帯になり、$Q = L$ をこえた部分は左の端から入ってきます（図1(a)）。もとの座標には、$Q > 0$ の部分を上半分（$p > 0$）に、$Q < 0$ の部分を裏返して下半分に移します（図1(b)）。

    どの高さでも、粒子がいる幅は $L$ のままです。面積は $L times p_upright(m)$ で、時刻0の $(L \/ 2) times 2 p_upright(m)$ と同じです。
    #kotae[図1(a)(b)。どの高さでも横にずれるだけなので、面積は $L p_upright(m)$ のまま。]

    #zu([1], fig-stripes, [粒子の集まり（橙）。破線は時刻0の長方形。(a) 輪の座標では、上ほど大きく右へずれた帯になる。(b) もとの座標に折りたたんだもの。(c) 時間がたつと、しまが細かくなって箱の全体に広がる。橙の面積は、どれも同じ。])

    #strong[(2)]　高さ $abs(p)$ の粒子の集まりは、輪の上の長さ $L$ の弧で、中心が $w L$ だけずれています。ここで $w = abs(p) t \/ (m L)$ です。箱の左半分は、輪の上では $-L \/ 2 <= Q <= L \/ 2$ で、これも長さ $L$ の弧です。

    2つの弧の重なりは、$0 <= w <= 1$ で $L (1 - w)$、$1 <= w <= 2$ で $L (w - 1)$ です。このあとは、輪を1周するたびに同じことをくり返します。重なりを $L$ で割った、左半分にいる割合を $g(w)$ と書くと、$g$ は1と0のあいだを直線で行き来します。

    粒子は、$abs(p)$ について0から $p_upright(m)$ まで一様に散らばっています。$w$ についても、0から $z$ まで一様です。そこで、左半分にいる割合は、$g(w)$ をこの範囲で平均したものです。
    $ f(z) = 1 / z integral_0^z g(w) dif w $
    $z <= 1$ では $g(w) = 1 - w$ なので、積分は $z - z^2 \/ 2$ で、$f(z) = 1 - z \/ 2$ です。割合は、時間とともに減っていきます。

    次に、$g(w) - 1 \/ 2$ を積分します。$k$ を0以上の整数として、$k <= w <= k + 1$ では、$g - 1 \/ 2$ は $1 \/ 2$ から $-1 \/ 2$ へ、またはその逆へ、直線で変わります。この区間の積分は、前半と後半が打ち消し合って0です。だから、$z$ が整数なら $f(z) = 1 \/ 2$ です。

    $z$ が整数でないときは、$z$ をこえない最大の整数を $k$、残りを $y = z - k$ とします。残った積分の大きさは
    $ abs(integral_0^y (1 / 2 - w) dif w) = (y (1 - y)) / 2 <= 1 / 8 $
    です（$y = 1 \/ 2$ で最大）。これを $z$ で割って、$abs(f(z) - 1 \/ 2) <= 1 \/ (8 z)$ です。
    #kotae[$0 <= z <= 1$ で $f(z) = 1 - z \/ 2$。$z$ が整数なら $1 \/ 2$、そのあいだのずれは $1 \/ (8 z)$ 以下。]

    #strong[(3)]　$q$ を決めて $p$ を増やしていくと、$abs(p) t \/ m$ が輪の1周 $2 L$ だけ増えるごとに、同じ模様がもどります。だから、しまの間隔 $Delta p$ は
    $ (Delta p) t / m = 2 L, quad Delta p = (2 m L) / t $
    です。1周のうち、粒子がいる弧の長さは $L$ なので、間隔のうち半分が埋まっています。時間がたつほど $Delta p$ は小さくなり、しまは細かくなります（図1(c)）。

    $Delta p = 0.01 p_upright(m)$ となるのは
    $ t = (2 m L) / (0.01 p_upright(m)) = (200 L) / (p_upright(m) \/ m) = (200 times 0.10) / 400 "s" = 0.050 "s" $
    のときです。このとき $z = 200$ で、左半分にいる割合の $1 \/ 2$ からのずれは、$1 \/ 1600$ 以下です。

    しまより粗い区画で見ると、どの区画も同じように半分だけ埋まり、しまは見えません。見分けられるのは、「$0 <= q <= L$、$abs(p) <= p_upright(m)$ のどこかに一様にいる」ことだけです。この領域の面積は $2 L p_upright(m)$ で、時刻0の2倍です。粒子1つの状態数が2倍と数えられるので、$N$ 個では $2^N$ 倍で、エントロピーは $k_upright(B) ln 2^N = N k_upright(B) ln 2$ 増えます。
    #kotae[間隔は $2 m L \/ t$、1%になるのは0.050 s。粗く数えると状態数は $2^N$ 倍、エントロピーは $N k_upright(B) ln 2$ 増える。]

    #strong[(4)]　運動量をぴったり逆にすると、どの粒子も来た道を同じ速さでもどります。さらに時間 $t$ がたつと、全部の粒子が左半分に集まり、時刻0と同じ長方形になります。

    #strong[細かく見る]と、集まりの面積はいつも $L p_upright(m)$ です。しまの1本1本まで区別する人にとっては、状態数は増えておらず、だからこそ、もとにもどせます。リウヴィルの定理が言うのは、このことです。

    #strong[粗く見る]と、時刻 $t$ の巨視状態は「箱の全体に散らばった気体」です。この巨視状態に対応する微視状態は、$2^N$ 倍あります。逆向きにして左へもどるのは、そのうちのしまの上にある $2^(-N)$ 倍の、特別な微視状態だけです。同じ巨視状態から別の微視状態を選んで逆向きにしても、左には集まりません。

    エントロピーは、巨視状態に対応する微視状態の数の対数でした。測って見分けられるのは粗い巨視状態なので、エントロピーは増えたと言ってよいのです。もどすには、しまの間隔（(3) の例では $p_upright(m)$ の1%）より細かく、全部の粒子の運動量をそろえて逆にする必要があります。
    #kotae[さらに時間 $t$ がたつと、全部が左半分にもどる。それでも、見分けられる巨視状態に対応する微視状態は $2^N$ 倍に増えていて、もどるのはそのうちの $2^(-N)$ 倍だけなので、エントロピーは増えたと言ってよい。]
  ]
  #verify(
    unit: [$z = p_upright(m) t \/ (m L)$ は、進んだ距離を箱の長さで割ったもので、単位がありません。$m L \/ t$ は kg·m/s で、運動量の単位です。],
    limit: [$z -> 0$ で $f -> 1$（はじめは全部が左）、$z -> infinity$ で $f -> 1 \/ 2$（左右に半分ずつ）です。エントロピーの増え方 $N k_upright(B) ln 2$ は、体積が2倍になる真空への膨張と同じです。],
    number: [$z = 1.5$ を直接計算します。$g$ の積分は、$0$ から1までが $1 \/ 2$、1から1.5までが $0.5^2 \/ 2 = 0.125$ で、$f = 0.625 \/ 1.5 approx 0.42$ です。$1 \/ 2$ からのずれ約0.083は、上限 $1 \/ (8 times 1.5) approx 0.083$ とちょうど同じです。],
  )
  #pitfall[
    #slip([$f(z) = 1 - z \/ 2$ を、$z$ が1をこえても使う], [右の端で折り返した粒子が、左半分にもどってくるのを忘れています。], [$z = 2$ で割合が0、$z = 3$ で $-1 \/ 2$ と負になります。割合が負になるのはおかしい、と気づけます。])
    #slip([箱の全体に広がったので、集まりの面積も2倍になったとする], [広がったのは、しまのある範囲です。しまのあいだには、粒子のいないところが半分残っています。], [図1のどの高さで横に切っても、橙の幅は合わせて $L$（(b) では上下を合わせて $L$）です。])
  ]
  #further[
    粒子どうしがぶつからないので、$abs(p)$ の散らばり方は、いつまでも時刻0のままです。その意味で、これは本当の平衡ではなく、広がったのは位置だけです。ぶつかり合いがあると運動量の散らばり方も変わり、最後は決まった形に落ち着きます（第36巻第7節「気体分子運動論」）。
  ]
]
