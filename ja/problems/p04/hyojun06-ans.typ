#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：結び目が受ける3つの力（穴へ向かう。大きさ m_i g）と、単位ベクトル u_i（穴から離れる向き）
#let fig-knot = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let an = (205deg, 330deg, 85deg)
  let ln = (1.9, 2.1, 1.75)
  let fl = (1.05, 1.2, 1.35)
  let nm = ([$bold(a)_1$], [$bold(a)_2$], [$bold(a)_3$])
  let fn = ([$-m_1 g hat(bold(u))_1$], [$-m_2 g hat(bold(u))_2$], [$-m_3 g hat(bold(u))_3$])
  for i in range(3) {
    line((0, 0), pt(ln.at(i), an.at(i)), stroke: (paint: c.blue, thickness: 0.8pt))
    arr((0, 0), pt(fl.at(i), an.at(i)), color: c.red, w: 1.6pt)
    circle(pt(ln.at(i), an.at(i)), radius: 0.07, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
    arr((0, 0), pt(0.62, an.at(i) + 180deg), color: c.green, w: 1.0pt, s: 0.45)
  }
  content(pt(2.0, 205deg), anchor: "north-east", lab[#nm.at(0)])
  content(pt(2.2, 330deg), anchor: "north-west", lab[#nm.at(1)])
  content(pt(1.87, 85deg), anchor: "south", lab[#nm.at(2)])
  content((-0.8, -0.2), anchor: "south-east", lab(fill: c.red)[#fn.at(0)])
  content((1.08, -0.42), anchor: "south-west", lab(fill: c.red)[#fn.at(1)])
  content((0.26, 1.1), anchor: "west", lab(fill: c.red)[#fn.at(2)])
  content(pt(0.68, 25deg), anchor: "south-west", lab(size: 8pt, fill: c.green)[$hat(bold(u))_1$])
  content(pt(0.68, 150deg), anchor: "south-east", lab(size: 8pt, fill: c.green)[$hat(bold(u))_2$])
  content(pt(0.66, 265deg), anchor: "north", lab(size: 8pt, fill: c.green)[$hat(bold(u))_3$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
})

// 図3：3つの町と、いちばん短い道（1 km = 0.7 cm）
#let fig-town = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.7
  let h = calc.sqrt(3)
  let A = (-3 * s, 0)
  let B = (3 * s, 0)
  let C = (0, 4 * s)
  let K = (0, h * s)
  line(A, C, B, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line(A, B, stroke: (paint: c.line, thickness: 0.7pt))
  line(K, (0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  for q in (A, B, C) {
    line(K, q, stroke: (paint: c.blue, thickness: 1.8pt))
    circle(q, radius: 0.09, fill: c.orange, stroke: none)
  }
  arc(K, start: 210deg, stop: 270deg, radius: 0.33, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-0.1, K.at(1) - 0.42), anchor: "north-east", lab(size: 8pt)[$60 degree$])
  circle(K, radius: 0.07, fill: c.red, stroke: none)
  content((K.at(0) + 0.12, K.at(1) + 0.24), anchor: "west", box(fill: white, inset: 1.2pt, lab(fill: c.red)[$(0, sqrt(3))$]))
  content((A.at(0), -0.14), anchor: "north", lab(size: 8pt)[$(-3, 0)$])
  content((B.at(0), -0.14), anchor: "north", lab(size: 8pt)[$(3, 0)$])
  content((0, C.at(1) + 0.12), anchor: "south", lab(size: 8pt)[$(0, 4)$])
})

#solution([6], level: "hyojun", title: [結び目のつり合いと、いちばん短い道], aim: [距離の勾配が単位ベクトルになることを使って、力のつり合いと「和がいちばん小さい」を同じ式で読むこと。], fuda: "4-1, 4-8, 4-10", back: [第1節の単位ベクトルと力のつり合い、第8節の「原点からの距離の勾配」と方向微分、第10節の $bold(F) = -nabla U$])[
  #plan[
    結び目を動かすと、おもりは、板の上の糸の長さが変わった分だけ上がり下がりします。だから、おもりのポテンシャルエネルギーは、距離 $abs(bold(r) - bold(a)_i)$ で書けます。距離の勾配は単位ベクトルなので、$-nabla U$ は「大きさの決まった3つの力の和」になります。(2) は、つり合いの式の大きさを比べて、角を取り出します。(3) では、結び目を直線に沿って動かして、1つの変数 $s$ の関数にします。(4) は、おもりの質量が等しい装置と同じ問題です。
  ]
  #solve[
    #strong[(1)]　板の高さを0とし、上向きを正とします。穴 $i$ を通る糸の、結び目からおもりまでの長さを $ell_i$ とします。板の上の部分の長さは $abs(bold(r) - bold(a)_i)$ なので、板の下に残る長さは $ell_i - abs(bold(r) - bold(a)_i)$ です。おもり $i$ の高さは、これにマイナスをつけたものなので、ポテンシャルエネルギーは
    $ m_i g {-(ell_i - abs(bold(r) - bold(a)_i))} = m_i g abs(bold(r) - bold(a)_i) - m_i g ell_i $
    です。$ell_i$ は定数なので、3つを足すと、示したい式になります。

    次に、勾配を求めます。原点からの距離 $r = abs(bold(r))$ の勾配は、原点から離れる向きの単位ベクトル $bold(r) \/ r$ でした。穴 $bold(a)_i$ からの距離でも、原点を穴に移して考えれば同じで、$nabla abs(bold(r) - bold(a)_i) = hat(bold(u))_i$ です。したがって
    $ -nabla U = -m_1 g hat(bold(u))_1 - m_2 g hat(bold(u))_2 - m_3 g hat(bold(u))_3 $
    です。結び目を手で止めておくと、おもりも止まっているので、糸 $i$ の張力の大きさは、おもりの重さ $m_i g$ に等しくなります。糸は結び目を、穴のほうへ引きます。$hat(bold(u))_i$ は穴から結び目へ向かう向きなので、引く力は $-m_i g hat(bold(u))_i$ です（図2の左）。3本の力の和は、上の $-nabla U$ と一致します。
    #kotae[おもり $i$ の高さは $abs(bold(r) - bold(a)_i) - ell_i$。\ $-nabla U = -g (m_1 hat(bold(u))_1 + m_2 hat(bold(u))_2 + m_3 hat(bold(u))_3)$ は、3本の糸が結び目を引く力の和。]

    #zu([2], grid(columns: (auto, auto), column-gutter: 34pt, align: horizon, fig-knot, fig-town), [左：結び目にはたらく力（赤）は、穴のほうを向く。$hat(bold(u))_i$（緑）は、その反対の向き。右：3つの町を結ぶいちばん短い道（青）。3本は互いに $120 degree$ をなす。])

    #strong[(2)]　つり合うとき、力の和は $bold(0)$ なので、$m_1 hat(bold(u))_1 + m_2 hat(bold(u))_2 + m_3 hat(bold(u))_3 = bold(0)$ です。質量が等しければ、質量で割って $hat(bold(u))_1 + hat(bold(u))_2 = -hat(bold(u))_3$ となります。角を取り出すために、両辺の大きさの2乗をとります。$hat(bold(u))_1$ と $hat(bold(u))_2$ のなす角を $theta$ とすると
    $ abs(hat(bold(u))_1 + hat(bold(u))_2)^2 = 1 + 1 + 2 hat(bold(u))_1 dot hat(bold(u))_2 = 2 + 2 cos theta, quad abs(-hat(bold(u))_3)^2 = 1 $
    です。$2 + 2 cos theta = 1$ から $cos theta = -1 \/ 2$、$theta = 120 degree$ です。どの2本を選んでも同じ計算になるので、3つの角はすべて $120 degree$ です。糸の向きは $hat(bold(u))_i$ の逆ですが、2本とも逆にするので、糸どうしのなす角も同じです。

    質量の比が $3 : 4 : 5$ なら、$3 hat(bold(u))_1 + 4 hat(bold(u))_2 = -5 hat(bold(u))_3$ です。同じように2乗すると
    $ 9 + 16 + 2 times 3 times 4 cos theta = 25 $
    で、$cos theta = 0$、つまり $theta = 90 degree$ です。
    #kotae[質量が等しければ $2 + 2 cos theta = 1$ から、どの角も $120 degree$。$3 : 4 : 5$ なら $90 degree$。]

    #strong[(3)]　1つの穴 $bold(a)$ について、$ell = abs(bold(r) - bold(a))$ とおきます（番号 $i$ を省きます）。結び目が $hat(bold(e))$ の向きに動くとき、$dif bold(r) \/ upright(d) s = hat(bold(e))$ です。$ell$ の変わる割合は方向微分なので
    $ (dif ell) / (dif s) = nabla ell dot hat(bold(e)) = hat(bold(u)) dot hat(bold(e)) = ((bold(r) - bold(a)) dot hat(bold(e))) / ell $
    です。もう1回 $s$ で微分します。分子の微分は $hat(bold(e)) dot hat(bold(e)) = 1$、分母の微分は $hat(bold(u)) dot hat(bold(e))$ なので、商の微分から
    $ (dif^2 ell) / (dif s^2) = (1 times ell - (bold(r) - bold(a)) dot hat(bold(e)) (hat(bold(u)) dot hat(bold(e)))) / ell^2 = (1 - (hat(bold(u)) dot hat(bold(e)))^2) / ell $
    です。単位ベクトルどうしの内積は $-1$ と1のあいだにあるので、これは0以上です。

    つり合いの位置から、ある向きへ直線に沿って動きます。$U$ の傾き $upright(d) U \/ upright(d) s = nabla U dot hat(bold(e))$ は、出発点では $nabla U = bold(0)$ なので0です。$U$ は、3つの距離に正の数 $m_i g$ をかけて足したものなので、2階微分は0以上です。だから傾きは、進むにつれて増えることはあっても減らず、ずっと0以上です。したがって、$U$ は出発点より小さくなりません。

    直線が穴を通るときは、そこで $ell$ が折れ曲がりますが、傾きは $-1$ から $+1$ へ増えるだけなので、結論は変わりません。板の上のどの点へも、まっすぐ行けます。だから、つり合いの位置の $U$ は、板全体でいちばん小さい値です。

    しかも、最小になる点は1つだけです。3つの穴は1つの直線の上にないので、3つの $hat(bold(u))_i$ がそろって $hat(bold(e))$ に平行になることはありません。$U$ の2階微分は0より大きく、傾きは進むにつれて必ず増えるからです。
    #kotae[$upright(d)^2 abs(bold(r) - bold(a)_i) \/ upright(d) s^2 = {1 - (hat(bold(u))_i dot hat(bold(e)))^2} \/ abs(bold(r) - bold(a)_i) >= 0$。\ つり合いの位置で $U$ の傾きは0で、どの向きに動いても減らないから、$U$ は最小。]

    #strong[(4)]　3つの町を穴とみて、質量の等しいおもりをつるした装置を考えると、$U$ は、定数を除いて（道の長さの和）×（正の定数）です。だから、(3) から、つり合いの位置があれば、そこが、道の長さの和がいちばん短いただ1つの点です。(2) から、そこでは3本の道が互いに $120 degree$ をなします。

    町の並びは $y$ 軸について対称なので、分かれ道を $(0, h)$ とおいて探します。町 $(0, 4)$ への道は真北を向くので、町 $(plus.minus 3, 0)$ への道が、どちらも真北と $120 degree$、つまり真南と $60 degree$ をなせば、つり合います（図2の右）。
    $ tan 60 degree = 3 / h quad "より" quad h = 3 / sqrt(3) = sqrt(3) approx 1.73 $
    $0 < sqrt(3) < 4$ なので、この点は町と重ならず、三角形の中にあります。

    道の長さは、$(plus.minus 3, 0)$ への2本が $sqrt(3^2 + 3) = 2 sqrt(3)$ ずつ、$(0, 4)$ への1本が $4 - sqrt(3)$ なので、和は次のとおりです。
    $ 2 times 2 sqrt(3) + (4 - sqrt(3)) = 4 + 3 sqrt(3) approx 9.2 "km" $
    #kotae[分かれ道は $(0, sqrt(3))$。長さの和は $4 + 3 sqrt(3) approx 9.2$~km。]
  ]
  #verify(
    unit: [$U$ は、質量 × 重力の加速度 × 長さで J です。長さを長さで微分した $hat(bold(u))_i$ には単位がなく、$-nabla U$ の単位は $m_i g$ と同じ N で、力になります。],
    limit: [$m_3$ を $m_1 + m_2$ に近づけると、(2) と同じ計算で $cos theta$ は1に、$theta$ は $0 degree$ に近づきます。1本目と2本目が同じ向きにそろい、2つの力をそのまま足して3本目と引き合う形です。ただし、3つの穴は三角形を作るので、この装置ではそこまで行きません。$m_3$ を増やすと $theta$ が小さくなり、穴3での三角形の角と等しくなったところで、結び目は穴3まで引かれてしまいます。],
    number: [(4) で、分かれ道をほかの点にすると、$(0, 1)$ では $2 sqrt(10) + 3 approx 9.32$~km、$(0, 2)$ では $2 sqrt(13) + 2 approx 9.21$~km で、どちらも $4 + 3 sqrt(3) approx 9.20$~km より長くなります。分かれ道を作らず、町 $(0, 4)$ を通って2辺をたどる道は 10 km です。],
  )
  #pitfall[
    - 遠い穴の糸ほど強く引く、とする誤りです。ばねとちがって、糸の張力はおもりの重さで決まり、長さによりません。力を距離に比例させると、つり合いの位置は三角形の重心 $(0, 4 \/ 3)$ になります。そこでの長さの和は約 9.23 km で、わずかに長くなります。
    - (1) で、おもりの高さの符号を逆にする誤りです。$U = -g sum m_i abs(bold(r) - bold(a)_i) + dots.c$ とすると、$-nabla U$ は、糸が結び目を穴から遠ざける向きに押すことになります。糸は引くことしかできないので、図2と比べると気づけます。
    - (4) で、角 $60 degree$ を真南からでなく、東西の向きから測る誤りです。$tan 60 degree = h \/ 3$ から $h = 3 sqrt(3) approx 5.2$ となり、町 $(0, 4)$ より北に出てしまうので気づけます。
  ]
  #further[
    3つの町が作る三角形に $120 degree$ 以上の角があると、分かれ道は、その角の町に重なります。町に近づけた結び目を引きもどす残り2本の力の和が、角 $120 degree$ でちょうど1本分の大きさになり、それより角が大きいと足りなくなるからです。
  ]
]
