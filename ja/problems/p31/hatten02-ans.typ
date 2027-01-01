#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 球面を通る流束（q/ε0 を1とする）(1 + κr)e^{−κr}。右 表面の磁場 = 双極子の形 + 一様な部分（−m の向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 2.1
  xy-axes(x0: 0, x1: 4.4, y0: 0, y1: 1.15, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1,), xl: [$kappa r$], yl: [流束 $div (q \/ epsilon_0)$])
  line((0, sy), (4.4 * sx, sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(u => (1 + u) * calc.exp(-u), 0, 4.4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((3.1 * sx, sy + 0.07), anchor: "south", lab(size: 8pt, fill: c.sub)[$kappa = 0$])
  let u = 2.0
  arr((u * sx, sy - 0.02), (u * sx, (1 + u) * calc.exp(-u) * sy + 0.04), color: c.orange, w: 0.9pt, s: 0.4)
  content((u * sx + 0.1, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[足りない分])
  // 右：惑星の表面の磁場を、双極子の形の部分と一様な部分に分ける
  let R = 0.72
  let oy = 1.25
  for (k, ox) in ((0, 7.2), (1, 10.2)) {
    circle((ox, oy), radius: R, fill: c.gray-l, stroke: 0.8pt + c.sub)
    arr((ox, oy - 0.26), (ox, oy + 0.3), color: c.ink, w: 1.5pt)
    content((ox + 0.09, oy + 0.02), anchor: "west", lab(size: 8.5pt)[$bold(m)$])
    for d in (0, 45, 90, 135, 180, 225, 270, 315) {
      let t = d * 1deg
      let (nx, ny) = (calc.cos(t), calc.sin(t))
      let (px, py) = (ox + R * nx, oy + R * ny)
      if k == 0 {
        let (bx, by) = (0.42 * nx * ny, 0.14 * (3 * ny * ny - 1))
        arr((px - bx, py - by), (px + bx, py + by), color: c.blue, w: 1.0pt, s: 0.4)
      } else {
        arr((px, py + 0.17), (px, py - 0.17), color: c.orange, w: 1.0pt, s: 0.38)
      }
    }
  }
  content((8.7, oy), anchor: "center", lab(size: 11pt)[$+$])
  content((7.2, -0.13), anchor: "north", lab(size: 8pt, fill: c.blue)[双極子の形])
  content((10.2, -0.13), anchor: "north", lab(size: 8pt, fill: c.orange)[一様な部分])
})

#solution([2], level: "hatten", title: [もし電磁場に、床のばねの項があったら], aim: [ラグランジアン密度に足した1つの項が、場の方程式・ゲージの自由・ガウスの法則・磁場の形をどう変えるかを順に追い、測り方の見積もりまで進むこと。], fuda: "31-2, 31-4, 31-9, 16-6", back: [第9節の電磁場のラグランジアン密度と場の方程式、第4節の「$F$ の発散の発散は0」、第2節のポテンシャルの方程式、第16巻第6節の球座標のラプラシアン])[
  #plan[
    (1) は、場のオイラー-ラグランジュ方程式に、新しい項の分を足すだけです。できた方程式の発散をとると、$F$ の反対称と電荷の保存で2つの項が消え、$partial_mu A^mu$ だけが残ります。

    (2) は、時刻によらず球対称なので、$r phi$ についての簡単な方程式になります。(3) では、点電荷の $1 \/ r$ が $upright(e)^(-kappa r) \/ r$ に変わることを、電流にも使います。小さな輪のベクトルポテンシャルを作り、回転をとって、向きが $hat(bold(r))$ によらない部分を取り出します。
  ]
  #solve[
    #strong[(1)]　場のオイラー-ラグランジュ方程式は
    $ partial_mu (partial cal(L)) / (partial (partial_mu A_nu)) - (partial cal(L)) / (partial A_nu) = 0 $
    です。$F_(alpha beta) F^(alpha beta)$ を $partial_mu A_nu$ で微分すると $4 F^(mu nu)$ なので、1つ目の微分は $-F^(mu nu) \/ mu_0$ です。$A_nu$ そのものを含むのは2つの項です。$A_mu A^mu$ は $A$ の2次式なので、$A_nu$ で微分すると $2 A^nu$ です。したがって
    $ (partial cal(L)) / (partial A_nu) = -kappa^2 / mu_0 A^nu + J^nu $
    です。方程式に入れて $-mu_0$ をかけると $partial_mu F^(mu nu) - kappa^2 A^nu = -mu_0 J^nu$ です。$F$ の添字を入れかえて符号を変え、文字の名前をそろえると
    $ partial_nu F^(mu nu) + kappa^2 A^mu = mu_0 J^mu $
    です。$kappa = 0$ なら、いつものマクスウェル方程式です。

    #strong[発散をとる]　両辺に $partial_mu$ をかけて和をとります。$partial_mu partial_nu$ は $mu$ と $nu$ の入れかえで変わらず、$F^(mu nu)$ は符号が変わるので、$partial_mu partial_nu F^(mu nu) = 0$ です。右辺も、電荷の保存から $mu_0 partial_mu J^mu = 0$ です。残るのは
    $ kappa^2 partial_mu A^mu = 0 quad "つまり" quad partial_mu A^mu = 0 $
    です。$kappa != 0$ なので割り算ができ、この式は、選ぶ条件ではなく、方程式から必ず出てくる式です。

    #strong[成分ごとの方程式]　$F^(mu nu)$ をポテンシャルで書いて、発散をとります（$square = partial_nu partial^nu$）。
    $ partial_nu F^(mu nu) = partial_nu (partial^mu A^nu - partial^nu A^mu) = partial^mu (partial_nu A^nu) - square A^mu $
    1つ目の項は、いま示した式で0なので
    $ square A^mu - kappa^2 A^mu = -mu_0 J^mu $
    です。4つの成分は、別々に、同じ形の方程式を満たします。

    #strong[ゲージ変換が使えない理由]　$A^mu$ を $A^mu + partial^mu chi$ に替えても $F^(mu nu)$ は変わりませんが、$kappa^2 A^mu$ の項は $kappa^2 partial^mu chi$ だけ変わります。もとの方程式を満たし続けるのは、$partial^mu chi = 0$、つまり $chi$ が定数のときだけです。電場・磁場と電流が決まれば、$A^mu = (mu_0 J^mu - partial_nu F^(mu nu)) \/ kappa^2$ と、$A^mu$ そのものの値も1つに決まります。

    #kotae[$partial_nu F^(mu nu) + kappa^2 A^mu = mu_0 J^mu$。発散をとると $partial_mu A^mu = 0$ が必ず成り立ち、$square A^mu - kappa^2 A^mu = -mu_0 J^mu$。\ $kappa^2 A^mu$ の項がゲージ変換で変わるので、$A^mu$ に選ぶ自由は残らない。]

    #strong[(2)]　時刻によらないとき $square = nabla^2$ です。$A^0 = phi \/ c$、$J^0 = c rho$ と $mu_0 c^2 = 1 \/ epsilon_0$ から
    $ nabla^2 phi - kappa^2 phi = -rho / epsilon_0 $
    です。電荷の外（$r > 0$）では右辺が0です。球対称なら、球座標のラプラシアンは $nabla^2 phi = (1 \/ r) dif^2 (r phi) \/ upright(d) r^2$ と書けるので
    $ (dif^2 (r phi)) / (dif r^2) = kappa^2 (r phi) $
    です。解は $r phi = C upright(e)^(-kappa r) + C' upright(e)^(kappa r)$ です。遠くで限りなく大きくならないように $C' = 0$、電荷のすぐ近くでクーロンの $q \/ (4 pi epsilon_0 r)$ と同じになるように $C = q \/ (4 pi epsilon_0)$ と決まります。
    $ phi = q / (4 pi epsilon_0) upright(e)^(-kappa r) / r $

    電場は外向きに $E_r = -upright(d) phi \/ upright(d) r$ で、球面の面積 $4 pi r^2$ をかけると、流束は次のとおりです（図1の左）。
    $ 4 pi r^2 E_r = q / epsilon_0 (1 + kappa r) upright(e)^(-kappa r) $

    #strong[足りない分]　ガウスの法則なら、流束はどの球面でも $q \/ epsilon_0$ です。いまは、遠くの球面ほど小さくなります。$op("div") bold(E) = -nabla^2 phi$ なので、方程式は
    $ op("div") bold(E) = 1 / epsilon_0 (rho - epsilon_0 kappa^2 phi) $
    と書けます。電荷のまわりの真空の全体に、電荷密度 $-epsilon_0 kappa^2 phi$ が広がっているのと同じです。全空間で足すと
    $ -epsilon_0 kappa^2 integral_0^infinity q / (4 pi epsilon_0) upright(e)^(-kappa r) / r 4 pi r^2 dif r = -q kappa^2 integral_0^infinity r upright(e)^(-kappa r) dif r = -q $
    です（部分積分で $integral_0^infinity r upright(e)^(-kappa r) dif r = 1 \/ kappa^2$）。合計は、もとの電荷をちょうど打ち消します。

    #zu([1], fig1, [左：点電荷を中心とする球面を通る流束。$kappa = 0$（破線）なら、どの球面でも同じ。右：惑星の表面の磁場は、双極子の形の部分（青）と、$bold(m)$ と逆向きの一様な部分（橙、大きく誇張してある）の和。])

    #kotae[$phi = q upright(e)^(-kappa r) \/ (4 pi epsilon_0 r)$、流束は $(q \/ epsilon_0)(1 + kappa r) upright(e)^(-kappa r)$。\ 足りない分は、まわりの真空に密度 $-epsilon_0 kappa^2 phi$ で広がる、合計 $-q$ の電荷のように見える。]

    #strong[(3)]　#strong[小さな輪のベクトルポテンシャル]　$bold(A)$ の成分も、$phi$ と同じ形の $nabla^2 A_i - kappa^2 A_i = -mu_0 J_i$ を満たします。だから、電流の小さな部分がつくるポテンシャルも、$1 \/ r$ を $f(r) = upright(e)^(-kappa r) \/ r$ に替えたものです。電流 $I$ の輪の上の点を $bold(r)'$ とすると
    $ bold(A)(bold(r)) = (mu_0 I) / (4 pi) integral.cont f(abs(bold(r) - bold(r)')) dif bold(r)' $
    です。輪は $r$ や $1 \/ kappa$ よりずっと小さいので、$f(abs(bold(r) - bold(r)')) approx f(r) - bold(r)' dot nabla f$ と1次まで展開します。$f(r)$ の項は、1周の変位の和 $integral.cont dif bold(r)' = bold(0)$ で消えます。

    残りは、$bold(g) = nabla f$ とした $integral.cont (bold(g) dot bold(r)') dif bold(r)'$ です。輪を $x y$ 平面に置き、囲む面積を $sigma$ とします。$integral.cont x' dif y' = sigma$、$integral.cont y' dif x' = -sigma$、$integral.cont x' dif x' = integral.cont y' dif y' = 0$ なので
    $ integral.cont (g_x x' + g_y y') dif bold(r)' = sigma (-g_y, g_x, 0) = sigma bold(e)_z times bold(g) $
    です。磁気モーメントは $bold(m) = I sigma bold(e)_z$ です。外積の順番を入れかえてマイナスを消すと、次のとおりです。
    $ bold(A) = -mu_0 / (4 pi) bold(m) times nabla f = mu_0 / (4 pi) nabla f times bold(m) $

    #strong[磁場]　$bold(m)$ は定数のベクトルなので、外積の回転の公式から
    $ bold(B) = op("rot") bold(A) = mu_0 / (4 pi) ((bold(m) dot nabla) nabla f - bold(m) nabla^2 f) $
    です。2つ目の項は、$r > 0$ で $nabla^2 f = kappa^2 f$ です。1つ目の項のために、$nabla f$ を $h(r) bold(r)$ と書きます。
    $ h = 1 / r (dif f) / (dif r) = -((1 + kappa r) upright(e)^(-kappa r)) / r^3, quad r (dif h) / (dif r) = ((3 + 3 kappa r + kappa^2 r^2) upright(e)^(-kappa r)) / r^3 $
    $(bold(m) dot nabla) bold(r) = bold(m)$ と $(bold(m) dot nabla) h = (bold(m) dot hat(bold(r))) dif h \/ upright(d) r$ を使うと
    $ (bold(m) dot nabla) (h bold(r)) = h bold(m) + r (dif h) / (dif r) (bold(m) dot hat(bold(r))) hat(bold(r)) $
    です。$kappa^2 f = kappa^2 r^2 upright(e)^(-kappa r) \/ r^3$ も入れて、まとめます。
    $ bold(B) = (mu_0 upright(e)^(-kappa r)) / (4 pi r^3) ((3 + 3 kappa r + kappa^2 r^2) (bold(m) dot hat(bold(r))) hat(bold(r)) - (1 + kappa r + kappa^2 r^2) bold(m)) $

    #strong[2つの部分に分ける]　1つ目の係数は $3 (1 + kappa r + kappa^2 r^2 \/ 3)$ です。同じ係数で $3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)$ を作り、余りを書くと
    $ bold(B) = (mu_0 upright(e)^(-kappa r)) / (4 pi r^3) ((1 + kappa r + (kappa^2 r^2) / 3) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) - 2 / 3 kappa^2 r^2 bold(m)) $
    です。惑星の表面では $r = R$ で一定です。1つ目は双極子の形、2つ目は、どこでも $-bold(m)$ の向きで大きさも同じ、一様な部分です（図1の右）。

    #strong[見積もり]　赤道では $bold(m) dot hat(bold(r)) = 0$ なので、双極子の形の部分の大きさは $m (1 + kappa R + kappa^2 R^2 \/ 3)$ に比例します。一様な部分との比は、$kappa R$ が小さければ、およそ $(2 \/ 3) kappa^2 R^2$ です。
    $ 2 / 3 kappa^2 R^2 < 1.5 times 10^(-3) quad "より" quad kappa R < sqrt(2.25 times 10^(-3)) = 1.5 times sqrt(1.0 times 10^(-3)) approx 0.047 $
    です。したがって
    $ 1 / kappa > R / 0.047 approx 21 R approx 1.3 times 10^8 "m" $
    です。$kappa$ があるとしても、この長さより近くでは、ふつうの電磁気学とほとんど区別がつきません。

    #strong[大きいほど有利な理由]　ずれは $(kappa r)^2$ に比例します。同じ精度で測るなら、いえるのは「$1 \/ kappa$ は、測った距離の21倍より長い」ということです。1.0 m の距離なら 21 m どまりですが、惑星なら、その $6.4 times 10^6$ 倍の長さまで調べられます。

    #kotae[$1 \/ kappa > 21 R approx 1.3 times 10^8$~m。\ ずれが $(kappa r)^2$ に比例するので、遠くで測るほど有利（1.0 m なら $1 \/ kappa > 21$~m までしか言えない）。]
  ]
  #verify(
    unit: [$kappa r$ には単位がないので、$upright(e)^(-kappa r)$ も $1 + kappa r$ も単位のない数です。$epsilon_0 kappa^2 phi$ は、(C/(V·m)) (1/m²) V = C/m³ で、電荷密度の単位です。],
    limit: [$kappa -> 0$ では、$phi$ はクーロンのポテンシャル、流束は $q \/ epsilon_0$、$bold(B)$ はふつうの双極子の磁場に戻ります。$kappa r$ が小さいとき、流束は $(q \/ epsilon_0)(1 - kappa^2 r^2 \/ 2)$ で、ずれはここでも $(kappa r)^2$ から始まります。],
    other: [軸の上（$hat(bold(r)) = hat(bold(m))$）では、別の道でも求められます。$bold(A)$ は軸のまわりを回る場で、大きさは軸からの距離 $s$ に比例し、比例の定数は $mu_0 m abs(h) \/ (4 pi)$ です。半径 $s$ の円にそって1周足し、円の面積で割ると、軸の上の磁場は、この定数の2倍です。$1 \/ r^3$ などの共通の係数を除くと $2 (1 + kappa r)$ になります。分けた式でも $2 (1 + kappa r + kappa^2 r^2 \/ 3) - (2 \/ 3) kappa^2 r^2$ で、同じ値です。],
  )
  #pitfall[
    #slip([$kappa^2$ の項の符号をまちがえて、$nabla^2 phi = -kappa^2 phi$ とする], [$J^mu A_mu$ と $-kappa^2 A_mu A^mu \/ (2 mu_0)$ を $A_nu$ で微分すると、符号は逆になります。], [$phi$ が $cos (kappa r) \/ r$ のような形になり、遠くの流束が、小さくならずに大きくゆれます。$kappa$ の項は「床のばね」で、場を0へ引き戻すはずなので、気づけます。])
    #slip([$phi$ を微分するとき、$1 \/ r$ だけを微分して、流束を $(q \/ epsilon_0) upright(e)^(-kappa r)$ とする], [$upright(e)^(-kappa r)$ の微分から、$kappa r upright(e)^(-kappa r)$ の項も出ます。], [$kappa r = 1$ で 0.37 倍になり、正しい 0.74 倍の半分です。遠くで0になることは同じなので、合計 $-q$ では気づけません。流束の $r$ での微分が、$-epsilon_0 kappa^2 phi$ の電荷密度と合うかを見ると、気づけます。])
    #slip([(3) で、$upright(e)^(-kappa R) approx 1 - kappa R$ だけを見て、$kappa R < 1.5 times 10^(-3)$ とする], [全体にかかる係数は、双極子の形を変えません。形のずれは、$(kappa R)^2$ から始まります。], [$1 \/ kappa > 670 R$ となり、実際よりずっと強いことを言ってしまいます。一様な部分の係数に、$kappa R$ の1次の項がないことで気づけます。])
  ]
  #further[
    この方程式は、相対論的な粒子の波の方程式（第50巻第1節「クライン-ゴルドン方程式」）と同じ形で、$kappa$ は粒子の質量に比例します。原子核の中の力がとても短い距離でしか届かないことは、$upright(e)^(-kappa r) \/ r$ の形のポテンシャルで説明されます（第56巻第3節「核力」）。
  ]
]
