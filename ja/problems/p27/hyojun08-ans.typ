#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 球面を R で輪に分ける。(b) 波の振れ幅 |ψ|/a（ka = π と π/2）
#let fig-ring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  let al = 50deg
  let rp = 2.7
  let q = (R * calc.cos(al), R * calc.sin(al))
  circle((0, 0), radius: R, fill: c.gray-l, stroke: 1pt + c.blue)
  // 輪（α が一定の円を、少し斜めから見た形）
  line(..range(0, 41).map(i => { let t = i * 9deg; (R * calc.cos(al) + 0.14 * calc.cos(t), R * calc.sin(al) * calc.sin(t)) }), close: true, stroke: 1.6pt + c.orange)
  line((0, 0), (rp, 0), stroke: 0.7pt + c.ink)
  line((0, 0), q, stroke: 0.7pt + c.ink)
  line(q, (rp, 0), stroke: 1pt + c.red)
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  circle((rp, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle(q, radius: 0.055, fill: c.orange, stroke: none)
  arc((0, 0), start: 0deg, stop: al, radius: 0.3, anchor: "origin", stroke: 0.6pt + c.ink)
  content((0.42, 0.24), lab(size: 8pt)[$alpha$])
  content((0.2, 0.62), anchor: "east", lab(size: 8.5pt)[$a$])
  content((1.8, -0.07), anchor: "north", lab(size: 8.5pt)[$r$])
  content((1.85, 0.5), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$R$])
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
})
#let fig-amp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 2.1
  let j(x) = if x < 0.0001 { 1.0 } else { calc.sin(x) / x }
  rect((0, 0), (sx, 1.08 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x0: 0, x1: 3.2, y0: 0, y1: 1.05, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [$r \/ a$], yl: [$abs(psi) \/ a$], pad: 0.25)
  let k1 = calc.pi / 2
  fplot(x => j(k1 * x), 0, 1, sx: sx, sy: sy, n: 40, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(x => 1 / (k1 * x), 1, 3.2, sx: sx, sy: sy, n: 60, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(x => j(calc.pi * x), 0, 1, sx: sx, sy: sy, n: 40, stroke: 1.5pt + c.blue)
  line((sx, 0), (3.2 * sx, 0), stroke: 2pt + c.blue)
  content((1.75 * sx, 0.44 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$k a = pi \/ 2$])
  content((1.7 * sx, 0.06 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$k a = pi$（外は0）])
})
#let fig-sph = grid(columns: (auto, auto), column-gutter: 20pt, row-gutter: 5pt, align: center + bottom,
  fig-ring, fig-amp, lab(size: 8pt)[(a) 距離 $R$ が同じ点の輪], lab(size: 8pt)[(b) 波の振れ幅（灰色は球の中）])

