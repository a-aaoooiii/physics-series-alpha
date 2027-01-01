#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左 |ψ̃(k)|²（アの山の高さを1）、右 |ψ|²（灰色の破線が t = 0、青が t = 3t₀、t₀ = 2mσ²/ℏ）。k₀σ = 3、x₀ = 3σ。
// t = 3t₀ での標準偏差：ア・ウ・エ・オ √10 σ = 3.16σ、イ 2σ√(1 + (3/4)²) = 2.5σ。中心の動き ℏk₀t/m = 6k₀σ² = 18σ
#let fig-k10b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (kx, xx, hy) = (0.4, 0.125, 0.72)
  let ox2 = 7.4
  let dy = 1.32
  let gs(u, s) = calc.exp(-u * u / (2 * s * s))
  let s10 = calc.sqrt(10)
  let rows = (
    ([ア], k => gs(k, 0.5), x => gs(x, 1), x => gs(x, s10) / s10),
    ([イ], k => 2 * gs(k, 0.25), x => gs(x, 2) / 2, x => gs(x, 2.5) / 2.5),
    ([ウ], k => gs(k - 3, 0.5), x => gs(x, 1), x => gs(x - 18, s10) / s10),
    ([エ], k => (gs(k - 3, 0.5) + gs(k + 3, 0.5)) / 2, x => 2 * gs(x, 1) * calc.pow(calc.cos(3 * x), 2), x => (gs(x - 18, s10) + gs(x + 18, s10)) / 2 / s10),
    ([オ], k => gs(k, 0.5), x => gs(x - 3, 1), x => gs(x - 3, s10) / s10),
  )
  for (i, r) in rows.enumerate() {
    let y0 = -i * dy - (if i > 0 { 0.55 } else { 0 }) - (if i > 2 { 0.55 } else { 0 })
    let (nm, fk, f0, ft) = r
    content((-5 * kx - 0.15, y0 + 0.35), anchor: "east", lab(size: 9pt, nm))
    line((-5 * kx, y0), (5.3 * kx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox2 - 28 * xx, y0), (ox2 + 29 * xx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    for v in (-3, 0, 3) { line((v * kx, y0), (v * kx, y0 - 0.06), stroke: st) }
    line((ox2, y0), (ox2, y0 - 0.06), stroke: st)
    curve(k => (k * kx, y0 + fk(k) * hy), -5, 5, n: 200, stroke: 1.2pt + c.orange)
    curve(x => (ox2 + x * xx, y0 + f0(x) * hy), -8, 9, n: 300, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    curve(x => (ox2 + x * xx, y0 + ft(x) * hy * 1.0), -28, 28, n: 200, stroke: 1.3pt + c.blue)
    content((5.4 * kx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k$])
    content((ox2 + 29.4 * xx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    if i == 4 {
      for (v, t) in ((-3, [$-k_0$]), (0, [0]), (3, [$k_0$])) { content((v * kx, y0 - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
      content((ox2, y0 - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
    }
  }
  content((0, 1.05), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$abs(tilde(psi)(k))^2$])
  content((ox2, 1.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$abs(psi)^2$（破線：初め、青：あと）])
})

#solution([10], level: "kihon", title: [波束の絵と、運動量の分布を組にする], aim: [波動関数の幅・位相・重ね合わせ・位置が、運動量の分布のどこに現れるかを見分け、分布から、そのあとの動きを予想すること。], fuda: "38-10, 10-6", back: [第10節の運動量表示と波束の広がり、第10巻第6節のフーリエ変換の性質])[
  #plan[アの変換がわかっているので、ほかの4つは、規則を1つずつ当てはめるだけです。力がないので、運動量の分布はずっと変わりません。だから、(1) の分布を「いろいろな速さの粒子が、どんな割合で含まれているか」と読めば、(3) の動きが予想できます。]
  #solve[
    #strong[(1)]　アは $abs(tilde(psi)_"ア")^2 = sqrt(8 pi) sigma ee^(-2 sigma^2 k^2)$ です。$ee^(-k^2 \/ (2 s^2))$ の形とくらべると、標準偏差は $s = 1 \/ (2 sigma)$ です。

    イは、$sigma$ を $2 sigma$ にかえます。高さは2倍、標準偏差は半分の $1 \/ (4 sigma)$ です。位置の幅が広いほど、運動量の幅は狭くなります。

    ウは、アの分布を $k_0$ だけ右へずらしたものです。オの変換には $ee^(-ii k x_0)$ がかかりますが、絶対値が1なので、分布はアと同じです。

    エは、$sqrt(2) cos k_0 x = (ee^(ii k_0 x) + ee^(-ii k_0 x)) \/ sqrt(2)$ と分けると、変換は次のようになります。
    $ tilde(psi)_"エ" (k) = 1 / sqrt(2) [tilde(psi)_"ア" (k - k_0) + tilde(psi)_"ア" (k + k_0)] $
    2つの山は $2 k_0$ 離れていて、幅 $1 \/ (2 sigma)$ よりずっと遠いので、ほとんど重なりません。2乗しても、かけ合わせた項は無視できて、高さが半分の山が2つ並びます（図2の左の列）。

    #zu([2], fig-k10b, [左：運動量の分布。右：確率密度。破線が初め、青が $t = 3 t_0$（$t_0 = 2 m sigma^2 \/ ℏ$）のとき（$k_0 sigma = 3$、$x_0 = 3 sigma$ で計算した）。])
    #kotae[グラフは図2の左。山の位置、高さ、標準偏差は、次のとおり。\ ア：$k = 0$、1倍、$1 \/ (2 sigma)$。イ：$k = 0$、2倍、$1 \/ (4 sigma)$。オ：アと同じ。\ ウ：$k = k_0$、1倍、$1 \/ (2 sigma)$。エ：$k = plus.minus k_0$、半分ずつ、$1 \/ (2 sigma)$。]

    #strong[(2)]　$chevron.l p chevron.r$ は、分布 $abs(tilde(psi))^2$ での $ℏ k$ の平均です。ア、イ、エ、オの分布は $k = 0$ について左右対称なので、0です。ウは、山の中心の $ℏ k_0$ です。

    $chevron.l p^2 chevron.r$ は「平均の2乗 + 分散」です。アは、平均が0、分散が $ℏ^2 \/ (4 sigma^2)$ です。エでは、2つの山を別々に考えます。1つの山での2乗の平均は、$k_0$ の山でも $-k_0$ の山でも、$ℏ^2 [k_0^2 + 1 \/ (4 sigma^2)]$ です。半分ずつ混ぜても、同じ値になります。
    #kotae[$chevron.l p chevron.r$ は、ウだけが $ℏ k_0$、ほかは0。\ $chevron.l p^2 chevron.r$ は、アが $ℏ^2 \/ (4 sigma^2)$、エがほぼ $ℏ^2 [k_0^2 + 1 \/ (4 sigma^2)]$。]

    #strong[(3)]　運動量 $ℏ k$ の成分は、速さ $ℏ k \/ m$ で進みます。長い時間のあとには、速さの違う成分が離れ、運動量の分布の形が、位置の分布に現れてきます（図2の右の列）。

    - ア・オ：中心は動かず（オの中心は $x_0$）、左右へ広がる。
    - イ：中心は動かず、広がる。速さのばらつきが半分なので、アよりゆっくり広がる。図2の時刻では、初めの幅 $2 sigma$ がまだきいていて、あまり変わって見えない。もっと長い時間のあとには、幅はアの半分になる。
    - ウ：速さ $ℏ k_0 \/ m$ で右へ進みながら、アと同じように広がる。
    - エ：右へ進む山と左へ進む山に、半分ずつ分かれる。

    $chevron.l p chevron.r = 0$ からわかるのは、位置の平均 $chevron.l x chevron.r$ が動かないことだけです。アには、右向きと左向きの速さが同じ割合で含まれているので、平均は止まったまま、中心から離れて見つかるようになります。エはもっとはっきりしていて、右か左へ速さ $ℏ k_0 \/ m$ ほどで動いた先で見つかり、平均の位置 $x = 0$ の近くには、ほとんどいません。
    #kotae[ア・イ・オはその場で広がる（イはゆっくりで、十分あとの幅はアの半分）。\ ウは右へ進みながら広がり、エは左右の2つに分かれて飛ぶ。\ $chevron.l p chevron.r = 0$ が言うのは、平均の位置が動かないことだけ。アは広がり、エは左右へ飛ぶ。]
  ]
  #verify(
    limit: [$k_0$ を0にすると、ウは $psi_"ア"$ に戻り、分布も期待値もアと同じになります。エは $k_0 sigma$ が小さいと2つの山が重なるので、(1) の答えは使えません。],
    number: [分布の面積（高さ × 標準偏差に比例）は、全体の確率なので、どれも同じはずです。アを $1 times 1$ とすると、イは $2 times 1 \/ 2 = 1$、エは $1 \/ 2 times 1 + 1 \/ 2 times 1 = 1$ で、合っています。],
  )
  #pitfall[
    #slip([エの山は、$k = 0$ に1つだけとする], [$cos k_0 x$ は、右向きの波と左向きの波の和です。どちらも $k = 0$ の波ではありません。], [山が $k = 0$ だけなら $chevron.l p^2 chevron.r$ はアと同じです。けれども、図1のエは、アよりずっと細かく波打っています。])
    #slip([オの分布の山を、$k = x_0$ のほうへずらす], [位置をずらすと、変換には位相 $ee^(-ii k x_0)$ がかかるだけです。山が動くのは、$ee^(ii k_0 x)$ をかけたときです。], [$x_0$ は長さ、$k$ は長さの逆数なので、単位が合いません。置く場所を変えただけの粒子が、動き出すこともありません。])
  ]
  #further[ウの初めの確率密度は、アとまったく同じです。エも、細かい縞をならして見ると、アとほとんど同じです。それでも、力のない空間でしばらく待ってから位置を測れば、運動量の分布の違いが、位置の分布に写しとられて見えてきます。]
]
