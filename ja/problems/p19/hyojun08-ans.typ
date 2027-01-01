#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 導線の印：手前向き（⊙）と奥向き（⊗）
#let wire(p, out) = {
  import cetz.draw: *
  circle(p, radius: 0.1, stroke: (paint: c.orange, thickness: 0.9pt), fill: white)
  if out { circle(p, radius: 0.027, fill: c.orange, stroke: none) } else {
    let (x, y) = p
    line((x - 0.065, y - 0.065), (x + 0.065, y + 0.065), stroke: (paint: c.orange, thickness: 0.9pt))
    line((x - 0.065, y + 0.065), (x + 0.065, y - 0.065), stroke: (paint: c.orange, thickness: 0.9pt))
  }
}
// 図1：逆向きの電流。k = 1（y 軸）、2、4 の円と、左右対称な円（k = 1/2、1/4）。d を 1 とする
#let fig-circles = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let ym = 1.75
  line((-3.35, 0), (3.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -ym), (0, ym), stroke: (paint: c.green, thickness: 1.2pt))
  arr((0, 0.7), (0, 0.45), color: c.green, w: 1.2pt, s: 0.6)
  content((0.06, ym), anchor: "west", lab(size: 8pt, fill: c.green)[$k = 1$])
  for k in (2, 4) {
    let xc = (k * k + 1) / (k * k - 1)
    let rr = 2 * k / (k * k - 1)
    for sg in (1, -1) {
      circle((sg * xc, 0), radius: rr, stroke: (paint: c.green, thickness: 1.2pt))
      // 右（⊙）は反時計回り（頂点で左向き）、左（⊗）は時計回り（頂点で右向き）。どちらも y 軸の側では下向き
      arr((sg * (xc + 0.1), rr), (sg * (xc - 0.12), rr), color: c.green, w: 1.2pt, s: 0.6)
    }
  }
  wire((1, 0), true)
  wire((-1, 0), false)
  content((2.62, 1.05), anchor: "south-west", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.green)[$k = 2$]))
  content((1.72, -0.22), anchor: "north-west", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.green)[$k = 4$]))
  for (xx, tx) in ((1 / 3, [$d \/ 3$]), (3, [$3 d$])) { line((xx, -0.05), (xx, 0.05), stroke: (paint: c.ink, thickness: 0.5pt)) }
  content((3.06, -0.08), anchor: "north-west", lab(size: 8pt)[$3 d$])
  content((1, 0.14), anchor: "south", lab(size: 8pt)[$d$])
  content((-1, 0.14), anchor: "south", lab(size: 8pt)[$-d$])
})
// 図2：同じ向きの電流。r² = d² cos2φ ± √(c² − d⁴ sin²2φ)、c = s₊s₋（d を 1）
#let fig-eight = cetz.canvas(length: 1.6cm, {
  import cetz.draw: *
  line((-2.0, 0), (2.1, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.15, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -1.3), (0, 1.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let r2(cc, t, sg) = calc.cos(2 * t) + sg * calc.sqrt(calc.max(cc * cc - calc.pow(calc.sin(2 * t), 2), 0))
  let P(cc, t, sg) = { let r = calc.sqrt(calc.max(r2(cc, t, sg), 0)); (r * calc.cos(t), r * calc.sin(t)) }
  // c = 2：2本をまとめて囲む
  curve(t => P(2, t, 1), 0deg, 360deg, n: 160, stroke: (paint: c.green, thickness: 1.1pt))
  // c = 1：8の字
  for m in (1, -1) {
    line(..range(121).map(i => { let t = -45deg + 90deg * i / 120; let r = calc.sqrt(2 * calc.max(calc.cos(2 * t), 0)); (m * r * calc.cos(t), r * calc.sin(t)) }), stroke: (paint: c.red, thickness: 1.5pt))
    // c = 1/2：1本ずつ。sin2φ = 1/2 となる角まで
    let tm = calc.asin(0.5) / 2
    let a = range(61).map(i => P(0.5, -tm + 2 * tm * i / 60, 1))
    let b = range(61).map(i => P(0.5, tm - 2 * tm * i / 60, -1))
    line(..(a + b).map(p => (m * p.at(0), p.at(1))), close: true, stroke: (paint: c.green, thickness: 1.1pt))
    wire((m, 0), true)
  }
  arr((0.12, 1), (-0.12, 1), color: c.green, w: 1.1pt, s: 0.6)
  arr((0.12, -1), (0.36, -1.03), color: c.green, w: 1.1pt, s: 0.6)
  for x0 in (0.95, -0.78) { arr((x0, 0.497), (x0 - 0.18, 0.497), color: c.red, w: 1.3pt, s: 0.6) }
  content((0, 0.6), box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[8の字]))
  line((1.44, -0.04), (1.88, -0.42), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.9, -0.45), anchor: "west", lab(size: 8pt)[$sqrt(2) d$])
})