#solution([8], level: "hyojun", title: [鳴っているのに、外には聞こえない球], aim: [面に広がった源を、つなぎの条件と、点の源の重ね合わせの2つの道で解くこと。外の波が消える理由を、定在波と打ち消し合いの両方で説明すること。], fuda: "27-3, 27-5, 27-7, 17-6", back: [第3節の $j_0$、第5節のつなぎの条件、第7節の外へ向かう球面波、第17巻第6節の面をはさむ跳び])[
  #plan[
    源のないところでは、$r psi$ が $sin k r$、$cos k r$、$ee^(ii k r)$ の形になります。中では中心で有限なもの、外では外へ向かうものを選び、残る2つの定数を球面の2つの条件で決めます。(2) では、角の代わりに距離 $R$ を変数にすると、$R$ が約分されて、積分が指数関数だけになります。
  ]
  #solve[
    #strong[(1)]　方程式の両辺を、球面をはさむ短い区間 $a - epsilon < r < a + epsilon$ で積分します。デルタ関数の積分は1なので、右辺は $-1$ です。左辺は、$nabla^2 psi = (1 \/ r) (r psi)'' = psi'' + 2 psi' \/ r$ と $k^2 psi$ の和です。$psi$ と $psi'$ が有限なら、$2 psi' \/ r$ と $k^2 psi$ の積分は、区間の幅とともに0になります。残るのは $psi''$ の積分、つまり $psi'$ の跳びなので、$psi'$ は $-1$ だけ跳びます。

    もし $psi$ 自身が跳ぶと、$psi''$ にはデルタ関数の導関数が現れ、右辺と合いません。だから、$psi$ はつながります。

    源のないところでは $(r psi)'' + k^2 (r psi) = 0$ です。中では、$r -> 0$ で有限な $r psi prop sin k r$、外では、外へ向かう $r psi prop ee^(ii k r)$ を選びます。
    $ psi_"中" = A (sin k r) / r, quad psi_"外" = B (ee^(ii k r)) / r $

    $psi$ がつながるので、$r = a$ で $A sin k a = B ee^(ii k a)$ です。次に $(r psi)' = psi + r psi'$ の跳びを見ます。$psi$ は跳ばず、$psi'$ は $-1$ だけ跳ぶので、$(r psi)'$ の跳びは $-a$ です。
    $ ii k B ee^(ii k a) - k A cos k a = -a $
    1つめの式から $B ee^(ii k a) = A sin k a$ を入れます。
    $ k A (ii sin k a - cos k a) = -a $
    かっこの中は $-(cos k a - ii sin k a) = -ee^(-ii k a)$ なので、$A = a ee^(ii k a) \/ k$ です。1つめの式に戻すと、$B = a sin k a \/ k$ です。
    #kotae[外：$psi = (a sin k a \/ k) thin ee^(ii k r) \/ r$。中：$psi = a ee^(ii k a) sin k r \/ (k r)$。]

    #strong[(2)]　調べる点と中心を結ぶ直線を軸にして、球面の上の点の角を $alpha$ とします（図1 (a)）。距離 $R$ は、余弦定理で決まります。
    $ R^2 = r^2 + a^2 - 2 r a cos alpha $
    $r$ と $a$ は決まった数なので、両辺を微分すると $2 R dif R = 2 r a sin alpha dif alpha$ です。角 $alpha$ から $alpha + dif alpha$ までの輪は、半径 $a sin alpha$、幅 $a dif alpha$ なので、面積は次のとおりです。
    $ dif S = 2 pi a sin alpha dot a dif alpha = 2 pi a^2 sin alpha dif alpha = (2 pi a R dif R) / r $
    輪の上の点は、どれも調べる点から距離 $R$ にあります。点の源の波を重ねると、$R$ が約分されます。
    $ psi = integral (ee^(ii k R)) / (4 pi R) dif S = a / (2 r) integral ee^(ii k R) dif R $

    $R$ の範囲は、いちばん近い点からいちばん遠い点までです。外の点（$r > a$）では $r - a$ から $r + a$ まで、中の点（$r < a$）では $a - r$ から $a + r$ までです。
    $ psi_"外" = a / (2 r) dot (ee^(ii k (r + a)) - ee^(ii k (r - a))) / (ii k) = (a ee^(ii k r)) / (2 r) dot (2 ii sin k a) / (ii k) = (a sin k a) / k dot (ee^(ii k r)) / r $
    $ psi_"中" = a / (2 r) dot (ee^(ii k (a + r)) - ee^(ii k (a - r))) / (ii k) = a ee^(ii k a) (sin k r) / (k r) $
    どちらも (1) と同じです。
    #kotae[$dif S = 2 pi a R dif R \/ r$ から $psi = (a \/ (2 r)) integral ee^(ii k R) dif R$。\ 外は $r - a <= R <= r + a$、中は $a - r <= R <= a + r$ で、(1) と一致する。]

    #strong[(3)]　$k a = n pi$ では $sin k a = 0$ なので、外の $psi$ はどこでも0です。

    #strong[中の波の形から]：中の波は $j_0 (k r) = sin k r \/ (k r)$ の形で、$r = a$ でちょうど0になります。球面で0になる定在波が、中に立っているのです（図1 (b) の青い線）。球面での傾きは、中の式を $r$ で微分して $r = a$ とおくと $ee^(ii n pi) cos n pi = 1$ です。外の波が0なら、傾きは1から0へ、$-1$ だけ跳びます。源に求められた跳びは、中の定在波が止まるところでちょうど作られていて、外の波は要りません。

    #strong[$R$ の範囲から]：外のどの点から見ても、源までの距離 $R$ は $r - a$ から $r + a$ まで、同じ重みで一様に並びます。その幅は $2 a$ です。波長は $2 pi \/ k = 2 a \/ n$ なので、幅は波長のちょうど $n$ 倍です。どの位相の波も同じだけ届くので、全部打ち消し合います。$r$ が変わっても、幅は変わりません。だから、外のどこでも聞こえません。

    いちばん低いのは $n = 1$ で、波長が直径 $2 a$ に等しいときです。
    $ f = c / (2 a) = (340 "m/s") / (0.34 "m") = 1000 "Hz" $
    #kotae[中には、球面で0になる定在波が立ち、それだけで傾きの跳びがまかなえる。\ 外の点からは、源までの距離が波長の整数倍の幅に一様に並び、打ち消し合う。いちばん低いのは 1000 Hz。]

    #strong[(4)]　強さ $4 pi a^2$ の点の源の波は $4 pi a^2 times ee^(ii k r) \/ (4 pi r) = a^2 ee^(ii k r) \/ r$ です。(1) の外の波を、これで割ります。
    $ (a sin k a) / k dot 1 / a^2 = (sin k a) / (k a) = j_0 (k a) $
    振れ幅の比は、この絶対値です。$k a -> 0$ では1に近づき、波長に比べて小さな球は、点の源と区別がつきません。$k a = pi \/ 2$ では $2 \/ pi approx 0.64$ 倍です。
    #kotae[$abs(sin k a \/ (k a))$ 倍。$k a -> 0$ で1倍、$k a = pi \/ 2$ で $2 \/ pi approx 0.64$ 倍（$k a = pi$ で0）。]
  ]
  #zu([1], fig-sph, [(a) 調べる点から距離 $R$ にある球面の上の点は、輪になって並ぶ。(b) 波の振れ幅。$k a = pi$（青）では、球面でちょうど0になる定在波が中に立ち、外は0。$k a = pi \/ 2$（橙の破線）では、外へも波が出る。])
  #verify(
    unit: [右辺の $delta(r - a)$ は 1/m で、左辺の $nabla^2 psi$ は $psi$ を m² で割ったものなので、$psi$ の単位は m です。$a sin k a \/ (k r)$ は、$k r$ に単位がないので m で、合っています。],
    limit: [$omega -> 0$（$k -> 0$）では、外は $a^2 \/ r$、中は $a$ で一定です。一様に帯電した球面のポテンシャルが、外で $1 \/ r$ に比例し、中で一定であることと同じ形です。],
    number: [$k a = pi \/ 2$、$r = 2 a$ の点で、球面を細かく分けて点の源の波を計算機で足すと、振れ幅は $0.318 a$ です。(1) の式の $a \/ (k r) = a \/ pi approx 0.318 a$ と一致します。],
  )
  #pitfall[
    #slip([$(r psi)'$ の跳びを $-1$ とする], [跳びが $-1$ なのは $psi'$ です。$(r psi)'$ では $r = a$ がかかります。], [外の波が $sin k a thin ee^(ii k r) \/ (k r)$ になり、$k a -> 0$ で $a \/ r$ です。単位が m でなくなり、強さが面積に比例しないことで気づけます。])
    #slip([中の点でも、$R$ を $r - a$ から積分する], [$r < a$ では $r - a$ は負で、距離になりません。いちばん近い点までは $a - r$ です。], [中の波が $a sin k a thin ee^(ii k r) \/ (k r)$ になり、中心で限りなく大きくなります。源のない中心で、そうなるはずはありません。])
    #slip([(3) を「源が出す波が弱くなった」と考える], [源の強さは変わっていません。外で打ち消し合っているだけです。], [中の波の振れ幅は、中心で $a$ のままです。球面の半分だけを鳴らせば、外にも聞こえます。])
  ]
  #further[
    $j_0 (k a)$ は、球面の上の源を、波数 $k$ の波で見たときの「見え方」を表す数です。球に限らず、源の広がりが波長に近くなると、源の各点からの波が打ち消し合い、点の源より弱く見えます。この考え方は、散乱の計算（第44巻第8節「ボルン近似」）でも使います。
  ]
]
