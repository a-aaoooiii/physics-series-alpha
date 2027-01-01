#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 ε = 0.50 の軌道と、近点・遠点での反作用の力（速度と逆向き、大きさの比 81 : 1。遠点の矢印は見える大きさに描く）
// 右 ℓ が 1、1/2、1/4、1/8、1/16 になったときの軌道（ε = 0.50 (ℓ/ℓ₀)^(3/4)）
#let orbit(ox, l, eps, sc, ..st) = curve(p => (ox + sc * l / (1 + eps * calc.cos(p)) * calc.cos(p), sc * l / (1 + eps * calc.cos(p)) * calc.sin(p)), 0, 2 * calc.pi, n: 160, ..st)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1.4
  // 左
  orbit(0, 1, 0.5, sc, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.17), anchor: "north", lab(size: 8pt)[陽子])
  let rp = sc / 1.5
  let ra = sc / 0.5
  circle((rp, 0), radius: 0.055, fill: c.blue, stroke: none)
    arr((rp, 0), (rp, 0.85), color: c.sub, w: 0.9pt, s: 0.4)
  arr((rp, 0), (rp, -1.05), color: c.red, w: 1.6pt, s: 0.5)
  arr((-ra - 0.1, 0), (-ra - 0.1, -0.45), color: c.sub, w: 0.9pt, s: 0.4)
  arr((-ra - 0.1, 0), (-ra - 0.1, 0.38), color: c.red, w: 0.7pt, s: 0.35)
  circle((-ra, 0), radius: 0.055, fill: c.blue, stroke: none)
  content((rp + 0.1, 0.72), anchor: "west", lab(size: 8pt, fill: c.sub)[速度])
  content((rp + 0.1, -0.8), anchor: "west", lab(size: 8pt, fill: c.red)[反作用の力])
  content((rp + 0.1, 0.0), anchor: "west", lab(size: 8pt, fill: c.blue)[近点])
  content((-ra - 0.24, 0.0), anchor: "east", lab(size: 8pt, fill: c.blue)[遠点])
  // 右
  let ox = 7.6
  let ls = (1, 0.5, 0.25, 0.125, 0.0625)
  let ws = (1.3pt, 1.1pt, 1.0pt, 0.9pt, 0.8pt)
  for (l, w) in ls.zip(ws) {
    orbit(ox, l, 0.5 * calc.pow(l, 0.75), sc, stroke: (paint: if l == 1 { c.blue } else { c.orange }, thickness: w))
  }
  circle((ox, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((ox - 2.0, 1.4), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$epsilon = 0.50$])
  line((ox - 0.02, -0.08), (ox + 0.75, -1.5), stroke: (paint: c.orange, thickness: 0.4pt))
  content((ox + 0.78, -1.5), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$epsilon = 0.063$])
})

