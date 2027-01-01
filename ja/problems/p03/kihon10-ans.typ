#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U(x)（α/d を1とする）と、2次までの放物線 4 + 16(x/d − 1/2)²。曲線は式から描く
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (7.0, 0.29)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (1.06 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 11.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.06 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 11.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  line((sx, 0), (sx, 10.6 * sy), stroke: (paint: c.line, thickness: 0.8pt))
  // 1% 以下の範囲（|ξ| ≤ 0.05 d）
  rect((0.45 * sx, 0), (0.55 * sx, 10.4 * sy), fill: c.gray-l, stroke: none)
  let U = x => 1 / x + 1 / (1 - x)
  let e = 0.1057                               // U = 10.58 になる端
  fplot(x => 4 + 16 * (x - 0.5) * (x - 0.5), 0.05, 0.95, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(U, e, 1 - e, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((0.5 * sx, 4 * sy), radius: 0.07, fill: c.blue, stroke: none)
  line((-0.06, 4 * sy), (0.06, 4 * sy), stroke: st)
  content((-0.12, 4 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$4 alpha \/ d$])
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  content((0.5 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$d \/ 2$])
  content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$d$])
  content((0.16 * sx, 8.4 * sy), anchor: "west", lab(fill: c.blue)[$U(x)$])
  content((0.03 * sx, 4.9 * sy), anchor: "west", lab(fill: c.orange)[2次まで])
})

#solution([10], level: "kihon", title: [2つの反発する物体のあいだで揺れる玉], aim: [微小振動の角振動数を、微分と展開の2つの道で求め、展開の次の項から、近似を使える範囲まで言うこと。], fuda: "3-11, 2-5", back: [第3巻第11節の平衡点の安定性と微小振動の近似、第2巻第5節の等比級数])[
  #plan[(1) は、$U' = 0$ で平衡点、$U''$ の符号で安定性、$omega = sqrt(U'' \/ m)$ の順に進みます。(2) では、左右の対称から、2つの分数を通分すると $xi$ の2乗だけの式になります。それを等比級数に直すと、2次と4次の項が並んで出てきます。(3) は、玉を少し右へずらして、左右の力のどちらが強くなるかを考えます。]
  #solve[
    #strong[(1)]　$1 \/ (d - x)$ を微分すると、中の関数 $d - x$ の導関数が $-1$ なので、$+1 \/ (d - x)^2$ です。したがって
    $ U'(x) = -alpha / x^2 + alpha / (d - x)^2, quad U''(x) = (2 alpha) / x^3 + (2 alpha) / (d - x)^3 $
    です。$U' = 0$ となるのは $x^2 = (d - x)^2$ のときで、$0 < x < d$ では $x = d - x$、つまり $x = d \/ 2$ です。ここで
    $ U''(d / 2) = 2 times (2 alpha) / (d \/ 2)^3 = (32 alpha) / d^3 > 0 $
    なので、安定です。角振動数は $omega = sqrt(U'' \/ m)$ から求まります。
    #kotae[平衡点は $x = d \/ 2$ で、安定。$omega = sqrt(32 alpha \/ (m d^3))$。]

    #strong[(2)]　$x = d \/ 2 + xi$ とおくと、$d - x = d \/ 2 - xi$ です。通分すると、分子の $xi$ は打ち消し合います。
    $ U = alpha / (d \/ 2 + xi) + alpha / (d \/ 2 - xi) = (alpha d) / (d^2 \/ 4 - xi^2) $
    分子と分母に $4 \/ d^2$ をかけると、問題文の形になります。玉は $0 < x < d$ にあるので $abs(xi) < d \/ 2$ で、$q = 4 xi^2 \/ d^2$ は1より小さくなります。等比級数を使って、$q^2$ の項まで書くと
    $ U = (4 alpha) / d (1 + (4 xi^2) / d^2 + (16 xi^4) / d^4 + dots.c) $
    です。2次の項は $16 alpha xi^2 \/ d^3$ です。これを $(1 \/ 2) U'' xi^2$ と比べると、$U'' = 32 alpha \/ d^3$ となり、(1) と同じ $omega$ が出ます。

    4次の項と2次の項の比は $q = 4 xi^2 \/ d^2$ です。これが 0.01 以下となるのは、$xi^2 <= 0.0025 d^2$ のときです。
    #kotae[2次の項 $16 alpha xi^2 \/ d^3$ から、(1) と同じ $omega = sqrt(32 alpha \/ (m d^3))$。\ 4次の項が2次の項の 1% 以下なのは、$abs(xi) <= 0.05 d$ のとき。]

    #strong[(3)]　玉が真ん中から少し右へずれると、右の物体に近づくので、右の物体からの力のほうが強くなります。反発する力なら、この力が玉を左へ押し戻します。引き寄せる力なら、玉をさらに右へ引き寄せます。左へずれたときも同じように、左へ引き寄せられます。だから、真ん中は不安定です。

    式では、$alpha$ を $-alpha$ に変えることにあたるので、$U''(d \/ 2) = -32 alpha \/ d^3 < 0$ です。ずれは $xi'' = kappa^2 xi$（$kappa = sqrt(32 alpha \/ (m d^3))$）にしたがい、$upright(e)^(kappa t)$ に比例して増えていきます。$U(x)$ のグラフで言えば、谷が上下に裏返って、山になります。
    #kotae[不安定。ずれた側の物体が、玉をさらに強く引き寄せるから。\ ずれは $upright(e)^(kappa t)$（$kappa = sqrt(32 alpha \/ (m d^3))$）で増える。]
  ]
  #zu([2], fig-k10a, [反発力のポテンシャルエネルギー $U(x)$（青）と、2次までの近似 $4 alpha \/ d + 16 alpha xi^2 \/ d^3$（橙の破線）。灰色の帯は $abs(xi) <= 0.05 d$ の範囲で、2つの曲線を見分けられない。])
  #verify(
    unit: [$alpha \/ r^2$ が力なので、$alpha$ の単位は $"N" dot "m"^2 = "kg" dot "m"^3\/"s"^2$ です。$alpha \/ (m d^3)$ の単位は $1\/"s"^2$ となり、その平方根の $omega$ は 1/s です。],
    number: [運動方程式を計算機で細かく追うと、振れ幅 $0.05 d$ のときの周期は、$2 pi \/ omega$ より約 0.8% 短いだけです。振れ幅を $0.2 d$ にすると、約 12% 短くなります。両端の近くで $U$ が放物線より急なので、玉が早く追い返されるからです。],
  )
  #pitfall[
    #slip([$1 \/ (d - x)$ の微分で、中の関数の導関数 $-1$ を落とす], [$d - x$ は、$x$ が増えると減ります。], [$U' = -alpha \/ x^2 - alpha \/ (d - x)^2$ となり、どこでも0になりません。左右から同じように押される真ん中に、つり合いがないのはおかしいとわかります。])
    #slip([4次の項との比を $xi^2 \/ d^2$ と見て、$abs(xi) <= 0.1 d$ とする], [等比級数の $q$ は $4 xi^2 \/ d^2$ で、4 も含みます。], [$xi = 0.1 d$ を $q$ に入れ直すと $4 times 0.01 = 0.04$ で、4% になってしまいます。])
  ]
  #further[玉が安定なのは、直線の上だけを動くと決めたからです。横へ $y$ だけずれると、どちらの物体からの距離も $sqrt(d^2 \/ 4 + y^2)$ に増え、$U = 2 alpha \/ sqrt(d^2 \/ 4 + y^2)$ は下がります。横向きには山の頂上なので、この玉は直線から外へ押し出されてしまいます。]
]
