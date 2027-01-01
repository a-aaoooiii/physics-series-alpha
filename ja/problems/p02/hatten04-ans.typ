#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左 4匹の道 r = r₀e^(−θ) と、とちゅうの正方形。右 12匹のときの1匹の道 r = r₀e^(−θ tan 15°)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, n, kk, th1) = {
    let P(k, r, th) = (ox + r * calc.cos(k * 360deg / n + th * 1rad), r * calc.sin(k * 360deg / n + th * 1rad))
    line((ox - R - 0.25, 0), (ox + R + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -R - 0.25), (ox, R + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line(..range(n).map(k => P(k, R, 0)), close: true, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    if n == 4 {
      for th in (0.35, 0.8) {
        line(..range(n).map(k => P(k, R * calc.exp(-th), th)), close: true, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
      }
      for k in range(1, n) {
        curve(th => P(k, R * calc.exp(-th * kk), th), 0, th1, n: 120, stroke: (paint: c.sub, thickness: 0.8pt))
      }
    }
    curve(th => P(0, R * calc.exp(-th * kk), th), 0, th1, n: 240, stroke: (paint: c.blue, thickness: 1.5pt))
    for k in range(n) { circle(P(k, R, 0), radius: if k == 0 { 0.08 } else { 0.055 }, fill: if k == 0 { c.blue } else { c.ink }, stroke: none) }
  }
  panel(0, 4, 1.0, 5.0)
  panel(6.2, 12, calc.tan(15deg), 17.0)
  content((0, -R - 0.42), anchor: "north", lab(size: 8.5pt)[$n = 4$])
  content((6.2, -R - 0.42), anchor: "north", lab(size: 8.5pt)[$n = 12$])
  content((R + 0.02, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$r_0$])
  content((6.2 + R + 0.02, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$r_0$])
})

#solution([4], level: "hatten", title: [4匹の虫の追いかけっこ], aim: [「隣を向いて進む」という規則を複素数の式に直し、速度を、中心に向かう分と中心のまわりを回る分に分けて、道の形と時間を求めること。], fuda: "2-2, 2-6, 2-7, 2-8", back: [第6節のかけ算と回転、第7節の複素数の値をとる関数の微分、第2節の自然対数と指数関数、第8節の小角近似と桁の見積もり])[
  #plan[
    隣の虫の位置は、$z$ を $90 degree$ 回した $ii z$ です。すると「隣へ向かう向き」が $z$ だけで書けて、4匹の問題が1匹の問題になります。

    速度 $dif z \/ upright(d) t$ を2通りに書きます。1つは規則から、もう1つは $z = r ee^(ii theta)$ を微分して。2つを比べると、$r$ と $theta$ の変化の割合が別々に出ます。(3) は、$90 degree$ を $2 pi \/ n$ にかえるだけです。
  ]
  #solve[
    #strong[(1)]　はじめの配置を、原点のまわりに $90 degree$ 回します。正方形は自分自身に重なり、虫が1匹ずつずれるだけです。「反時計回りの隣へ、速さ $v$ で向かう」という規則も、回しても変わりません。動きは、はじめの配置と規則からただ1つに決まるので、そのあとの動き全体も、$90 degree$ 回すと自分自身に重なります。

    つまり、どの時刻でも、$z$ にいる虫の反時計回りの隣は、$z$ を原点のまわりに $90 degree$ 回したところ、$ii z$ にいます。その隣は $ii^2 z = -z$、さらに隣は $-ii z$ です。この4点は、原点を中心とする正方形の頂点です。

    速度を、規則から書きます。$z$ から $ii z$ へ向かう矢印は $ii z - z = (ii - 1) r ee^(ii theta)$ で、長さは $abs(ii - 1) r = sqrt(2) r$ です。長さで割って向きだけにし、速さ $v$ をかけると、速度になります。
    $ (dif z) / (dif t) = v ((ii - 1) r ee^(ii theta)) / (sqrt(2) r) = v / sqrt(2) (-1 + ii) ee^(ii theta) $

    速度を、$z = r ee^(ii theta)$ の微分からも書きます。$ee^(ii theta) = cos theta + ii sin theta$ の実部と虚部を、それぞれ合成関数の微分で微分すると
    $ (dif) / (dif t) ee^(ii theta) = (-sin theta + ii cos theta) (dif theta) / (dif t) = ii ee^(ii theta) (dif theta) / (dif t) $
    です。積の微分と合わせて、次の式になります。
    $ (dif z) / (dif t) = ((dif r) / (dif t) + ii r (dif theta) / (dif t)) ee^(ii theta) $

    2つの式を $ee^(ii theta)$ で割って、実部どうし、虚部どうしを比べます。
    $ (dif r) / (dif t) = - v / sqrt(2), quad r (dif theta) / (dif t) = v / sqrt(2) $
    虫の速度は、いつも、中心へ向かう分と、中心のまわりを回る分が、同じ大きさ $v \/ sqrt(2)$ です。

    $r$ は一定の割合で減ります。はじめの $r_0$ は、正方形の対角線の半分で $b \/ sqrt(2)$ なので
    $ r = b / sqrt(2) - v / sqrt(2) t = (b - v t) / sqrt(2) $
    です。$r = 0$ になる時刻は $b \/ v$ で、そのとき4匹は中心で出会います。虫は一定の速さ $v$ で動くので、道のりは $v times b \/ v = b$ です。曲がった道なのに、長さは、はじめの1辺とちょうど同じです。

    #kotae[$90 degree$ 回しても配置も規則も変わらないので、いつも正方形。$dif r \/ upright(d) t = -v \/ sqrt(2)$、$dif theta \/ upright(d) t = v \/ (sqrt(2) r)$。\ 出会うまでの時間は $b \/ v$、道のりは $b$。]

    #strong[(2)]　時刻を消して、$r$ と $theta$ を直接結びます。$ln r$ を時刻で微分すると、合成関数の微分から
    $ (dif) / (dif t) ln r = 1 / r (dif r) / (dif t) = - v / (sqrt(2) r) = - (dif theta) / (dif t) $
    です。$ln r + theta$ の導関数が0なので、$ln r + theta$ は変わりません。$t = 0$ では $r = r_0 = b \/ sqrt(2)$、$theta = 0$ なので
    $ ln r + theta = ln r_0 quad "より" quad r = r_0 ee^(-theta) $
    です。角が同じだけ進むごとに、$r$ は同じ割合で縮みます。道は、中心に巻きつくらせんになります（図2の左）。4分の1周で $ee^(-pi \/ 2) approx 0.21$ 倍、1周で $ee^(-2 pi) approx 0.0019$ 倍です。

    #zu([2], fig2, [虫がたどる道。左：4匹の場合。青が1匹の道、灰色がほかの3匹の道。点線は、途中の2つの時刻の正方形。右：12匹の場合の、1匹の道。縮み方がゆっくりになる（1周で 0.19 倍）。])

    $theta$ について解くと $theta = ln (r_0 \/ r)$ です。出会う時刻に近づくと $r$ は0に近づき、$r_0 \/ r$ は限りなく大きくなるので、$theta$ も限りなく大きくなります。だから、回る回数 $theta \/ (2 pi)$ も限りなく増えます。時間は $b \/ v$ で有限なのに、回る回数には限りがありません。

    ただし、増え方は自然対数なので、とてもゆっくりです。$b = 1$~m なら $r_0 = 1 \/ sqrt(2)$~m なので、$r = 10^(-10)$~m になるまでに
    $ theta = ln (10^10 / sqrt(2)) = 10 ln 10 - 1 / 2 ln 2 = 23.0 - 0.345 approx 22.7 $
    だけ回ります。$2 pi approx 6.28$ で割ると、およそ 3.6 周です。原子の大きさまで縮んでも、4周もしていません。

    #kotae[$r = (b \/ sqrt(2)) ee^(-theta)$（図2の左）。$theta = ln (r_0 \/ r)$ は、$r -> 0$ で限りなく大きくなる。原子の大きさになるまでは、およそ 3.6 周。]

    #strong[(3)]　(1) と同じ理由で、反時計回りの隣は、$z$ を角 $2 pi \/ n$ だけ回した $z ee^(2 pi ii \/ n)$ にいます。隣へ向かう矢印は $z (ee^(2 pi ii \/ n) - 1)$ です。かっこの中から $ee^(pi ii \/ n)$ をくくり出すと、$sin$ の式 $ee^(ii beta) - ee^(-ii beta) = 2 ii sin beta$ が使えます。
    $ ee^(2 pi ii \/ n) - 1 = ee^(pi ii \/ n) (ee^(pi ii \/ n) - ee^(-pi ii \/ n)) = 2 sin pi / n dot ii ee^(pi ii \/ n) $
    $n >= 2$ では $sin (pi \/ n) > 0$ なので、長さは $2 r sin (pi \/ n)$ です。長さで割ると、向きだけが残ります。
    $ (dif z) / (dif t) = v ii ee^(pi ii \/ n) ee^(ii theta) = v (- sin pi / n + ii cos pi / n) ee^(ii theta) $

    (1) と同じように、実部と虚部を比べます。
    $ (dif r) / (dif t) = - v sin pi / n, quad r (dif theta) / (dif t) = v cos pi / n $
    1つ目の式から、$r$ は一定の割合で減り、出会うまでの時間は
    $ T = r_0 / (v sin (pi \/ n)) $
    です。道の式を求めるため、(2) と同じく $ln r$ を微分します。$n >= 3$ では $cos (pi \/ n) != 0$ で
    $ (dif) / (dif t) ln r = - (v sin (pi \/ n)) / r = - tan pi / n dot (dif theta) / (dif t) quad "より" quad r = r_0 ee^(-theta tan (pi \/ n)) $
    です。$n = 4$ を入れると、$tan (pi \/ 4) = 1$、$T = sqrt(2) r_0 \/ v = b \/ v$ で、(1)(2) に戻ります。

    $n$ が大きいとき、$pi \/ n$ は小さな角なので、$sin (pi \/ n)$ も $tan (pi \/ n)$ も、およそ $pi \/ n$ です。出会うまでの時間は
    $ T approx (n r_0) / (pi v) $
    で、$n$ に比例して長くなります。1周（$theta$ が $2 pi$ 増える）で $r$ は $ee^(-2 pi tan (pi \/ n)) approx 1 - 2 pi^2 \/ n$ 倍になるので、縮む割合は、およそ $2 pi^2 \/ n$ です（$n$ が 20 よりずっと大きいとき）。$n = 1000$ なら、1周で2%しか縮みません。隣がほとんど横にいるので、虫はほぼ円に沿って進み、道は円に近づきます。図2の右の $n = 12$ では、まだ1周で 0.19 倍に縮みます。

    $n = 2$ では、$sin (pi \/ 2) = 1$、$cos (pi \/ 2) = 0$ です。$dif theta \/ upright(d) t = 0$ なので、虫は回らずに、まっすぐ中心へ進みます。$tan (pi \/ 2)$ が決まらないので道の式は使えませんが、動きははっきりしていて、2匹は時刻 $r_0 \/ v$ に正面から出会います。

    #kotae[$T = r_0 \/ (v sin (pi \/ n))$、$r = r_0 ee^(-theta tan (pi \/ n))$（$n >= 3$）。$n$ が大きいとき、$T approx n r_0 \/ (pi v)$、1周で縮む割合はおよそ $2 pi^2 \/ n$。$n = 2$ では、まっすぐ進んで $r_0 \/ v$ で出会う。]
  ]
  #verify(
    unit: [$dif theta \/ upright(d) t = v \/ (sqrt(2) r)$ の単位は (m/s) $div$ m $=$ 1/s で、角（単位のない数）を時間で割ったものになっています。$r_0 \/ v$ と $b \/ v$ の単位は s です。],
    limit: [$n = 2$ では、2匹が $2 r_0$ の距離から向かい合って、どちらも速さ $v$ で近づくので、出会うまでの時間は $r_0 \/ v$ のはずです。$T$ の式に $n = 2$ を入れた値と一致します。],
    number: [正方形の場合、隣の虫は、自分と隣を結ぶ線に直角な向きに動くので、隣との距離を変えません。距離は、自分が進む分だけ、1 s に $v$ ずつ縮みます。はじめの距離は $b$ なので、時間は $b \/ v$ で、(1) の答えと合います。],
  )
  #pitfall[
    - 「中心のまわりを回る分」を $dif theta \/ upright(d) t = v \/ sqrt(2)$ とする誤り：正しくは $r (dif theta \/ upright(d) t) = v \/ sqrt(2)$ です。誤った式では、左辺が 1/s、右辺が m/s で、単位がそろいません。回る角の合計も $(v \/ sqrt(2)) times (b \/ v) = b \/ sqrt(2)$ と、長さになってしまうことで気づけます。
    - (3) で、出会うまでの時間を（隣との距離）$div v$ とする誤り：正方形では正しいのに、ほかの $n$ では合いません。$n = 12$ なら $2 r_0 sin 15 degree \/ v approx 0.52 r_0 \/ v$ となり、正しい $3.9 r_0 \/ v$ より、ずっと短くなります。中心までの距離 $r_0$ を速さ $v$ でまっすぐ進むだけでも $r_0 \/ v$ かかることと比べると、短すぎると気づけます。
    - 「回る回数が限りないなら、出会うまでの時間も限りない」とする誤り：1周にかかる時間は、$r$ と同じ割合で短くなっていきます。限りない数の時間の和が有限になるのは、公比が1より小さい等比級数と同じです。$r$ が一定の割合で減る式に戻ると、時間は有限だと気づけます。
  ]
  #further[
    この問題では、速度を、中心からの距離が変わる分 $dif r \/ upright(d) t$ と、中心のまわりを回る分 $r (dif theta \/ upright(d) t)$ に分けました。もう1回微分して加速度も同じように分けると、惑星の運動を調べる道具になります（第6巻第4節「極座標の運動方程式」）。
  ]
]
