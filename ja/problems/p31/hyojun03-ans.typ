#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：E·B の符号の地図。球の半径 a = 0.75、電荷は z = ±1.6。色は式から計算した符号（橙＝正、青＝負）
#let fig-sign = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, h) = (0.75, 1.6)
  let eb(s, z) = {
    let r1 = calc.pow(s * s + (z - h) * (z - h) + 1e-6, 1.5)
    let r2 = calc.pow(s * s + (z + h) * (z + h) + 1e-6, 1.5)
    let (es, ez) = (s / r1 - s / r2, (z - h) / r1 - (z + h) / r2)
    let r = calc.sqrt(s * s + z * z)
    if r < a { return 2 * ez }
    let k = calc.pow(a / r, 3)
    es * 3 * s * z / (r * r) * k + ez * (3 * z * z / (r * r) - 1) * k
  }
  let (xm, zm, dz, dx) = (2.7, 2.4, 0.06, 0.03)
  for i in range(int(2 * zm / dz)) {
    let z = -zm + (i + 0.5) * dz
    let start = 0.0
    let sg = eb(0.001, z) > 0
    let n = int(xm / dx)
    for j in range(1, n + 1) {
      let s = j * dx
      let now = eb(s, z) > 0
      if now != sg or j == n {
        let col = if sg { rgb("#f8dcbd") } else { rgb("#cfe0f3") }
        rect((start, z - dz / 2), (s, z + dz / 2 + 0.01), fill: col, stroke: 0.3pt + col)
        rect((-s, z - dz / 2), (-start, z + dz / 2 + 0.01), fill: col, stroke: 0.3pt + col)
        start = s
        sg = now
      }
    }
  }
  circle((0, 0), radius: a, stroke: 1.1pt + c.blue)
  circle((0, h), radius: 0.12, fill: c.orange, stroke: none)
  circle((0, -h), radius: 0.12, fill: c.sub, stroke: none)
  content((0.2, h - 0.02), anchor: "west", lab(size: 8.5pt)[$+q$])
  content((0.2, -h - 0.02), anchor: "west", lab(size: 8.5pt)[$-q$])
  // E（赤の実線）と B（青の破線）の向き
  let ea(x, z0, d) = arr((x, z0 - d * 0.26), (x, z0 + d * 0.26), color: c.red, w: 1.2pt)
  let ba(x, z0, d) = line((x, z0 - d * 0.26), (x, z0 + d * 0.26), stroke: (paint: c.blue, thickness: 1.2pt, dash: (3pt, 1.5pt)), mark: (end: "stealth", fill: c.blue, scale: 0.55, stroke: (dash: none)))
  for x in (-0.32, 0.18) { ea(x, 0, -1); ba(x + 0.14, 0, 1) }
  for x in (-1.75, 1.6) { ea(x, 0, -1); ba(x + 0.15, 0, -1) }
  for z in (2.08, -2.08) { ea(-0.5, z, 1); ba(-0.35, z, 1) }
  // 記号の説明
  arr((3.1, 1.5), (3.6, 1.5), color: c.red, w: 1.2pt)
  content((3.7, 1.5), anchor: "west", lab(size: 8pt, fill: c.red)[電場 $bold(E)$ の向き])
  line((3.1, 1.0), (3.6, 1.0), stroke: (paint: c.blue, thickness: 1.2pt, dash: (3pt, 1.5pt)), mark: (end: "stealth", fill: c.blue, scale: 0.55, stroke: (dash: none)))
  content((3.7, 1.0), anchor: "west", lab(size: 8pt, fill: c.blue)[磁場 $bold(B)$ の向き])
  rect((3.15, 0.3), (3.55, 0.6), fill: rgb("#f8dcbd"), stroke: 0.4pt + c.sub)
  content((3.7, 0.45), anchor: "west", lab(size: 8pt)[$bold(E) dot bold(B) > 0$])
  rect((3.15, -0.2), (3.55, 0.1), fill: rgb("#cfe0f3"), stroke: 0.4pt + c.sub)
  content((3.7, -0.05), anchor: "west", lab(size: 8pt)[$bold(E) dot bold(B) < 0$])
})

