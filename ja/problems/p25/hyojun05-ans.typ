#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：U = a = 1、g = Γ/(2π) として f = 1 − 1/z² − i g/z。流線は、流速の向きに小さく進む計算（4次のルンゲ-クッタ）で追う
#let vel(x, y, g) = {
  let r2 = x * x + y * y
  let u = 1 - (x * x - y * y) / (r2 * r2) - g * y / r2
  let v = -2 * x * y / (r2 * r2) + g * x / r2
  let s = calc.sqrt(u * u + v * v) + 1e-9
  (u / s, v / s)
}
#let trace(x0, y0, g, dir: 1, n: 260, h: 0.05, W: 2.4) = {
  let pts = ((x0, y0),)
  let (x, y) = (x0, y0)
  let hh = h * dir
  for i in range(n) {
    let (a1, b1) = vel(x, y, g)
    let (a2, b2) = vel(x + hh / 2 * a1, y + hh / 2 * b1, g)
    let (a3, b3) = vel(x + hh / 2 * a2, y + hh / 2 * b2, g)
    let (a4, b4) = vel(x + hh * a3, y + hh * b3, g)
    x += hh / 6 * (a1 + 2 * a2 + 2 * a3 + a4)
    y += hh / 6 * (b1 + 2 * b2 + 2 * b3 + b4)
    if calc.abs(x) > W or y > W or y < -3.0 or x * x + y * y < 0.998 { break }
    pts.push((x, y))
  }
  pts
}
#let fig-flow = cetz.canvas(length: 0.86cm, {
  import cetz.draw: *
  let W = 2.4
  let panel(x0, g, starts, seps, loops, stops, ttl) = group({
    translate((x0, 0))
    let sl = (paint: c.blue, thickness: 0.7pt)
    for y0 in starts {
      let p = trace(-W, y0, g)
      if p.len() > 6 {
        line(..p, stroke: sl)
        arr(p.at(3), p.at(5), color: c.blue, w: 0.7pt, s: 0.35)
      }
    }
    for y0 in loops { line(..trace(0, y0, g, n: 400), stroke: sl) }
    for (x, y, d) in seps { line(..trace(x, y, g, dir: d, n: 400), stroke: (paint: c.orange, thickness: 1.0pt)) }
    circle((0, 0), radius: 1, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
    for p in stops { circle(p, radius: 0.09, fill: c.red, stroke: none) }
    content((0, -3.1), anchor: "north", lab(size: 8.5pt, ttl))
  })
  let s3 = calc.sqrt(3) / 2
  let e = 0.03
  panel(0, 1, (-2.2, -1.75, -1.3, -0.85, -0.4, 0.5, 0.95, 1.4, 1.85, 2.3), ((-s3 * 1.01, 0.505, -1), (s3 * 1.01, 0.505, 1)), (), ((-s3, 0.5), (s3, 0.5)), [(a) $Gamma = 2 pi a U$])
  panel(5.35, 2, (-2.2, -1.75, -1.3, -0.85, -0.4, 0.05, 0.95, 1.4, 1.85, 2.3), ((-0.02, 1.035, -1), (0.02, 1.035, 1)), (), ((0, 1),), [(b) $Gamma = 4 pi a U$])
  let q = 0.05 * calc.cos(45deg)
  panel(10.7, 2.5, (-2.2, -1.75, -1.3, -0.85, -0.4, 0.05, 0.5, 1.4, 1.85, 2.3), ((-q, 2 + q, -1), (q, 2 + q, 1), (q, 2 - q, -1)), (1.2, 1.55), ((0, 2),), [(c) $Gamma = 5 pi a U$])
})

