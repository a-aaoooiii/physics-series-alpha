#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：運動量の確率密度。横は u = p d/h（縞の間隔 h/d が1）。f = cos² 型（幅 d/2）の g(p)/g(0) = 8 sin(πu/2)/(πu(4 − u²))。
// 上 α = 0：G²(1 + cos 2πu)、下 α = π：G²(1 − cos 2πu)。灰の破線は包絡 2G²
#let g06(u) = {
  let v = calc.abs(u)
  if v < 1e-6 { 1.0 } else if calc.abs(v - 2) < 1e-6 { 0.5 } else { 8 * calc.sin(calc.pi * v / 2) / (calc.pi * v * (4 - v * v)) }
}
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.05, 0.72)
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(oy, sg, col, ttl) = {
    line((-3.7 * sx, oy), (3.8 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, oy - 0.08), (0, oy + 2.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line(..range(0, 141).map(i => { let u = -3.5 + 7 * i / 140; (u * sx, oy + 2 * calc.pow(g06(u), 2) * sy) }), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    line(..range(0, 561).map(i => { let u = -3.5 + 7 * i / 560; (u * sx, oy + calc.pow(g06(u), 2) * (1 + sg * calc.cos(2 * calc.pi * u)) * sy) }), stroke: (paint: col, thickness: 1.2pt))
    for k in (-3, -2, -1, 1, 2, 3) {
      line((k * sx, oy - 0.05), (k * sx, oy + 0.05), stroke: st)
    }
    content((1.9 * sx, oy + 1.75 * sy), anchor: "west", lab(size: 8.5pt, fill: col, ttl))
    content((3.8 * sx + 0.08, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$p$])
  }
  panel(2.55, 1, c.blue, [$alpha = 0$])
  panel(0, -1, c.orange, [$alpha = pi$])
  content((0, 2.55 + 2.3 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$|chevron.l p|psi chevron.r|^2$])
  for (k, t) in ((-3, [$-3 h \/ d$]), (-2, [$-2 h \/ d$]), (-1, [$-h \/ d$]), (0, [$0$]), (1, [$h \/ d$]), (2, [$2 h \/ d$]), (3, [$3 h \/ d$])) {
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-1.75 * sx, 2.55 + 1.55 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[破線：$2 g(p)^2$])
})

#solution([6], level: "kihon", title: [離れた2つの山の位相を、運動量の縞で読む], aim: [位置では重ならない2つの山が、運動量表示ではどこでも重なり、位相の差が縞として見えることを読むこと。], fuda: "40-6, 10-6", back: [第6節の運動量表示、第10巻第6節のずらした関数のフーリエ変換])[
  #plan[2つの山は重なっていないので、位置表示では、2つをかけた項がどの点でも0です。ところが運動量表示では、どちらの山も同じ $g(p)$ に、ずらした分の位相 $ee^(minus.plus ii p d \/ (2 ℏ))$ がかかるだけなので、2つはどの $p$ でも重なり、位相の差が確率密度に現れます。(3) は、微分しても山の外では0のままであることを使います。]
  #solve[
    #strong[(1)]　$f(x - d \/ 2)$ が0でない範囲は $d \/ 4 < x < 3 d \/ 4$ の中だけです。同じように、$f(x + d \/ 2)$ が0でない範囲は $-3 d \/ 4 < x < -d \/ 4$ の中だけです。どの $x$ でも、少なくとも一方は0なので、2乗を展開したときの、2つをかけた項は消えます。$|ee^(ii alpha)|^2 = 1$ なので
    $ |psi|^2 = 1 / 2 (f(x - d / 2)^2 + f(x + d / 2)^2) $
    で、$alpha$ は残りません。積分すると $(1 + 1) \/ 2 = 1$ で、規格化されています。
    #kotae[2つの山が重ならず、かけた項が0だから、$|psi|^2$ は $alpha$ によらない。積分は1。]

    #strong[(2)]　$x = u + d \/ 2$ と置換すると、右の山の運動量表示は
    $ 1 / sqrt(2 pi ℏ) integral ee^(-ii p x \/ ℏ) f(x - d / 2) dif x = ee^(-ii p d \/ (2 ℏ)) 1 / sqrt(2 pi ℏ) integral ee^(-ii p u \/ ℏ) f(u) dif u = ee^(-ii p d \/ (2 ℏ)) g(p) $
    です。左の山では、$d$ の符号が変わって $ee^(ii p d \/ (2 ℏ)) g(p)$ です。合わせると
    $ chevron.l p|psi chevron.r = g(p) / sqrt(2) (ee^(-ii p d \/ (2 ℏ)) + ee^(ii alpha) ee^(ii p d \/ (2 ℏ))) $
    です。かっこの中は、大きさ1の2つの複素数の和で、偏角の差は $beta = p d \/ ℏ + alpha$ です。その絶対値の2乗は $|1 + ee^(ii beta)|^2 = 2 + 2 cos beta$ なので、$g(p)^2 \/ 2$ をかけて、問題文の式になります。

    山になるのは $p d \/ ℏ + alpha = 2 pi n$（$n$ は整数）のところで、間隔は $2 pi ℏ \/ d = h \/ d$ です。$alpha = 0$ では $p = 0$ が山、$alpha = pi$ では $p = 0$ が0で、山は $p = plus.minus h \/ (2 d)$ などに移ります。縞の山の高さは、およそ $2 g(p)^2$ にそろいます（図2）。
    #zu([2], fig-k06a, [運動量の確率密度（$f$ を、幅 $d \/ 2$ の $cos^2$ の形の山にして計算したもの）。上は $alpha = 0$、下は $alpha = pi$。縞は半分ずれるが、破線の山は動かない。])
    #kotae[2つの山の位相の差は $p d \/ ℏ + alpha$ で、$g(p)^2 (1 + cos (p d \/ ℏ + alpha))$ になる。\ 形は図2。縞の間隔は $2 pi ℏ \/ d = h \/ d$。]

    #strong[(3)]　微分しても、$f'(x - d \/ 2)$ と $f'(x + d \/ 2)$ は、それぞれの山の外では0です。だから $psi^* psi'$ でも、違う山をかけた項は消えます。左の山どうしの項では、$ee^(-ii alpha) ee^(ii alpha) = 1$ です。
    $ chevron.l p chevron.r = -(ii ℏ) / 2 integral (f(x - d / 2) f'(x - d / 2) + f(x + d / 2) f'(x + d / 2)) dif x $
    $f f' = (f^2 \/ 2)'$ なので、どちらの積分も、山の両端での $f^2 \/ 2$ の差になります。両端で $f = 0$ なので、0です。
    #kotae[かけた項が消えるので、$alpha$ は $ee^(-ii alpha) ee^(ii alpha) = 1$ としてしか入らない。\ 残る $integral f f' dif x = [f^2 \/ 2]$ は両端で0なので、$chevron.l p chevron.r = 0$。]

    #strong[(4)]　$h = 2 pi ℏ approx 6.63 times 10^(-34)$~J·s なので
    $ h / d = (6.63 times 10^(-34)) / (1.0 times 10^(-6)) "kg·m/s" approx 6.6 times 10^(-28) "kg·m/s" $
    です。電子の質量で割ると、速さの間隔は約 $7.3 times 10^2$~m/s です。

    位置を測ったときの確率は $|psi|^2$ だけで決まり、(1) からどちらの状態でも同じです。何個測っても、「左に半分、右に半分」という同じ記録になります。一方、(2) から、$p = 0$ の近くの運動量は、$alpha = 0$ では最も出やすく、$alpha = pi$ ではほとんど出ません。位相の差は、2つの山が重ならない位置表示では隠れていて、どの $p$ でも2つが重なる運動量表示で、縞の位置として見えます。
    #kotae[間隔は $6.6 times 10^(-28)$~kg·m/s、速さで $7.3 times 10^2$~m/s。\ $|psi|^2$ は同じなので、位置では見分けられない。運動量では、$p = 0$ の近くの出やすさで見分けられる。]
  ]
  #verify(
    unit: [$p d$ の単位は kg·m/s × m = J·s で、$ℏ$ と同じです。$cos$ の中の $p d \/ ℏ + alpha$ には単位がありません。],
    other: [2つの山にどちらも $ee^(ii p_0 x \/ ℏ)$ をかけると、運動量の分布は全体が $p_0$ だけ右へ動くはずです。山が細ければ、右の山には $ee^(ii p_0 d \/ (2 ℏ))$、左の山には $ee^(-ii p_0 d \/ (2 ℏ))$ がかかったとみなせるので、$alpha = -p_0 d \/ ℏ$ にあたります。このとき縞は $1 + cos ((p - p_0) d \/ ℏ)$ で、たしかに右へ $p_0$ だけ動いています。],
  )
  #pitfall[
    #slip([運動量の分布は、それぞれの山の分布の平均で $g(p)^2$ だけだと考える], [足すのは確率ではなく、運動量表示 $chevron.l p|psi chevron.r$ そのものです。], [$alpha$ が消えてしまい、縞が出ません。位置を先に測って、どちらの山にいるかが決まった粒子なら、分布は $g(p)^2$ です。])
    #slip([縞が横にずれるので、$chevron.l p chevron.r$ も $alpha$ とともにずれると考える], [ずれるのは縞だけで、縞をおさめる山 $2 g(p)^2$ は動きません。], [$alpha = pi$ の図は左右対称で、平均は0です。$alpha$ を0から $2 pi$ まで変えると、縞は1本分ずれて、もとの図に戻ります。平均がずれ続けるなら、戻らないはずです。])
  ]
  #further[この状態を力のないところで放っておくと、2つの山は広がって重なり、位置の分布にも縞が出ます。十分に長い時間 $t$ のあとでは、運動量 $p$ の成分が $x = p t \/ m$ のあたりに来るので、縞の間隔は $h t \/ (m d)$ です。(4) の電子なら、$1.0$~μs のあとに約 $0.73$~mm になります。2つのすきまを通った電子の縞も、同じしくみです。]
]