#solution([3], level: "hyojun", title: [$bold(E) dot bold(B)$ は、なぜ方程式に何も足さないのか], aim: [ある量が「4元ベクトルの発散」の形に書けることを示し、作用に足しても運動が変わらない理由と、空間全体の積分が0になる理由を説明すること。], fuda: "31-4, 31-9, 15-4", back: [第4節の双対テンソルとポテンシャル、第9節の電磁場のラグランジアン密度、第15巻第4節のガウスの定理])[
  #plan[
    積の微分を逆に使い、「微分×$tilde(F)$」を「全体の微分」に直します。余る項は、$partial_mu tilde(F)^(mu nu) = 0$ で消えます。

    発散の形になれば、ガウスの定理で、領域の積分は境界の値だけで決まります。(3) では時空の境界で変分が0になること、(4) では遠くの球面で場が十分に小さくなることを使います。
  ]
  #solve[
    #strong[(1)]　$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$ を入れます。2つ目の項 $-(partial_nu A_mu) tilde(F)^(mu nu)$ で、和の文字 $mu$ と $nu$ の名前を取りかえると、$tilde(F)^(nu mu) = -tilde(F)^(mu nu)$ から、1つ目の項と同じになります。
    $ F_(mu nu) tilde(F)^(mu nu) = 2 (partial_mu A_nu) tilde(F)^(mu nu) $
    積の微分 $partial_mu (A_nu tilde(F)^(mu nu)) = (partial_mu A_nu) tilde(F)^(mu nu) + A_nu partial_mu tilde(F)^(mu nu)$ の最後の項は、$partial_mu tilde(F)^(mu nu) = 0$ で消えます。残りの式を2倍すると、示す式になります。
    $ F_(mu nu) tilde(F)^(mu nu) = partial_mu (2 A_nu tilde(F)^(mu nu)) $
    #kotae[$partial_mu tilde(F)^(mu nu) = 0$ なので、微分を全体にかけ直せる。]

    #strong[(2)]　$G^mu = 2 A_nu tilde(F)^(mu nu)$ の成分を求めます。$A_nu = (-phi \/ c, bold(A))$ です。時間成分は、$tilde(F)^(0 0) = 0$、$tilde(F)^(0 i) = B_i$ から
    $ G^0 = 2 (A_x B_x + A_y B_y + A_z B_z) = 2 bold(A) dot bold(B) $
    です。$x$ 成分は、$tilde(F)^(1 0) = -B_x$、$tilde(F)^(1 2) = -E_z \/ c$、$tilde(F)^(1 3) = E_y \/ c$ から
    $ G^1 = 2 (phi / c B_x - A_y E_z / c + A_z E_y / c) = 2 / c (phi bold(B) + bold(E) times bold(A))_x $
    です。$y$、$z$ 成分も同じ形です。

    $partial_mu G^mu = (1 \/ c) partial G^0 \/ partial t + op("div") bold(G)$（$bold(G)$ は $G^mu$ の空間成分）を、(1) の左辺 $-(4 \/ c) bold(E) dot bold(B)$ と等しいとおきます。
    $ -4 / c bold(E) dot bold(B) = 2 / c (partial (bold(A) dot bold(B))) / (partial t) + 2 / c op("div") (phi bold(B) + bold(E) times bold(A)) $
    両辺に $-c \/ 4$ をかけると、問題文の式です。

    $phi$ と $bold(A)$ が時間によらないときは、$bold(E) = -nabla phi - partial bold(A) \/ partial t$ の2つ目の項が0で、$bold(E) = -nabla phi$ です。積の微分と $op("div") bold(B) = 0$ から
    $ op("div") (phi bold(B)) = nabla phi dot bold(B) + phi op("div") bold(B) = -bold(E) dot bold(B) $
    で、符号を移せば、示す式です。
    #kotae[$G^mu = 2 A_nu tilde(F)^(mu nu)$ の成分は $G^0 = 2 bold(A) dot bold(B)$、$bold(G) = (2 \/ c)(phi bold(B) + bold(E) times bold(A))$。\ $phi$ と $bold(A)$ が時間によらなければ、$bold(E) = -nabla phi$ と $op("div") bold(B) = 0$ から $bold(E) dot bold(B) = -op("div") (phi bold(B))$。]

    #strong[(3)]　#strong[作用を使う方法]：足した項の作用は、(1) から
    $ theta_0 integral bold(E) dot bold(B) dif V dif t = -(c theta_0) / 4 integral partial_mu (2 A_nu tilde(F)^(mu nu)) dif V dif t $
    です。中身が発散なので、値は、時空の領域の境界での値だけで決まります。停留の条件を調べるときは、境界とその近くでは $A_mu$ をずらしません。すると、この項の値は、$A_mu$ をずらしても変わりません。停留の条件は、足す前と同じです。

    #strong[場のオイラー-ラグランジュ方程式を計算する方法]：$tilde(F)^(kappa lambda) = epsilon^(kappa lambda rho sigma) partial_rho A_sigma$ なので
    $ F_(kappa lambda) tilde(F)^(kappa lambda) = 2 epsilon^(kappa lambda rho sigma) (partial_kappa A_lambda)(partial_rho A_sigma) $
    です。$partial_mu A_nu$ は、2つのかっこの両方に現れ、同じ値を与えます。
    $ (partial (F_(kappa lambda) tilde(F)^(kappa lambda))) / (partial (partial_mu A_nu)) = 4 epsilon^(mu nu rho sigma) partial_rho A_sigma = 4 tilde(F)^(mu nu) $
    足した項は $theta_0 bold(E) dot bold(B) = -(c theta_0 \/ 4) F_(kappa lambda) tilde(F)^(kappa lambda)$ なので、方程式に増える項は
    $ partial_mu (-c theta_0 tilde(F)^(mu nu)) = -c theta_0 partial_mu tilde(F)^(mu nu) = 0 $
    です。増える項は、はじめから成り立っている方程式そのものです。
    #kotae[作用に増えるのは境界の値だけ。方程式に増えるのは $-c theta_0 partial_mu tilde(F)^(mu nu) = 0$ で、どちらでも変わらない。]

    #strong[(4)]　磁石と電荷を囲む、半径 $r$ の大きな球面を考えます。電荷も磁石も止まっているので、$phi$ と $bold(A)$ は、時間によらない形に選べます。(2) の最後の式とガウスの定理から
    $ integral bold(E) dot bold(B) dif V = -integral.cont phi bold(B) dot dif bold(S) $
    です。磁石の表面では、$phi$ も、$bold(B)$ の面に垂直な成分も切れ目なくつながるので、そこから余分な項は出ません。

    右辺の大きさを見積もります。電荷の合計は0なので、遠くの $phi$ は $1 \/ r^2$ で小さくなります。磁石の磁場は $1 \/ r^3$ です。球面の面積は $r^2$ に比例するので、右辺は
    $ 1 / r^2 times 1 / r^3 times r^2 = 1 / r^3 $
    に比例し、$r -> infinity$ で0になります。

    磁石の中では、電場は $+q$ から $-q$ へ向かう下向き、磁場は上向きなので、$bold(E) dot bold(B) < 0$ です。磁石と電荷にはさまれた軸の近くも、同じ符号です。

    打ち消すのは、2つの場が同じ向きになるところです（図2）。1つは、磁石の真横のまわりです。双極子の磁場は下向きにもどり、電場も下向きです。もう1つは、$+q$ の上と $-q$ の下です。磁場は上向きで、電場も上向き（$+q$ から出る向き、$-q$ へ入る向き）です。
    #zu([2], fig-sign, [$bold(E) dot bold(B)$ の符号。磁石の中と軸の近くでは負（青）、磁石の真横のまわりと、電荷の外側では正（橙）。全空間で足すと0になる。])
    #kotae[遠くの球面の分が $1 \/ r^3$ で消えるので、積分は0。\ 磁石の中では負。磁石の真横のまわりと、$+q$ の上・$-q$ の下の正の分が打ち消す。]
  ]
  #verify(
    unit: [$partial (bold(A) dot bold(B)) \/ partial t$ は T·m·T/s です。T·m²/s = V なので、T·m/s = V/m で、$bold(E) dot bold(B)$ の (V/m)·T と合います。$op("div") (phi bold(B))$ も V·T/m です。],
    limit: [電場も磁場も一様で、端がなくどこまでも続くとすると、$bold(E) dot bold(B)$ の積分は0になりません。遠くの球面で場が小さくならず、境界の分が残るからです。(4) では、磁石にも電荷の広がりにも限りがあることを使っています。],
    number: [一様な $E$、$B$（どちらも $z$ の向き）を、$phi = 0$、$bold(A) = (-B y \/ 2, B x \/ 2, -E t)$ で書きます。$bold(A) dot bold(B) = -E B t$、$op("div") (bold(E) times bold(A)) = -E B$ なので、(2) のはじめの式の右辺は $-(1 \/ 2)(-E B - E B) = E B$ で、合っています。場は時間によらなくても、$bold(A)$ が時間によるので、$phi$ だけの式は使えません（右辺が0になります）。],
  )
  #pitfall[
    #slip([(2) で $A_0 = +phi \/ c$ とする], [添字を下げると、時間成分の符号が変わります。], [$phi bold(B)$ の項の符号が逆になります。$z$ の向きの一様な $E$ と $B$ で試します。$phi = -E z$ と $bold(A) = (-B y \/ 2, B x \/ 2, 0)$ を入れると、右辺は $-(1 \/ 2)(E B - E B) = 0$ になり、左辺の $E B$ と合いません。])
    #slip([(4) で、全空間の積分が0だから、どこでも $bold(E) dot bold(B) = 0$ と考える], [0になるのは合計だけです。それぞれの場所の値は、電場と磁場の向きで決まります。], [磁石の中心を見ます。電場は下向き、磁場は上向きで、どちらも0ではありません。])
    #slip([(3) で、$theta_0$ が場所によって変わっても、方程式は変わらないと考える], [微分が $theta_0$ にもかかるので、$-c (partial_mu theta_0) tilde(F)^(mu nu)$ が残ります。], [$theta_0$ が定数だという条件を、(3) のどの行で使ったかを探すと、最後の行で外に出したところだと気づけます。])
  ]
  #further[
    ラグランジアン密度に、4元ベクトルの発散を足しても、方程式は変わりません。粒子のラグランジアンに $upright(d) chi \/ upright(d) t$ を足しても運動が変わらないことの、場での形です。もし $theta_0$ の値が違う2つの物質が接していれば、境目では項が残ります。このとき、電場が境目に電流を、磁場が境目に電荷を生むような、ふしぎな応答が現れます。
  ]
]