#solution([5], level: "hyojun", title: [円柱のまわりの流れは、どこまで1つに決まるか], display: [円柱のまわりの流れは、\ どこまで1つに決まるか], aim: [答えの形を知らなくても、ローラン展開と境界の条件から流れを決めること。条件で決まらずに残る数が、領域の穴から来ることを見ること。], fuda: "25-4, 25-9", back: [第4節の複素ポテンシャルと流れ関数、第9節のローラン展開と係数の式])[
  #plan[
    円の外側は、原点を中心とする円環です。そこで正則な関数は、ローラン展開できます。遠くの条件からは正のべきが消え、円の条件からは残りの係数が決まります。

    円の上では、$z^(-n)$ が $ee^(-ii n theta)$ になるので、条件は「$theta$ のフーリエ級数が定数になる」と読めます。$n$ ごとに係数を比べれば、1つずつ決まります。
  ]
  #solve[
    #strong[(1)]　$f$ は円環 $|z| > a$ で1価で正則なので、$f = sum_n a_n z^n$（$n$ はすべての整数）とローラン展開できます。係数は、円 $|z| = R$ に沿った積分
    $ a_n = 1 / (2 pi ii) integral.cont f(z) / z^(n + 1) dif z $
    で、$R$ は $a$ より大きければ、どれを選んでも同じ値です。

    遠くで $f$ は $U$ に近づくので、$R$ が大きいとき、円の上で $|f|$ は $2 U$ 以下です。積分の大きさは「最大値×長さ」以下なので
    $ |a_n| <= 1 / (2 pi) dot (2 U) / R^(n + 1) dot 2 pi R = (2 U) / R^n $
    です。$n >= 1$ なら、$R -> infinity$ で右辺は0に近づきます。$a_n$ は $R$ によらないので、$a_n = 0$ です。正のべきはなくなり、残った級数は、遠くで定数の項 $a_0$ に近づきます。だから $a_0 = U$ です。$c_n = a_(-n)$ と書き直すと、問題文の形になります。

    $Phi$ は、$z$ で1項ずつ積分して（足す定数は、流れに関係しないので0にします）
    $ Phi = U z + c_1 log z - c_2 / z - c_3 / (2 z^2) - dots - c_(n + 1) / (n z^n) - dots $
    です。微分すると、たしかに $f$ に戻ります。
    #kotae[ローラン展開の正のべきの係数は $2 U \/ R^n$ 以下なので0、定数の項は $U$。\ $Phi = U z + c_1 log z - c_2 \/ z - c_3 \/ (2 z^2) - dots$]

    #strong[(2)]　$c_n = p_n + ii q_n$（$p_n$、$q_n$ は実数）とします。円の上で $z = a ee^(ii theta)$ とし、$Phi$ の虚部を項ごとに求めます。
    - $U z$ の虚部は $U a sin theta$ です。
    - $c_1 log z = (p_1 + ii q_1)(ln a + ii theta)$ の虚部は $q_1 ln a + p_1 theta$ です。
    - $c_(n + 1) ee^(-ii n theta)$ の虚部は、$ee^(-ii n theta) = cos n theta - ii sin n theta$ なので、$q_(n + 1) cos n theta - p_(n + 1) sin n theta$ です。
    合わせると、円の上の流れ関数は
    $ psi = U a sin theta + q_1 ln a + p_1 theta + sum_(n = 1)^infinity (p_(n + 1) sin n theta - q_(n + 1) cos n theta) / (n a^n) $
    です。これが $theta$ によらない条件を調べます。

    まず、$theta$ を1周分の $2 pi$ だけ増やします。三角関数の項はもとに戻りますが、$p_1 theta$ は $2 pi p_1$ 増えます。$psi$ が一定なら増えてはいけないので、$p_1 = 0$ です。$c_1$ は純虚数です。

    残りは $theta$ のフーリエ級数で、これが定数に等しくなければなりません。フーリエ係数は1通りに決まるので、$sin n theta$ と $cos n theta$ の係数は、どれも0です。
    $ n = 1: quad U a + p_2 / a = 0, quad q_2 = 0; quad quad n >= 2: quad p_(n + 1) = q_(n + 1) = 0 $
    $n = 1$ から $c_2 = p_2 = -U a^2$、$n >= 2$ から $c_3 = c_4 = dots = 0$ です。
    #kotae[1周で $psi$ が増えないことから $p_1 = 0$。フーリエ係数の比較から $c_2 = -U a^2$、$c_3$ から先はすべて0。]

    #strong[(3)]　(2) の結果をまとめると、流れは次の形です。
    $ f = U (1 - a^2 / z^2) - (ii Gamma) / (2 pi z) $
    円柱を囲む閉じた曲線に沿って1周積分すると、$1 \/ z$ の項だけが残り、$integral.cont f dif z = 2 pi ii c_1 = Gamma$ です。1周の積分の実部は循環なので、$Gamma$ は、円柱のまわりの流れの循環（反時計回りを正とする）です。虚部、つまり円柱から出てくる水の量は0です。

    $Gamma$ の項は、原点を中心とする渦 $-ii (Gamma \/ 2 pi) log z$ です。この渦の流線は、原点を中心とする円なので、円 $|z| = a$ は流線のままです。速さ $Gamma \/ (2 pi r)$ は、遠くで0に近づきます。だから、どんな $Gamma$ の渦を足しても、2つの条件は破れません。

    この渦を足せるのは、水のある領域に、円柱という穴があるからです。渦の中心は円柱の中、つまり水の外にあるので、水の中のどこにも渦はありません。穴のない領域なら、閉じた曲線に沿った循環はいつも0で、$Gamma$ のような数は残りません。
    #kotae[$Gamma$ は円柱のまわりの循環。中心が円柱（領域の穴）の中にある渦は、どちらの条件も破らずに足せるので、決まらない。]

    #strong[(4)]　$f = 0$ の両辺に $z^2 \/ U$ をかけると、$z$ の2次方程式になります。
    $ z^2 - (ii Gamma) / (2 pi U) z - a^2 = 0 $
    解の公式を使います。$b = Gamma \/ (4 pi U)$ とおくと、$z$ の係数は $-2 ii b$ なので
    $ z = ii b plus.minus sqrt((ii b)^2 + a^2) = ii b plus.minus sqrt(a^2 - b^2) $
    が、止まる点です。3つの場合を調べます。
    - $Gamma = 2 pi a U$：$b = a \/ 2$ なので、$z = (ii \/ 2 plus.minus sqrt(3) \/ 2) a$ です。円の上の、偏角 $30 degree$ と $150 degree$ の2点です。$b < a$ のあいだは、$|z|^2 = (a^2 - b^2) + b^2 = a^2$ で、止まる点はいつも円の上にあります。
    - $Gamma = 4 pi a U$：$b = a$ なので、2つの点は $z = ii a$ の1点に重なります。
    - $Gamma = 5 pi a U$：$b = 5 a \/ 4$ です。ルートの中が負になり、$z = ii (5 \/ 4 plus.minus 3 \/ 4) a$、つまり $2 ii a$ と $ii a \/ 2$ です。$ii a \/ 2$ は円柱の中なので、水の中で止まるのは $2 ii a$ だけです。
    図1のように、反時計回りの渦は、円柱の上側で一様な流れと逆向きです。そこで打ち消し合う点が、止まる点です。
    #kotae[$z = ii Gamma \/ (4 pi U) plus.minus sqrt(a^2 - (Gamma \/ 4 pi U)^2)$。順に、円の上の $30 degree$ と $150 degree$、$ii a$ の1点、円を離れた $2 ii a$。]

    #zu([1], fig-flow, [3つの場合の流線（遠くの流れは左から右へ）。赤い点が、水の中で流れが止まる点、橙はその点を通る流線。(c) では、橙の輪の中の水は、円柱のまわりを回り続ける。])
  ]
  #verify(
    unit: [$Gamma$ は（速さ）×（長さ）で m²/s です。$Gamma \/ (4 pi U)$ は m で、$a$ と比べられます。$U a^2 \/ z^2$ も $Gamma \/ (2 pi z)$ も m/s で、$f$ の各項の単位がそろっています。],
    limit: [$Gamma = 0$ なら $f = U (1 - a^2 \/ z^2)$ で、止まる点は $z = plus.minus a$ です。上下が対称な流れで、正面と背面で止まります。$a -> 0$ で $Gamma = 0$ なら、一様な流れ $f = U$ に戻ります。],
    number: [$Gamma = 2 pi a U$ のときに求めた止まる点の1つ $z = a ee^(ii pi \/ 6)$ を、$f$ の式に入れて確かめます。$a \/ z = ee^(-ii pi \/ 6)$ から、$f \/ U = 1 - ee^(-ii pi \/ 3) - ii ee^(-ii pi \/ 6)$ です。はじめの2つの項の和は $1 \/ 2 + (sqrt(3) \/ 2) ii$ で、$ii ee^(-ii pi \/ 6)$ も $1 \/ 2 + (sqrt(3) \/ 2) ii$ です。引くと0になり、たしかに止まっています。],
  )
  #pitfall[
    #slip([$c_1 = 0$ と決めつけて、$f = U (1 - a^2 \/ z^2)$ を唯一の答えとする], [円の条件から言えるのは、$c_1$ の実部が0であることだけです。虚部 $q_1$ は、$psi$ に定数 $q_1 ln a$ を足すだけなので、条件に触れません。], [確かめに渦を1つ足し、2つの条件がそのまま成り立つかを見ると気づけます。])
    #slip([$Gamma = 5 pi a U$ で、$ii a \/ 2$ も止まる点に数える], [$f$ の式は円柱の中でも計算できますが、そこに水はありません。], [2つの解の積の大きさは $a^2$ なので、一方が円の外なら、もう一方は必ず円の中です。])
  ]
  #further[
    円柱の上と下で流れの速さが違うと、円柱は流れに垂直な力を受けます。その大きさは $Gamma$ に比例します。$Gamma$ がどんな値になるかは、この問題では無視した水の摩擦で決まります。力の計算は、第59巻第6節「ポテンシャル流」で行います。
  ]
]
