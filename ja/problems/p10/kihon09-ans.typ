#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：縁の像 S（上）と、その傾き h（下）。灰の破線は、もとの縁 θ(x)
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.1, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  let y1 = -2.75
  for x in (-1, 0, 1) {
    line((x * sx, if x == 0 { 0 } else { 1.12 * sy }), (x * sx, y1), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  line((-1.75 * sx, 0), (1.85 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.87 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-1.65 * sx, 0.02), (0, 0.02), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  line((0, sy), (1.65 * sx, sy), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  let S(x) = if x <= -1 { 0 } else if x <= 0 { (x + 1) * (x + 1) / 2 } else if x <= 1 { 1 - (1 - x) * (1 - x) / 2 } else { 1 }
  fplot(S, -1.65, 1.65, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.6pt))
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((-0.06, sy), (0.06, sy), stroke: st)
  circle((0, sy / 2), radius: 0.055, fill: c.blue, stroke: none)
  content((0.12, sy / 2 - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  content((-1.75 * sx - 0.05, 0.4), anchor: "east", lab(size: 9pt, fill: c.blue)[$S$])
  content((1.05 * sx, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[破線：もとの縁])
  // h
  line((-1.75 * sx, y1), (1.85 * sx, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y1 - 0.1), (0, y1 + 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.87 * sx, y1), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-1.65 * sx, y1), (-sx, y1), (0, y1 + sy * 0.95), (sx, y1), (1.65 * sx, y1), stroke: (paint: c.orange, thickness: 1.6pt))
  content((0.12, y1 + 0.98 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$1 \/ w$])
  content((-1.75 * sx - 0.05, y1 + 0.4), anchor: "east", lab(size: 9pt, fill: c.orange)[$h$])
  for (x, t) in ((-1, [$-w$]), (0, [$0$]), (1, [$w$])) {
    content((x * sx, y1 - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([9], level: "kihon", title: [段差の像から、ぼやけの形を読む], aim: [階段関数との畳み込みが「$h$ を左から順に足したもの」になることを使い、縁の像の傾きから点のぼやけの形を読み取ること。], fuda: "10-8, 10-9", back: [第8節の階段関数、第9節の畳み込み])[
  #plan[縁 $theta(x)$ は、$x > 0$ の点が全部光っているものです。像は、それぞれの点のぼやけを足し合わせたものなので、$h$ を積み上げた形になります。だから、像の傾きを読めば $h$ に戻ります。帯は、位置をずらした2つの縁の引き算で作れるので、新しい積分は要りません。]
  #solve[
    #strong[(1)]　$theta(x')$ は $x' > 0$ でだけ1なので、畳み込みの積分は $x' > 0$ の部分だけが残ります。
    $ S(x) = integral_(-infinity)^infinity theta(x') h(x - x') dif x' = integral_0^infinity h(x - x') dif x' $
    $u = x - x'$ と置換します。$dif x'$ は $-upright(d) u$ に変わり、$x' = 0$ が $u = x$ に、$x' -> infinity$ が $u -> -infinity$ に対応します。マイナスの分で上端と下端を入れかえると
    $ S(x) = integral_(-infinity)^x h(u) dif u $
    となります。上端 $x$ で微分すると、微積分の基本定理から、上端での $h$ の値が出ます。だから $S'(x) = h(x)$ です。
    #kotae[$theta$ で $x' > 0$ だけが残り、$u = x - x'$ と置換して $S(x) = integral_(-infinity)^x h(u) dif u$。\ 上端 $x$ で微分すると、$S'(x) = h(x)$。]

    #strong[(2)]　$S$ を区間ごとに微分します。
    $ -w < x < 0 : quad h(x) = (2 (x + w)) / (2 w^2) = (w + x) / w^2, quad 0 < x < w : quad h(x) = (2 (w - x)) / (2 w^2) = (w - x) / w^2 $
    $|x| > w$ では $S$ が一定なので、$h = 0$ です。まとめると、$|x| <= w$ で $h(x) = (w - |x|) \/ w^2$ です。まん中の高さが $1 \/ w$、底辺が $-w$ から $w$ までの、三角形の山になります（図1）。

    面積は、底辺 $2 w$、高さ $1 \/ w$ の三角形なので、$(1 \/ 2) times 2 w times (1 \/ w) = 1$ です。
    #kotae[$|x| <= w$ で $h(x) = (w - |x|) \/ w^2$、ほかで0。面積は1。グラフは図1。]

    #zu([1], fig-k09a, [縁の像 $S$（上の青）と、ぼやけの形 $h$（下の橙）。$S$ の傾きがいちばん急な $x = 0$ で、$h$ がいちばん高い。])

    #strong[(3)]　幅 $w$ の帯は、$x = -w \/ 2$ で明るくなる縁から、$x = w \/ 2$ で明るくなる縁を引いたもの $theta(x + w \/ 2) - theta(x - w \/ 2)$ です。畳み込みは、足し算・引き算をそのまま通し、模様の位置をずらすと、像も同じだけずれます。だから、像は $S(x + w \/ 2) - S(x - w \/ 2)$ です。

    $x = 0$ では、$S(w \/ 2)$ と $S(-w \/ 2)$ が要ります。(2) の式から
    $ S(w / 2) = 1 - (w \/ 2)^2 / (2 w^2) = 7 / 8, quad S(-w / 2) = (w \/ 2)^2 / (2 w^2) = 1 / 8 $
    なので、まん中の明るさは $7 \/ 8 - 1 \/ 8 = 3 \/ 4$ です。
    #kotae[像は $S(x + w \/ 2) - S(x - w \/ 2)$。まん中の明るさは $3 \/ 4$。]

    #strong[(4)]　帯の幅を $ell$ とすると、まん中の明るさは $S(ell \/ 2) - S(-ell \/ 2)$ です。(1) から、これは $h$ を $-ell \/ 2$ から $ell \/ 2$ まで積分したもの、つまり、$h$ の山のうち帯の幅に入る部分の面積です。

    $h$ の山は $-w$ から $w$ まで広がっていて、全体の面積が1です。山全体が入るのは、$ell \/ 2 >= w$ のときです。それより狭い帯では、山の裾が帯の外にはみ出します。これは、まん中の光の一部が帯の外へ広がって逃げるのに、帯の外は暗いので、その分がもどってこない、ということです。
    #kotae[$2 w$ 以上。まん中の明るさは、$h$ の山のうち帯の幅に入る部分の面積で、山は $-w$ から $w$ まで広がっているから。]
  ]
  #verify(
    limit: [帯がとても細い（幅 $ell$ が $w$ よりずっと小さい）とき、帯は「強さ $ell$ の点」とみなせるので、像は $ell h(x)$ に近づくはずです。まん中の明るさ $integral_(-ell \/ 2)^(ell \/ 2) h(u) dif u$ は、たしかにおよそ $ell h(0) = ell \/ w$ です。],
    number: [(3) を、$h$ の図から直接求めます。三角形の山から、$|x| > w \/ 2$ の両端の小さな三角形（底辺 $w \/ 2$、高さ $1 \/ (2 w)$、面積 $1 \/ 8$）を2つ除くと、$1 - 2 \/ 8 = 3 \/ 4$ です。],
  )
  #pitfall[
    #slip([ぼやけの広がりが $w$ だから、帯の幅も $w$ あれば、まん中は明るさ1になると考える], [$h$ は、まん中から両側に $w$ ずつ広がっています。端から端までは $2 w$ です。], [幅 $w$ の帯のまん中は、(3) で求めたとおり $3 \/ 4$ で、1に届いていません。])
    #slip([置換で符号や端を取りちがえて、$S(x) = integral_x^infinity h(u) dif u$ とする], [$x' = 0$ が $u = x$（上端）に、$x' -> infinity$ が $u -> -infinity$（下端）に対応します。], [$S' = -h$ となり、$S$ は右へ行くほど暗くなります。縁は右側が明るいので、測った像と合いません。])
  ]
  #further[段差への応答を微分すると点への応答になることは、時間の世界でも同じです。速さに比例する抵抗 $-b v$ を受ける物体に、時刻0から一定の力 $F_0$ を加え続けると、$tau = m \/ b$ として、速さは $(F_0 \/ b)(1 - upright(e)^(-t \/ tau))$ です。これを $F_0$ で割って微分した $(1 \/ m) upright(e)^(-t \/ tau)$ は、大きさ1の瞬間の力への応答になっています。]
]
