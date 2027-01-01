#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左＝箱の座標系でおもりにはたらく力。右＝地面から見て箱にはたらく力。θ = 30°、傾きは μ' = 0.27（φ ≈ 15°）で少し大げさに描く
#let fig-forces = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 30deg
  let muk = 0.27
  let ph = calc.atan(muk)
  let d = (calc.cos(th), -calc.sin(th))
  let n = (calc.sin(th), calc.cos(th))
  let add(p, s, h) = (p.at(0) + s * d.at(0) + h * n.at(0), p.at(1) + s * d.at(1) + h * n.at(1))
  // 左：おもり
  let B = (0, 0)
  let g = 1.9
  let ge = g * calc.cos(th) * calc.sqrt(1 + muk * muk)
  // 坂に垂直な線
  line(add(B, 0, 2.3), add(B, 0, -1.65), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content(add(B, 0, 2.34), anchor: "south", lab(size: 8pt, fill: c.sub)[坂に垂直な線])
  // 張力（見かけの重力の逆）
  arr(B, add(B, -ge * calc.sin(ph), ge * calc.cos(ph)), color: c.blue, w: 1.2pt)
  content(add(B, -ge * calc.sin(ph) - 0.1, ge * calc.cos(ph) - 0.1), anchor: "east", lab(size: 8pt, fill: c.blue)[糸の張力])
  // 重力
  arr(B, (0, -g), color: c.red, w: 1.2pt)
  content((0.08, -g + 0.15), anchor: "west", lab(size: 8pt, fill: c.red)[重力 $m g$])
  // 慣性力（坂の上り向き、m g (sin θ − μ' cos θ)）
  let A = g * (calc.sin(th) - muk * calc.cos(th))
  line(B, add(B, -A, 0), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  content(add(B, -A - 0.08, 0.06), anchor: "east", lab(size: 8pt, fill: c.orange)[慣性力 $m A$])
  // 見かけの重力
  arr(B, add(B, ge * calc.sin(ph), -ge * calc.cos(ph)), color: c.purple, w: 1.4pt)
  content((-0.42, -1.88), anchor: "east", lab(size: 8pt, fill: c.purple)[重力と慣性力の和])
  // 角 φ：垂線の下向きから、見かけの重力まで
  let pt(a, rr) = add(B, rr * calc.sin(a), -rr * calc.cos(a))
  curve(t => pt(t * ph, 1.15), 0, 1, n: 20, stroke: (paint: c.ink, thickness: 0.6pt))
  content(pt(-0.5 * ph, 1.05), lab(size: 8.5pt)[$phi$])
  circle(B, radius: 0.1, fill: c.ink, stroke: none)
  // 右：箱
  let X = (6.6, 0.0)
  line(add(X, -2.2, -0.62), add(X, 2.4, -0.62), stroke: (paint: c.ink, thickness: 0.9pt))
  line(add(X, -0.8, -0.62), add(X, 0.8, -0.62), add(X, 0.8, 0.62), add(X, -0.8, 0.62), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  arr(X, (X.at(0), X.at(1) - 1.9), color: c.red, w: 1.2pt)
  content((X.at(0) + 0.08, X.at(1) - 1.75), anchor: "west", lab(size: 8pt, fill: c.red)[重力 $M g$])
  let N = 1.9 * calc.cos(th)
  let Q = add(X, 0, -0.62)
  arr(Q, add(Q, 0, N), color: c.sub, w: 0.9pt)
  content(add(Q, 0.08, N - 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[垂直抗力])
  arr(Q, add(Q, -muk * N, 0), color: c.green, w: 0.9pt)
  content(add(Q, -0.75, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.green)[摩擦力])
  arr(Q, add(Q, -muk * N, N), color: c.purple, w: 1.4pt)
  content(add(Q, -muk * N - 0.05, N + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.purple)[坂が箱を押す力])
})

#solution([5], level: "hyojun", title: [坂をすべる箱の中で、振り子はどちらへ傾くか], display: [坂をすべる箱の中で、\ 振り子はどちらへ傾くか], aim: [箱の加速度を運動方程式から求め、慣性力と重力をまとめた見かけの重力で、糸の向きと周期を読むこと。], fuda: "7-6", back: [第6節の慣性力と見かけの重力])[
  #plan[
    箱の座標系では、おもりにはたらく重力に慣性力を加えて、1つの見かけの重力 $m (bold(g) - bold(A))$ にまとめられます。糸は、この向きに沿います。まず、箱の加速度 $bold(A)$ を坂の運動方程式から求めます。ベクトルは、水平と鉛直ではなく、坂に沿う向きと垂直な向きに分けると、式が短くなります。
  ]
  #solve[
    #strong[(1)]　はじめに、箱の加速度を求めます。坂に垂直な向きには動かないので、垂直抗力は $M g cos theta$ で、動摩擦力は坂の上向きに $mu' M g cos theta$ です。坂の下向きを正とすると、箱の運動方程式は $M A = M g sin theta - mu' M g cos theta$ なので
    $ A = g (sin theta - mu' cos theta) $
    です。$mu' <= tan theta$ なので、$A >= 0$ です。

    箱の座標系では、おもりに、糸の張力、重力 $m g$、坂の上向きの慣性力 $m A$ がはたらきます（図2の左）。重力と慣性力の和を、坂に沿う成分と垂直な成分に分けます。坂に沿う成分（下向きを正）は
    $ m g sin theta - m A = m g sin theta - m g (sin theta - mu' cos theta) = mu' m g cos theta $
    です。坂に垂直な成分は、坂に押しつける向きに $m g cos theta$ です。

    おもりは箱に対して止まっているので、糸の張力はこの和とつり合い、糸は和の向きに沿います。坂に沿う成分は下り側を向いているので、おもりは下り側へ傾き、その角は
    $ tan phi = (mu' m g cos theta) / (m g cos theta) = mu' $
    で決まります。坂の傾き $theta$ にはよりません。

    $mu' = 0$ なら $phi = 0$ で、糸は坂に垂直です。$mu' = tan theta$ なら $phi = theta$ です。坂に垂直な線は、鉛直から $theta$ だけ傾いているので、糸は鉛直になります。このとき $A = 0$ で、箱は一定の速さで動く慣性系なので、床に止まっているときと同じ向きになるのです。
    #kotae[坂の下り側へ傾き、$tan phi = mu'$。$mu' = 0$ なら坂に垂直、$mu' = tan theta$ なら鉛直。]

    #zu([2], fig-forces, [左は、箱の座標系でおもりにはたらく力。重力と慣性力（橙の破線）の和が、糸の張力とつり合う。右は、地面から見て箱にはたらく力。「坂が箱を押す力」は、左の糸の張力と同じ向きになる（傾きは少し大げさに描いた）。])

    #strong[(2)]　見かけの重力の加速度の大きさを $g'$ とします。(1) の2つの成分を $m$ で割って、三平方の定理を使うと
    $ g' = sqrt((g cos theta)^2 + (mu' g cos theta)^2) = g cos theta sqrt(1 + mu'^2) $
    です。箱の座標系では、重力の加速度が $g'$ になったのと同じなので、周期は $T = 2 pi sqrt(ell \/ g')$ です。箱が止まっているときの $T_0 = 2 pi sqrt(ell \/ g)$ で割ると、$ell$ が消えて次の式になります。
    $ T / T_0 = sqrt(g / g') = 1 / sqrt(cos theta sqrt(1 + mu'^2)) $

    $theta = 30 degree$、$mu' = 0.20$ では、$tan phi = 0.20$ から $phi approx 11.3 degree$ です。坂に垂直な線は鉛直から $30 degree$ 傾いていて、糸は、そこから鉛直のほうへ戻る向きに傾くので、鉛直となす角は $30 degree - 11.3 degree = 18.7 degree$ です。周期の比は
    $ g' / g = 1.73 / 2 times 1.02 approx 0.882, quad T / T_0 approx 1 / 0.939 approx 1.06 $
    です。見かけの重力が弱くなるので、揺れは少しゆっくりになります。
    #kotae[$T \/ T_0 = 1 \/ sqrt(cos theta sqrt(1 + mu'^2))$。\ 糸が鉛直となす角は $18.7 degree$、$T \/ T_0 approx 1.06$。]

    #strong[(3)]　坂が箱を押す力（垂直抗力と摩擦力の和）を $bold(F)_"坂"$ とします。地面から見ると、箱にはたらく力は重力 $M bold(g)$ と $bold(F)_"坂"$ だけなので、箱の運動方程式は
    $ M bold(A) = M bold(g) + bold(F)_"坂", quad bold(F)_"坂" = -M (bold(g) - bold(A)) $
    です。一方、箱に対して止まっているおもりでは、糸の張力 $bold(T)_"糸"$ が、見かけの重力 $m (bold(g) - bold(A))$ とつり合うので
    $ bold(T)_"糸" = -m (bold(g) - bold(A)) = m / M bold(F)_"坂" $
    です。糸の張力は、坂が箱を押す力の $m \/ M$ 倍で、向きは同じです。おもりも箱も同じ加速度 $bold(A)$ で動き、同じ重力の加速度 $bold(g)$ を受けるので、それ以外の力は、質量に比例した同じ向きの力でなければならないのです。
    #kotae[糸の張力も、坂が箱を押す力も、（質量）×$(bold(A) - bold(g))$ に等しく、同じ向きになるから。]

    #strong[(4)]　箱が坂を上へすべっているときも、垂直抗力は $M g cos theta$ のままです。動摩擦力は、すべる向きと逆の、坂の下向きに $mu' M g cos theta$ です。(1) のときと比べると、摩擦力の向きだけが逆になりました。

    したがって、坂が箱を押す力は、坂に垂直な線から、坂の下り側へ角 $phi$ だけ傾きます。糸の張力も、おもりから見て同じ向き（斜め上の、坂の下り側）です。糸は、つるした点からおもりへ、その反対の向きに伸びているので、おもりは坂の上り側にあります。傾きの角は、$tan phi = mu'$ から、同じ $11.3 degree$ です。
    #kotae[坂に垂直な線から、上り側へ約 $11.3 degree$。]
  ]
  #verify(
    unit: [$mu'$ は単位のない数で、$tan phi$ と合います。$g' = g cos theta sqrt(1 + mu'^2)$ は、$g$ と同じ m/s² です。],
    limit: [$theta = 0$（水平な床）では、条件 $mu' <= tan theta$ から $mu' = 0$ なので、$phi = 0$、$T = T_0$ で、止まっている箱の振り子に戻ります。$mu' = tan theta$ では、$cos theta sqrt(1 + tan^2 theta) = 1$ なので $T = T_0$ です。一定の速さで動く箱の中の振り子は、止まった箱の中と同じ周期で揺れます。],
    number: [見かけの重力の、水平と鉛直の成分を計算してみます。箱の加速度は約 3.20 m/s² なので、水平、鉛直の順に
      $ A cos 30 degree approx 2.77 space "m/s"^2, quad g - A sin 30 degree approx 8.20 space "m/s"^2 $
      です。比は約 0.338 で、$tan 18.7 degree approx 0.338$ と合います。],
  )
  #pitfall[
    #slip([電車の式 $tan phi = A \/ g$ を使い、鉛直から約 $18.1 degree$ とする], [この式は、水平に加速する電車の中の式です。坂の上では、$bold(A)$ に下向きの成分もあります。], [答えが $18.7 degree$ に近いので、この数値では気づきにくい誤りです。$mu' = 0$ とすると、$tan phi = sin 30 degree = 0.50$ から約 $26.6 degree$ となり、坂に垂直（$30 degree$）にならないことで気づけます。])
    #slip([「加速すると後ろへ傾く」と考えて、上り側へ傾くと答える], [後ろへ傾くのは、鉛直から見た話です。この問題の基準は、坂に垂直な線です。], [一定の速さですべる場合（$mu' = tan theta$）を考えます。糸は鉛直になるはずで、鉛直は、坂に垂直な線から見て下り側にあります。])
  ]
  #further[
    箱が坂の上で静止摩擦力に支えられて止まっているときも、(3) の理由はそのまま使えます。坂が箱を押す力は重力とつり合って真上を向くので、糸も鉛直です。箱の中の振り子は、箱を支えている面が、どの向きに箱を押しているかを示す針になっています。
  ]
]