#solution([4], level: "hatten", title: [楕円軌道は、光を出しながらどう変わるか], aim: [反作用の力の仕事とトルクから、エネルギーと角運動量の変化を別々に求め、軌道の「大きさ」と「形」がどう変わるかを読みとること。], fuda: "28-4, 28-5, 28-8, 6-6", back: [第5節のラーモアの公式と例題の円軌道、第8節の反作用の力と部分積分、第6巻第6節の軌道の方程式と離心率])[
  #plan[
    楕円の大きさと形は、$E$ と $L$ の2つで決まります。円ならエネルギーだけで済みますが、形の変化を知るには、角運動量の変化も要ります。エネルギーは反作用の力の仕事から、角運動量はトルクから求めます。

    どちらも時間での積分なので、$L = m r^2 dot(phi)$ を使って、角 $phi$ の積分に直します。最後に、$epsilon^2$ の式の両辺の変化をとります。
  ]
  #solve[
    #strong[(1)]　#strong[エネルギー]　反作用の力 $m tau dot(bold(a))$ が1周でする仕事が $Delta E$ です。部分積分で、$dot(bold(a))$ の微分を $bold(v)$ の側へ移します。1周で運動の状態がもとに戻るので、角かっこの項は0です。
    $ Delta E = integral.cont m tau dot(bold(a)) dot bold(v) dif t = m tau [bold(a) dot bold(v)] - m tau integral.cont bold(a) dot bold(a) dif t = -m tau integral.cont a^2 dif t $
    これは、ラーモアの公式の放射電力 $m tau a^2$ を、1周で合計したものにマイナスをつけた値です。加速度の大きさは、引力から $a = kappa \/ (m r^2)$ です。

    角運動量は $L = m r^2 dot(phi)$ なので、$upright(d) t = (m r^2 \/ L) dif phi$ です。これで時間の積分を角の積分に直し、$1 \/ r = (1 + epsilon cos phi) \/ ell$ を入れます。
    $ integral.cont a^2 dif t = integral_0^(2 pi) kappa^2 / (m^2 r^4) (m r^2) / L dif phi = kappa^2 / (m L) integral_0^(2 pi) (dif phi) / r^2 = kappa^2 / (m L ell^2) integral_0^(2 pi) (1 + epsilon cos phi)^2 dif phi $
    $(1 + epsilon cos phi)^2 = 1 + 2 epsilon cos phi + epsilon^2 cos^2 phi$ を1周で積分すると、$cos phi$ の項は0、$cos^2 phi$ の項は $pi$ なので、$2 pi + pi epsilon^2$ です。これで $Delta E$ が決まります。
    $ Delta E = -(2 pi tau kappa^2) / (L ell^2) (1 + epsilon^2 / 2) $

    #strong[角運動量]　角運動量の変わる割合は、力のトルクです。引力は陽子を向くのでトルクは0で、残るのは反作用の力のトルクです。積の微分の公式を使って書き直します。
    $ bold(r) times m tau dot(bold(a)) = m tau [(dif) / (dif t) (bold(r) times bold(a)) - bold(v) times bold(a)] $
    加速度は陽子を向くので $bold(r) times bold(a) = bold(0)$ で、第1項は消えます。第2項に $bold(a) = -(kappa \/ (m r^3)) bold(r)$ を入れます。$bold(L) = m bold(r) times bold(v)$ なので、$bold(v) times bold(r) = -bold(L) \/ m$ です。
    $ -m tau bold(v) times bold(a) = (tau kappa) / r^3 bold(v) times bold(r) = -(tau kappa) / (m r^3) bold(L) $
    トルクは、いつも $bold(L)$ と逆向きです。同じように角の積分に直して、1周で合計します。
    $ Delta L = -integral_0^(2 pi) (tau kappa L) / (m r^3) (m r^2) / L dif phi = -tau kappa integral_0^(2 pi) (dif phi) / r = -(tau kappa) / ell integral_0^(2 pi) (1 + epsilon cos phi) dif phi = -(2 pi tau kappa) / ell $

    #kotae[$Delta E = -(2 pi tau kappa^2 \/ (L ell^2))(1 + epsilon^2 \/ 2)$、$Delta L = -2 pi tau kappa \/ ell$。]

    #strong[(2)]　$epsilon^2 = 1 + (2 \/ (m kappa^2)) E L^2$ の両辺の、1周での変化をとります。変化は小さいので、$E$ の変化による分と $L$ の変化による分を足せば十分です。
    $ 2 epsilon Delta epsilon = 2 / (m kappa^2) (L^2 Delta E + 2 E L Delta L) $

    #strong[第1項]　(1) の2つの式を比べると、$Delta E = (kappa \/ (L ell))(1 + epsilon^2 \/ 2) Delta L$ です。$ell = L^2 \/ (m kappa)$ から $m kappa ell = L^2$ となることも使います。
    $ (2 L^2) / (m kappa^2) Delta E = (2 L) / (m kappa ell) (1 + epsilon^2 / 2) Delta L = (2 + epsilon^2) (Delta L) / L $

    #strong[第2項]　問題文の式から $2 E L^2 \/ (m kappa^2) = epsilon^2 - 1$ です。
    $ (4 E L) / (m kappa^2) Delta L = 2 (epsilon^2 - 1) (Delta L) / L $

    2つを足すと、定数の2が消えて、$epsilon^2$ に比例する項だけが残ります。
    $ 2 epsilon Delta epsilon = (2 + epsilon^2 + 2 epsilon^2 - 2) (Delta L) / L = 3 epsilon^2 (Delta L) / L quad "より" quad (Delta epsilon) / epsilon = 3 / 2 (Delta L) / L $

    1周ごとの変化はとても小さいので、続けて積み重ねると、微分の関係 $upright(d) epsilon \/ epsilon = (3 \/ 2) dif L \/ L$ とみなせます。積分すると $ln epsilon = (3 \/ 2) ln L + "一定"$ で、$epsilon$ は $L^(3 \/ 2)$ に比例します。$ell$ は $L^2$ に比例するので、$L$ は $ell^(1 \/ 2)$ に比例し、次の関係が得られます。
    $ epsilon prop ell^(3 \/ 4) $
    $Delta L < 0$ なので、$ell$ も $epsilon$ も減っていきます。軌道は、縮みながら円に近づきます。

    $ell$ が $1 \/ 16$ になると、$(1 \/ 16)^(3 \/ 4) = (1 \/ 2)^3 = 1 \/ 8$ なので、$epsilon = 0.50 \/ 8 = 0.0625 approx 0.063$ です（図1の右）。

    #zu([1], fig1, [左：$epsilon = 0.50$ の軌道と、反作用の力（赤）。近点では遠点の81倍の強さで、遠点の矢印は見える大きさに描いてある。右：$ell$ がはじめの1倍、$1 \/ 2$、$1 \/ 4$、$1 \/ 8$、$1 \/ 16$ になったときの軌道。黒い点は陽子。])

    #kotae[$Delta epsilon \/ epsilon = (3 \/ 2) Delta L \/ L$、$epsilon prop ell^(3 \/ 4)$（軌道は縮みながら円に近づく）。$ell$ が $1 \/ 16$ のとき $epsilon approx 0.063$。]

    #strong[(3)]　#strong[近点と遠点の力]　$bold(a) = -(kappa \/ (m r^3)) bold(r)$ を時刻で微分します。近点と遠点では $r$ の変わる割合が0なので、微分されるのは $bold(r)$ だけです。
    $ m tau dot(bold(a)) = -(tau kappa) / r^3 bold(v) $
    反作用の力は、どちらの点でも速度と逆向きで、ブレーキとしてはたらきます。どちらの点でも速度は $bold(r)$ に垂直で、速さは $v = L \/ (m r)$ なので、力の大きさは $tau kappa L \/ (m r^4)$ で、$r^4$ に反比例します。

    $epsilon = 0.50$ では、遠点までの距離 $ell \/ (1 - epsilon)$ は、近点までの距離 $ell \/ (1 + epsilon)$ の3倍です。近点でのブレーキは、遠点の $3^4 = 81$ 倍も強くなります。

    近点で速さを落とした電子は、そこから前ほど遠くまで行けないので、向かい側の遠点が近づきます。遠点でのブレーキは、逆に近点を近づけますが、ずっと弱い力です。そのため、遠点までの距離のほうが、近点までの距離より速く縮み、2つの距離の比が1に近づきます。これが、軌道が丸くなるしくみです。

    #strong[円とみてよいとき]　(2) の関係から、$epsilon = 0$ なら $Delta epsilon = 0$ で、円はずっと円のままです。はじめから少しつぶれていても、つぶれ方は縮むにつれて小さくなり、大きくなることはありません。だから、はじめの離心率が小さければ、つぶれるまで「いつもほぼ円」とみてかまいません。

    はじめの離心率が $0.5$ のように大きいと、縮んだあとは円に近くても、時間の見積もりはずれます。縮み方は小さい軌道ほど速く、時間のほとんどは、軌道がまだ大きくつぶれているはじめのころに使われるからです。

    #kotae[反作用の力は速度と逆向きのブレーキで、近点でずっと強い（$epsilon = 0.50$ で81倍）。だから遠点が近づく。\ 円とみてよいのは、はじめの離心率が小さいとき（ずれは縮むにつれて減る）。]
  ]
  #verify(
    unit: [$kappa$ は J·m、$tau$ は s なので、$tau kappa \/ ell$ は J·s で、角運動量の単位です。$tau kappa^2 \/ (L ell^2)$ は $"s" times ("J" dot "m")^2 \/ ("J" dot "s" dot "m"^2) = "J"$ で、エネルギーです。],
    limit: [$epsilon = 0$ では $Delta E \/ Delta L = kappa \/ (L ell)$ です。いっぽう、問題文の式で $epsilon = 0$ とすると、円軌道のエネルギーは $E = -m kappa^2 \/ (2 L^2)$ です。これを $L$ で微分した $m kappa^2 \/ L^3$ も、同じ $kappa \/ (L ell)$ です。円は円のまま縮むという結論と合います。],
    number: [高校物理のボーア模型の半径 $5.3 times 10^(-11)$~m の円軌道では、角速度が $4.1 times 10^16$~rad/s です。1周で $abs(Delta L) \/ L = 2 pi omega tau approx 1.6 times 10^(-6)$ しか変わらないので、「もとの楕円の上で計算してよい」という仮定は、とてもよく成り立ちます。],
  )
  #pitfall[
    #slip([引力は陽子を向くので角運動量は保存するとして、$Delta L = 0$ とする], [引力のトルクは0ですが、反作用の力は陽子を向いていません。], [$epsilon^2$ の変化が $2 L^2 Delta E \/ (m kappa^2)$ だけになり、負です。円軌道（$epsilon = 0$）から始めると $epsilon^2$ が負になってしまい、おかしいと気づけます。])
    #slip([反作用の力を、どこでも同じ係数の、速度に比例する摩擦の力 $-beta bold(v)$ とみる], [ばねの振動では $dot(bold(a)) = -omega_0^2 bold(v)$ でしたが、楕円では係数 $tau kappa \/ r^3$ が場所によって変わります。], [$Delta epsilon = 0$ となり、楕円は同じ形のまま縮むという、違う結論になります。円軌道では $r$ が一定で正しい値が出るので、円だけを調べていると気づけません。])
    #slip([1周の合計を、「角 $phi$ についての平均」×「1周の時間」で求める], [電子は近点の近くを速く、遠点の近くをゆっくり通るので、同じ角でも時間が違います。], [$epsilon = 0.50$ では $Delta E$ が正しい値の約2.4倍になります。$epsilon = 0$ では同じ値なので、円に戻る確かめでは気づけません。$upright(d) t = (m r^2 \/ L) dif phi$ の $r^2$ を落としていないかを見直します。])
  ]
  #further[
    $L$ の減り方を1周の時間で割ると、$ell$ の減る速さは、同じ $ell$ の円の $(1 - epsilon^2)^(3 \/ 2)$ 倍とわかります。つぶれるまでの時間は、はじめの離心率が 0.10 なら、同じ $ell$ の円の約1.01倍、0.50 なら約1.3倍です。地球のまわりを回る人工衛星も、近点だけでうすい空気の抵抗を受けると、同じしくみで軌道が丸くなります。
  ]
]
