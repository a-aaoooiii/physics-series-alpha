#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左＝貼りついているとき（球面だけが押される）、右＝水がしみこんだとき（平らな面も下から押される）
#let fig-press = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.1
  let dome(ox, oy) = line(..range(37).map(i => (ox + a * calc.cos(i * 5deg), oy + a * calc.sin(i * 5deg))), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt))
  let floor(ox) = {
    line((ox - 2.2, 0), (ox + 2.2, 0), stroke: (paint: c.ink, thickness: 1.2pt))
    for i in range(0, 18) { line((ox - 1.95 + 0.25 * i, 0), (ox - 2.1 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  }
  // 圧力の矢印の長さ：深いほど長い（違いは大きく誇張）
  let len(z) = 0.62 - 0.2 * z / a
  let press(ox, oy) = for k in range(0, 9) {
    let th = 10deg + k * 20deg
    let (ux, uz) = (calc.cos(th), calc.sin(th))
    let l = len(a * uz)
    arr((ox + (a + 0.04 + l) * ux, oy + (a + 0.04 + l) * uz), (ox + (a + 0.04) * ux, oy + (a + 0.04) * uz), color: c.blue, w: 1pt)
  }
  floor(0)
  dome(0, 0)
  press(0, 0)
  arr((0, 0.85), (0, 0.12), color: c.red, w: 2pt, s: 0.7)
  content((0.12, 0.5), anchor: "west", lab(size: 8pt, fill: c.red)[合計])
  content((0, -0.32), anchor: "north", lab(size: 8pt)[貼りついているとき])
  let ox = 6.2
  floor(ox)
  rect((ox - 2.2, 0.02), (ox + 2.2, 0.62), fill: c.blue-l, stroke: none)
  dome(ox, 0.62)
  press(ox, 0.62)
  for x in (-0.85, -0.42, 0, 0.42, 0.85) { arr((ox + x, 0.04), (ox + x, 0.6), color: c.blue, w: 1pt) }
  arr((ox, 0.95), (ox, 1.3), color: c.red, w: 2pt, s: 0.7)
  content((ox + 0.12, 1.12), anchor: "west", lab(size: 8pt, fill: c.red)[合計])
  content((ox, -0.32), anchor: "north", lab(size: 8pt)[水がしみこんだとき])
})

#solution([3], level: "hyojun", title: [プールの底に貼りついた半球], aim: [場所で変わる圧力の力を、曲がった面の面積分で足し合わせること。閉じた面と閉じていない面の違いを、ガウスの定理で説明すること。], fuda: "15-2, 15-4, 15-5", back: [第2節の閉じた面の流束、第4節のガウスの定理、第5節の球面の面要素])[
  #plan[
    力は面のかけらごとに向きが違うので、成分に分けて足します。鉛直な成分は $-p hat(bold(n))$ の $z$ 成分で、球面の面要素を使えば、角 $theta$ の積分1つになります。この足し算は「場 $(0, 0, p)$ の流束」と同じ形です。そこで、平らな面でふたをして閉じた面にすると、ガウスの定理で、答えの2つの項の意味が見えてきます。
  ]
  #solve[
    #strong[(1)]　球面の上の点を、球座標の角 $theta$（$0 <= theta <= pi \/ 2$）と方位角 $phi$ で表します。外向きの法線と面要素は
    $ hat(bold(n)) = (sin theta cos phi, sin theta sin phi, cos theta), quad dif S = a^2 sin theta dif theta dif phi $
    で、高さは $z = a cos theta$ です。

    圧力 $p$ は高さだけで決まるので、$phi$ によりません。水平な成分には $cos phi$ か $sin phi$ がかかっていて、$phi$ を0から $2 pi$ まで積分すると0になります。同じ高さの、向かい合うかけらどうしの、逆向きの力が打ち消し合うからです。

    鉛直な成分は、$-p hat(bold(n)) dif S$ の $z$ 成分 $-p cos theta dif S$ を足したものです。被積分関数は $phi$ によらないので、$phi$ の積分は $2 pi$ をかけるだけです。
    $ F_z = -2 pi a^2 integral_0^(pi \/ 2) [p_0 + rho g H - rho g a cos theta] cos theta sin theta dif theta $
    ここで、$cos theta$ をひとかたまりと見ると、次の2つの積分がわかります。
    $ integral_0^(pi \/ 2) cos theta sin theta dif theta = [- (cos^2 theta) / 2]_0^(pi \/ 2) = 1 / 2, quad integral_0^(pi \/ 2) cos^2 theta sin theta dif theta = [- (cos^3 theta) / 3]_0^(pi \/ 2) = 1 / 3 $
    これを入れます。
    $ F_z = -2 pi a^2 [(p_0 + rho g H) / 2 - (rho g a) / 3] = - pi a^2 (p_0 + rho g H) + 2 / 3 pi a^3 rho g $
    #kotae[水平な成分は、向かい合うかけらで打ち消し合って0。\ $F_z = -pi a^2 (p_0 + rho g H) + (2 \/ 3) pi a^3 rho g$。]

    #strong[(2)]　底での圧力は $p_0 + rho g H = 1.0 times 10^5 + 1.96 times 10^4 = 1.196 times 10^5$~Pa です。2つの項を別々に計算します。
    $ pi a^2 (p_0 + rho g H) &= 3.14 times 0.30^2 times 1.196 times 10^5 approx 3.38 times 10^4 "N" \
      2 / 3 pi a^3 rho g &= 2 / 3 times 3.14 times 0.30^3 times 9.8 times 10^3 approx 5.5 times 10^2 "N" $
    引き算をして、$F_z approx -3.3 times 10^4$~N です。マイナスなので、下向きです。$g$ で割ると、$3.3 times 10^4 \/ 9.8 approx 3.4 times 10^3$~kg です。
    #kotae[$F_z approx -3.3 times 10^4$~N（下向き）。約 $3.4 times 10^3$~kg（3.4 t）の物体の重さにあたる。]

    #strong[(3)]　球面の上で $bold(A) dot hat(bold(n)) = p cos theta$ なので、(1) の $F_z$ は、$bold(A)$ が球面を外向きに通る流束に、マイナスをつけたものです。平らな面を加えて閉じた面にし、ガウスの定理を使います。

    平らな面は $z = 0$ にあり、外向きの法線は $-bold(e)_z$ です。そこでは $p = p_0 + rho g H$ で一定なので、流束は $-pi a^2 (p_0 + rho g H)$ です。発散は $op("div") bold(A) = upright(d) p \/ upright(d) z = -rho g$ で、半球の体積は $V = (2 \/ 3) pi a^3$ です。球面の流束を $Phi$ とすると
    $ Phi - pi a^2 (p_0 + rho g H) = -rho g V quad "より" quad F_z = -Phi = -pi a^2 (p_0 + rho g H) + rho g V $
    で、(1) と一致します。

    2つ目の項 $rho g V$ は、発散の体積積分から来ています。閉じた面の全体が水に押されていれば、これだけが残ります。押しのけた水の重さ、つまり浮力です。

    1つ目の項は、平らな面の分です。もし平らな面も水に触れていれば、水はそこを上向きに $pi a^2 (p_0 + rho g H)$ の力で押します。貼りついた半球にはその力がないので、浮力から、その分が引かれています。
    #kotae[体積の項は、面の全体が水に押されるときの浮力。円板の項は、平らな面を水が押し上げる力が欠けている分。]

    #strong[(4)]　層はごく薄いので、そこでの圧力は $p_0 + rho g H$ とみなせます。平らな面は、上向きに $pi a^2 (p_0 + rho g H)$ の力で押されるようになります。(1) の $F_z$ に足すと、円板の項がちょうど打ち消されて
    $ F_z + pi a^2 (p_0 + rho g H) = 2 / 3 pi a^3 rho g approx 5.5 times 10^2 "N" $
    だけが残ります。力は、下向きの $3.3 times 10^4$~N から、上向きの $5.5 times 10^2$~N に変わります（図2）。

    浮力の式は、閉じた面の全体で圧力の力を足して、ガウスの定理で体積積分に直したものです。だから、水の中の物体で使えるのは、表面の全部が水に触れて、押されているときだけです。底や壁に貼りついて水の入らない面があると、その面の分だけ、答えが違ってきます。

    水に浮かぶ物体では、水面より上の面を、空気が圧力 $p_0$ で押しています。$p_0$ は一様なので、そこでは発散が0です。体積積分に残るのは水の中の部分だけで、「押しのけた水の重さ」という式は、このときも使えます。
    #kotae[上向き $5.5 times 10^2$~N に変わる。浮力の式が使えるのは、表面のどこも、水（水面より上では空気）に押されているとき。貼りついた面があると使えない。]

    #zu([2], fig-press, [水が半球を押す力（青。深いほど長く、違いは誇張して描いた）と、その合計の向き（赤）。左：平らな面には水の力がはたらかず、合計は下向き。右：平らな面も下から押されて、合計は上向きになる。])
  ]
  #verify(
    unit: [Pa = N/m² なので、$pi a^2 p_0$ は N です。$rho g$ は (kg/m³)×(m/s²) = N/m³ で、体積をかけると N になります。],
    limit: [$rho -> 0$ とすると、圧力はどこでも $p_0$ になり、$F_z -> -pi a^2 p_0$ です。一様な圧力が球面を押す力は、球面を真上から見た影の面積 $pi a^2$ に圧力をかけたものだ、という流束の見方と合います。],
    number: [球面の上の圧力は、てっぺん（$z = a$）の $1.17 times 10^5$~Pa と、ふちの $1.20 times 10^5$~Pa のあいだです。影の面積 0.283 m² をかけると、力の大きさは約 $3.30 times 10^4$~N と約 $3.38 times 10^4$~N のあいだになるはずで、(2) の値を3けたで書いた $3.33 times 10^4$~N は、その中にあります。],
  )
  #pitfall[
    #slip([水中だからと、はじめから浮力の式を使い、上向き $5.5 times 10^2$~N と答える], [平らな面には水が触れていないので、押し上げる力がありません。], [圧力の力は、球面のどこでも、上向きの成分をもちません。それを足した (1) が、上向きになるはずがありません。])
    #slip([$cos theta$ をかけずに、圧力に球面の面積 $2 pi a^2$ をかける], [力は面に垂直で、向きがかけらごとに違います。鉛直な成分だけを足さなければなりません。], [球面での平均の圧力 $1.18 times 10^5$~Pa をかけると約 $6.7 times 10^4$~N で、本当の値の2倍ほどです。下向きに押せる面積は、真上から見た影の $pi a^2$ しかないので、大きすぎます。])
    #slip([「気圧はどこでもかかるから」と、$p_0$ を落とす], [気圧の分が打ち消し合うのは、平らな面も同じように押されているときです。], [下向き $5.0 times 10^3$~N と、本当の値の7分の1ほどになります。底での圧力 $1.2 times 10^5$~Pa の大部分は気圧なので、落とすと力のけたが変わってしまいます。])
  ]
  #further[
    (4) の結果は、物体の形によりません。どんな形の閉じた面でも、$op("div") bold(A) = -rho g$ を体積で積分すると $-rho g V$ になるからです。水をはった風呂の栓を抜くときに力が要るのは、(1) と同じように、栓の下の面を水が押し上げていないためです（下の管の空気が押すので、気圧の分は打ち消し合います）。
  ]
]