#solution([8], level: "hyojun", title: [磁場の流線は、$bold(A)$ の等高線], aim: [直線電流だけの磁場では、ベクトルポテンシャルの等高線がそのまま流線になることを示し、流線の形と、流線のあいだの磁束を、$A_z$ だけから読み取ること。], fuda: "19-4, 19-6, 19-9, 4-8", back: [第4節の直線電流の磁場、第6節の流線の性質、第9節の $bold(B) = op("rot") bold(A)$ と「磁束は $bold(A)$ の循環」、第4巻第8節の勾配と等高線])[
  #plan[
    ベクトルポテンシャルが $z$ 成分だけなので、$bold(B) = op("rot") bold(A)$ は、$A_z$ の勾配を $90 degree$ 回したものになります。勾配は等高線に垂直なので、$90 degree$ 回せば等高線にそう向きです。これで、流線を描く問題が、1つの関数の等高線を描く問題に変わります。

    (2) と (4) では、対数の和や差を、導線からの距離の比や積にまとめます。
  ]
  #solve[
    #strong[(1)]　$bold(A) = (0, 0, A_z)$ で、$A_z$ は $z$ によらないので、回転の成分は次のとおりです。
    $ bold(B) = op("rot") bold(A) = ((partial A_z) / (partial y), -(partial A_z) / (partial x), 0) $
    勾配 $nabla A_z = (partial A_z \/ partial x, partial A_z \/ partial y, 0)$ との内積をとると
    $ bold(B) dot nabla A_z = (partial A_z) / (partial y) (partial A_z) / (partial x) - (partial A_z) / (partial x) (partial A_z) / (partial y) = 0 $
    です。磁場は、$x y$ 平面の中で、いつも $A_z$ の勾配に垂直です。勾配は等高線に垂直なので、磁場は等高線にそう向きです。流線は、どの点でも磁場にそって進む曲線なので、$A_z$ の等高線です。

    次に磁束です。2本の流線の上に、点 P と Q をとります。P と Q を通る、$z$ の向きの長さ 1 m の2本の辺を、$x y$ 平面に平行な2本の道でつないで、長方形のような閉じた道をつくります。この道を縁とする面を通る磁束は、$bold(A)$ の循環に等しくなります。$bold(A)$ は $z$ の向きなので、$x y$ 平面に平行な道での線積分は消えます。$z$ の向きの2本の辺は、たどる向きが逆なので、循環の大きさは
    $ Phi = abs(A_z (upright(P)) - A_z (upright(Q))) times 1 "m" $
    です。$A_z$ は流線の上で一定なので、P と Q を流線の上のどこにとっても同じ値です。
    #kotae[$bold(B)$ は $nabla A_z$ に垂直だから、流線は $A_z$ の等高線。\ $z$ の向きの2辺の線積分だけが残り、磁束は 1 m あたり $A_z$ の差になる。]

    #strong[(2)]　2本の $A_z$ を足します。逆向きの電流は $I$ を $-I$ にします。
    $ A_z = -(mu_0 I) / (2 pi) ln s_+ / s_0 + (mu_0 I) / (2 pi) ln s_- / s_0 = (mu_0 I) / (2 pi) ln s_- / s_+ $
    だから、$A_z$ が一定の曲線は、$s_- \/ s_+ = k$ が一定の曲線です。$s_-^2 = k^2 s_+^2$ を座標で書くと
    $ (x + d)^2 + y^2 = k^2 ((x - d)^2 + y^2) $
    です。$k = 1$ では $4 d x = 0$ となり、$y$ 軸（$x = 0$）です。$k != 1$ では、展開して $k^2 - 1$ で割ると
    $ x^2 + y^2 - 2 x_"c" x + d^2 = 0, quad x_"c" = (k^2 + 1) / (k^2 - 1) d $
    です。$x$ について平方完成すると $(x - x_"c")^2 + y^2 = x_"c"^2 - d^2$ で、右辺は
    $ x_"c"^2 - d^2 = ((k^2 + 1)^2 - (k^2 - 1)^2) / (k^2 - 1)^2 d^2 = (4 k^2) / (k^2 - 1)^2 d^2 $
    です。右辺は正なので、これは円です。$k = 2$ では中心 $5 d \/ 3$、半径 $4 d \/ 3$、$k = 4$ では中心 $17 d \/ 15$、半径 $8 d \/ 15$ です（図1）。
    #kotae[中心 $((k^2 + 1) d \/ (k^2 - 1), 0)$、半径 $2 k d \/ abs(k^2 - 1)$ の円（$k = 1$ は $y$ 軸）。図は図1。]

    #zu([1], fig-circles, [逆向きの2本の電流の流線（$dot.o$ は手前向き、$times.o$ は奥向き）。右の円は $k = 2$ と $k = 4$、左の円は $k = 1 \/ 2$ と $k = 1 \/ 4$ で、左右対称。円の中心は導線の位置とずれている。])

    #strong[(3)]　(1) から、磁束は $A_z$ の差です。(2) の $A_z = (mu_0 I \/ (2 pi)) ln k$ を使うと、$k = 1$ と2のあいだでは
    $ (mu_0 I) / (2 pi) (ln 2 - ln 1) = (mu_0 I) / (2 pi) ln 2 $
    です。$k = 2$ と4のあいだも、$ln 4 - ln 2 = ln 2$ なので同じです。

    $k$ を2倍ずつにして描くと、となり合う流線のあいだを通る磁束は、どこでも同じになります。磁束は、磁場の強さと、流線のあいだの幅の積なので、幅が狭いところほど磁場は強くなります。流線の混み具合が、磁場の強さを表すのです。図1では、2本の導線のあいだで流線が混み、外側ではまばらになっています。
    #kotae[どちらも 1 m あたり $(mu_0 I \/ (2 pi)) ln 2$。流線の間隔が狭いところほど、磁場が強い。]

    #strong[(4)]　同じ向きなので、$A_z$ は対数の和になります。
    $ A_z = -(mu_0 I) / (2 pi) (ln s_+ / s_0 + ln s_- / s_0) = -(mu_0 I) / (2 pi) ln (s_+ s_-) / s_0^2 $
    流線は、積 $s_+ s_-$ が一定の曲線です。原点では $s_+ = s_- = d$ なので、原点を通る流線は $s_+ s_- = d^2$ です。2乗して、$r^2 = x^2 + y^2$ とおくと、$s_plus.minus^2 = r^2 + d^2 minus.plus 2 d x$ なので
    $ (r^2 + d^2)^2 - 4 d^2 x^2 = d^4 $
    です。展開して $d^4$ を消し、$r^4 = 4 d^2 x^2 - 2 d^2 r^2$ と移して $r^2 = x^2 + y^2$ を戻すと
    $ (x^2 + y^2)^2 = 2 d^2 (x^2 - y^2) $
    です。$x$ 軸とは、$x = 0$ と $x = plus.minus sqrt(2) d$ で交わります。

    原点の近くでは、左辺は $x$、$y$ の4次で、右辺の2次の項よりずっと小さくなります。だから、$x^2 - y^2 approx 0$、つまり2本の直線 $y = x$ と $y = -x$ に近づき、原点で直角に交わります。流線全体は、横に寝た8の字です。

    磁場が0でない点では、磁場の向きは1つに決まるので、流線の進む向きも1つです。原点では、2つの違う向きの線が交わっています。磁場が0でなければ、これはありえません。だから、原点の磁場は0です。実際、原点では、2本の電流がつくる磁場は、大きさが等しく逆向きです。

    ほかの流線は、$s_+ s_-$ の値で分かれます。$d^2$ より大きいと2本をまとめて囲む1つの曲線、小さいと1本ずつを囲む2つの曲線です（図2）。描くときは、軸との交点が目印になります。$x$ 軸の上では $abs(x^2 - d^2) = s_+ s_-$、$y$ 軸の上では $y^2 + d^2 = s_+ s_-$ です。
    #kotae[$(x^2 + y^2)^2 = 2 d^2 (x^2 - y^2)$。原点で2本の線が直角に交わる8の字。\ 磁場が0でない点では向きが1つなので、流線が交わる原点の磁場は0。図は図2。]

    #zu([2], fig-eight, [同じ向きの2本の電流の流線。赤は原点を通る流線（$s_+ s_- = d^2$）。外の曲線は $s_+ s_- = 2 d^2$、内の2つは $s_+ s_- = d^2 \/ 2$。])
  ]
  #verify(
    unit: [$mu_0 I \/ (2 pi)$ の単位は $"N/A"^2 times "A" = "N/A" = "T" dot "m"$ で、1 m をかけると磁束の単位 $"T" dot "m"^2$ になります。(4) の式は、両辺とも長さの4乗です。],
    limit: [$k -> infinity$ では、(2) の円の中心は $d$ に、半径は $2 d \/ k -> 0$ に近づきます。導線のすぐ近くでは、1本だけの電流と同じ、導線を中心とする小さな円になります。],
    number: [(3) を、$x$ 軸の上の磁場の積分で確かめます。$mu_0 I \/ (2 pi)$ を単位とすると、磁場の大きさは $1 \/ (d + x) + 1 \/ (d - x)$ です。$x = 0$（$k = 1$）から $d \/ 3$（$k = 2$）まで積分すると、$ln ((d + x) \/ (d - x))$ に $x = d \/ 3$ を入れて $ln 2$ となり、一致します。],
  )
  #pitfall[
    #slip([電場と同じように、流線は等高線に垂直だと考える], [電場はポテンシャルの勾配と逆向きなので、等高線に垂直です。磁場は $A_z$ の勾配を $90 degree$ 回したものなので、等高線にそいます。], [電流が1本のとき、$A_z$ の等高線は導線を中心とする円で、磁場も円にそって回ります。])
    #slip([(2) の円の中心を、導線の位置 $x = d$ とする], [もう1本の磁場が加わるので、円は外側へずれます。], [$k = 2$ の円は、$x$ 軸と $x = d \/ 3$、$3 d$ で交わります。まん中は $5 d \/ 3$ です。])
    #slip([(3) で、$k$ の差が1と2だから、磁束も2倍違うとする], [磁束は $A_z$ の差で、$A_z$ は $k$ ではなく $ln k$ に比例します。], [$x$ 軸の上の磁場を、$x = d \/ 3$（$k = 2$）から $3 d \/ 5$（$k = 4$）まで積分しても、$x = 0$ から $d \/ 3$ までと同じ $ln 2$ になり、2倍にはなりません。])
  ]
  #further[
    (2) の円は、$plus.minus lambda$ の2本の平行な線電荷の、等ポテンシャル線と同じ形です。平面の上では、電場の問題の等ポテンシャル線が、磁場の問題の流線になります。この対応の背景は、第25巻第4節「正則関数と平面の場」で、1つの複素関数の実部と虚部としてまとめられます。
  ]
]
