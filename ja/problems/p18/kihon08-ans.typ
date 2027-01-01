#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：正しい図。左（スケッチ (b)）は z によらない場 φ − φ0 = α(x² − y²)。線は x² − y² = k、流線は xy = 一定
//      右（スケッチ (c)）は軸対称な場 φ − φ0 = α(x² + y² − 2z²) の x-z 断面。線は x² − 2z² = k、流線は x² z = 一定。どちらも α > 0
#let k08-clip(g, t0, t1, L, st, n: 160) = {
  // 枠 |x|, |y| <= L の中だけを折れ線で描く
  let seg = ()
  for i in range(n + 1) {
    let p = g(t0 + (t1 - t0) * i / n)
    if calc.abs(p.at(0)) <= L and calc.abs(p.at(1)) <= L { seg.push(p) }
  }
  if seg.len() > 1 { cetz.draw.line(..seg, stroke: st) }
}
#let k08-arrow(p, d) = {
  let n = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  arr((p.at(0) - 0.09 * d.at(0) / n, p.at(1) - 0.09 * d.at(1) / n), (p.at(0) + 0.09 * d.at(0) / n, p.at(1) + 0.09 * d.at(1) / n), color: c.orange, w: 0.9pt, s: 0.45)
}
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.75
  let eq = (paint: c.blue, thickness: 0.8pt, dash: "dashed")
  let zero = (paint: c.blue, thickness: 1.5pt)
  let fl = (paint: c.orange, thickness: 0.8pt)
  let panel(ox, m, power, xl, yl) = group({
    translate((ox, 0))
    // φ − φ0 ∝ x² − m y²（m = 1 か 2）
    let r = calc.sqrt(m)
    for sg in (1, -1) {
      line((-calc.min(L, L * r), -sg * calc.min(L, L * r) / r), (calc.min(L, L * r), sg * calc.min(L, L * r) / r), stroke: zero)
      for k in (0.45, 1.5) {
        k08-clip(y => (sg * calc.sqrt(k + m * y * y), y), -L, L, L, eq)
        k08-clip(x => (x, sg * calc.sqrt((k + x * x) / m)), -L, L, L, eq)
      }
    }
    // 流線 |x|^power |y| = h
    for h in (0.22, 0.9) {
      for sx in (1, -1) {
        for sy in (1, -1) {
          k08-clip(x => (sx * x, sy * h / calc.pow(x, power)), 0.12, L, L, fl, n: 240)
          let x0 = calc.pow(h * power / r, 1 / (power + 1))
          let y0 = h / calc.pow(x0, power)
          k08-arrow((sx * x0, sy * y0), (-sx * x0, sy * power * y0))
        }
      }
    }
    for sg in (1, -1) {
      line((sg * L, 0), (0, 0), stroke: fl)
      line((0, 0), (0, sg * L), stroke: fl)
      k08-arrow((sg * 1.05, 0), (-sg, 0))
      k08-arrow((0, sg * 1.05), (0, sg))
    }
    circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
    content((L + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((0, L + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  })
  panel(0, 1, 1, [$x$], [$y$])
  panel(5.6, 2, 2, [$x$], [$z$])
  content((0, -2.15), lab[スケッチ (b) の正しい図：$90 degree$])
  content((5.6, -2.15), lab[スケッチ (c) の正しい図：$54.7 degree$])
  // 凡例
  let gx = 8.6
  for (y, s, t) in ((0.7, zero, [$phi = phi_0$]), (0.15, eq, [ほかの等ポテンシャル線]), (-0.4, fl, [電場の流線])) {
    line((gx, y), (gx + 0.6, y), stroke: s)
    content((gx + 0.7, y), anchor: "west", lab(size: 8pt, t))
  }
})

#solution([8], level: "kihon", title: [等ポテンシャル線の図を疑う], aim: [ラプラス方程式を、等ポテンシャル線の形へのしばりとして読み、描いた図がありうるかを自分で確かめられるようにすること。], fuda: "18-6", back: [第6節の極大も極小もないことと、つり合いの点のまわりのポテンシャル])[
  #plan[(1) は、いちばん外の面で囲まれた領域に注目します。中に電荷がなく、境界の値がどこでも同じなら、解はすぐに1つ見つかります。(2)(3) は、2次の式をラプラス方程式 $nabla^2 phi = 0$ に入れて、係数のあいだの関係を求めます。$phi = phi_0$ の線の傾きは、その関係で決まってしまいます。]
  #solve[
    #strong[(1)]　10 V の面で囲まれた領域を考えます。中に電荷はないので、ポテンシャルはラプラス方程式を満たします。境界の上の値は、どこでも 10 V です。「中のどこでも 10 V」は、この2つの条件を満たします。境界の値を決めると解はただ1つなので、これが答えです。

    つまり、10 V の面の中は、どこでも 10 V でなければなりません。中に 20 V や 30 V の面があることと合いません。電荷のない領域ではポテンシャルに極大がないので、内側ほど高い「山」は作れない、と言っても同じです。
    #kotae[10 V の面の中に電荷がなければ、中はどこでも 10 V になるので、20 V や 30 V の面はありえない。]

    #strong[(2)]　$phi$ は $z$ によらないので、$nabla^2 phi = 2 alpha + 2 beta$ です。電荷がなければ0なので、$beta = -alpha$ です。すると
    $ phi - phi_0 approx alpha (x^2 - y^2) = alpha (x - y) (x + y) $
    で、$phi = phi_0$ になるのは $y = x$ と $y = -x$ の2本の直線の上です。傾きは $1$ と $-1$ なので、いつも直角に交わります。

    図を描きます。$alpha > 0$ なので、$x$ 軸の側で $phi$ が $phi_0$ より高く、$y$ 軸の側で低くなります。ほかの等ポテンシャル線は、$x^2 - y^2$ が一定の双曲線です。

    電場は $-nabla phi$ なので、成分は $(-2 alpha x, 2 alpha y)$ です。$x$ 軸の側から O に向かって入り、曲がって、$y$ 軸の側へ出ていきます。流線は、等ポテンシャル線とどこでも直角に交わるように描きます（図2の左）。
    #kotae[$90 degree$（$beta = -alpha$ だから、線は $y = plus.minus x$）。図は図2の左。]

    #zu([2], fig-k08a, [正しい図（$alpha > 0$）。左は、$z$ によらない場（スケッチ (b)）。右は、軸対称な場の、$z$ 軸を含む断面（スケッチ (c)）で、$54.7 degree$ は $z$ 軸からの角。])

    #strong[(3)]　$x$、$y$、$z$ の3つの向きの2階微分を足すと、$nabla^2 phi = 2 alpha + 2 alpha + 2 gamma$ です。0とおくと $gamma = -2 alpha$ なので
    $ phi - phi_0 approx alpha (x^2 + y^2 - 2 z^2) $
    です。$phi = phi_0$ の面の上では、$x^2 + y^2 = 2 z^2$ が成り立ちます。$z$ 軸からの角を $theta$ とすると
    $ tan^2 theta = (x^2 + y^2) / z^2 = 2 $
    なので、$tan theta = sqrt(2)$、$theta approx 54.7 degree$ です。断面は図2の右です。

    次に、直線に並んだ3つの電荷のポテンシャルの、角の部分 $3 cos^2 theta - 1$ に注目します。これに $r^2$ をかけ、$z = r cos theta$ と $r^2 = x^2 + y^2 + z^2$ を使うと
    $ r^2 (3 cos^2 theta - 1) = 3 z^2 - (x^2 + y^2 + z^2) = 2 z^2 - x^2 - y^2 $
    です。O のまわりのポテンシャルは、角の部分だけを見ると、同じ $3 cos^2 theta - 1$ に比例しています。
    $ phi - phi_0 approx -alpha r^2 (3 cos^2 theta - 1) $
    距離による変わり方は $r^2$ と $1 \/ r^3$ で違いますが、0になる向きを決めるのは、同じ $3 cos^2 theta - 1$ です。だから、同じ角になります。
    #kotae[$z$ 軸から約 $54.7 degree$（$gamma = -2 alpha$ だから、$tan^2 theta = 2$）。\ どちらの角の部分も $3 cos^2 theta - 1$ で、$cos^2 theta = 1 \/ 3$ の向きに0になる。]
  ]
  #verify(
    number: [スケッチ (b) のとおり、線が $x$ 軸から $plus.minus 30 degree$ なら、$phi - phi_0$ は $x^2 - 3 y^2$ に比例します。$nabla^2$ をとると $2 - 6 = -4$ で0になりません。スケッチ (c) の $x^2 + y^2 - z^2$ でも $2 + 2 - 2 = 2$ です。どちらも、O のまわりに電荷が広がっていないと作れません。],
    other: [等しい電荷を $z$ 軸の上の2点に置くと、まん中の点で電場は0です。そのまわりのポテンシャルは、一定の値に $2 z^2 - x^2 - y^2$ の正の定数倍を足した形で、(3) の形になっています（$alpha$ は負）。],
  )
  #pitfall[
    #slip([(c) も (b) と同じように直角に交わるとして、$45 degree$ を正しいとする], [$z$ によらない場では、曲がり方のつり合う相手は1つの向きだけです。軸対称な場では、$x$ と $y$ の2つの向きの分を、$z$ の向き1つで打ち消すので、$z^2$ の係数は2倍になります。], [$gamma = -alpha$ とすると、$nabla^2 phi = 2 alpha + 2 alpha - 2 alpha = 2 alpha$ で、0になりません。])
    #slip([平面で切った図で線が閉じていれば、いつでもありえないとする], [小問 (1) で使ったのは、閉じた#strong[面]が領域を囲むことです。1枚の平面の上で線が閉じているだけでは、領域は囲まれていません。], [小問 (3) の場を平面 $z = 0$ で切ると、$phi - phi_0 = alpha (x^2 + y^2)$ で、等ポテンシャル線は入れ子の円です。電荷がなくても、こう見えます。])
  ]
  #further[2次の項がすべて0の点では、3次の項が形を決めます。$z$ によらない場では、たとえば $x^3 - 3 x y^2$ がラプラス方程式を満たし、$phi = phi_0$ の線は $x = 0$ と $x = plus.minus sqrt(3) y$ の3本が、$60 degree$ ずつの間隔で交わります。$60 degree$ で交わるなら、線は2本ではなく3本です。]
]
