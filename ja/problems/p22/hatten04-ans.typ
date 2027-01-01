#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：球殻（a/b = 0.90）の中心を通る断面での流線。左 鉄（μr = 5000）の B、右 誘電体（εr = 10）の D。
// 軸のまわりに対称な湧き出しのない場では、軸から流線までを通る流束 2πψ が流線にそって一定。
// ψ = g(r) sin²θ で、g は空洞 C r²/2、殻 m(A r²/2 + F/r)、外 r²/2 + G/r（m は μr か εr。外の一様な場を1とする）。
// g は r とともに増えるので、θ ごとに g(r) = ψ/sin²θ を二分法で解いて流線を描く。
#let shell-lines(ox, m, col, ys, ring, w: 0.7pt) = {
  import cetz.draw: *
  let b = 1.15
  let a = 0.9 * b
  let k = calc.pow(a / b, 3)
  let C = 9 * m / ((2 * m + 1) * (m + 2) - 2 * calc.pow(m - 1, 2) * k)
  let A = (2 * m + 1) * C / (3 * m)
  let F = -(m - 1) * a * a * a * C / (3 * m)
  let G = b * b * b * (1 - A + F / (b * b * b))
  let g(r) = if r < a { C * r * r / 2 } else if r < b { m * (A * r * r / 2 + F / r) } else { r * r / 2 + G / r }
  let bx = 2.45
  circle((ox, 0), radius: b, fill: ring, stroke: (paint: c.ink, thickness: 0.5pt))
  circle((ox, 0), radius: a, fill: white, stroke: (paint: c.ink, thickness: 0.5pt))
  for y0 in ys {
    // 遠く（x = −bx）で軸からの距離が y0 の流線
    let r0 = calc.sqrt(bx * bx + y0 * y0)
    let psi = g(r0) * calc.pow(y0 / r0, 2)
    let t0 = calc.atan(y0 / bx) / 1rad
    let n = 150
    let pts = range(n + 1).map(i => {
      // 端のほうを細かく刻む
      let t = t0 + (calc.pi - 2 * t0) * i / n
      let target = psi / calc.pow(calc.sin(t), 2)
      let lo = 0.0001
      let hi = 4.0
      for _ in range(34) {
        let mid = (lo + hi) / 2
        if g(mid) < target { lo = mid } else { hi = mid }
      }
      (lo * calc.cos(t), lo * calc.sin(t))
    })
    for s in (1, -1) {
      let q = pts.rev().map(p => (ox + p.at(0), s * p.at(1)))
      line(..q, stroke: (paint: col, thickness: w))
      line(q.at(6), q.at(9), stroke: (paint: col, thickness: w), mark: (end: "stealth", fill: col, scale: 0.4))
    }
  }
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ys = (0.2, 0.55, 0.9, 1.25, 1.6, 1.95)
  shell-lines(0, 5000, c.green, ys, c.sub.lighten(55%))
  shell-lines(6.0, 10, c.purple, ys, c.orange.lighten(70%))
  content((0, -2.3), anchor: "north", lab(size: 8.5pt)[鉄（$mu_upright(r) = 5000$）の殻と $bold(B)$ の流線])
  content((6.0, -2.3), anchor: "north", lab(size: 8.5pt)[誘電体（$epsilon_upright(r) = 10$）の殻と $bold(D)$ の流線])
})

#solution([4], level: "hatten", title: [鉄の殻で磁場をさえぎる], aim: [自由な電流のない磁場を、境界値問題として解くこと。できた式から、さえぎる強さを決めているものを読み取ること。], fuda: "22-4, 22-7, 22-8, 18-8", back: [第7節の、自由な電流がないときの $bold(H)$ と置きかえ、第8節の境界条件（磁場）、第4節の誘電体の球、第18巻第8節の導体球の解き方])[
  #plan[
    自由な電流がないので、静電場と同じように、$bold(H)$ を、ある関数の勾配で書けます。すると、一様な電場の中の誘電体の球と同じ形の問題になります。違うのは、領域が3つ、境目が2つあることです。

    どの領域でも、$r cos theta$ と $cos theta \/ r^2$ の組み合わせを使います。残る定数は4つで、境目の条件も4つです。知りたい空洞の定数だけを残して、ほかを消します。

    (3) は、電場の問題の方程式と境目の条件が、磁場の問題と文字の置きかえで同じになることを使います。
  ]
  #solve[
    #strong[(1)]　#strong[勾配で書く]　球殻とそのまわりには自由な電流がないので、どこでも $op("rot") bold(H) = bold(0)$ です。だから、$bold(H) = -nabla u$ となる関数 $u$ があります。どの領域でも、$bold(B)$ は $bold(H)$ の定数倍です（真空では $mu_0$ 倍、鉄では $mu_upright(r) mu_0$ 倍）。$op("div") bold(B) = 0$ から $op("div") bold(H) = 0$、つまり、3つの領域のそれぞれで $nabla^2 u = 0$ です。

    #strong[3つの領域の形]　球の中心を原点、$bold(B)_0$ の向きを $z$ 軸、$H_0 = B_0 \/ mu_0$ とします。遠くでは $bold(H)$ が一様な $H_0$ に近づくので、$u$ は $-H_0 r cos theta$ に近づきます。空洞では、中心で無限大になる $cos theta \/ r^2$ は使えません。そこで、次の形をおきます。
    $ "空洞（" r < a "）：" quad & u = -C r cos theta \
      "鉄（" a < r < b "）：" quad & u = -A r cos theta + F (cos theta) / r^2 \
      "外（" r > b "）：" quad & u = -H_0 r cos theta + G (cos theta) / r^2 $
    $C$、$A$、$F$、$G$ は定数です。どの形も、ラプラス方程式を満たします。

    #strong[境目の条件]　自由な面電流がないので、$bold(H)$ の接線成分がつながります。これは、$u$ がつながることと同じです。また、$bold(B)$ の法線成分、つまり $-mu partial u \/ partial r$ がつながります（$mu$ は、その領域の透磁率）。どの条件でも、両辺に $cos theta$ が共通なので、消えて数の式になります。
    $ r = a : quad & C = A - F / a^3, quad C = mu_upright(r) (A + (2 F) / a^3) \
      r = b : quad & A - F / b^3 = H_0 - G / b^3, quad mu_upright(r) (A + (2 F) / b^3) = H_0 + (2 G) / b^3 $

    #strong[連立を解く]　$r = a$ の2つの式から、$A$ と $F$ を $C$ で表します。2つめの式を $mu_upright(r)$ で割り、1つめの式の2倍と足すと、$F$ が消えます。1つめの式から $F \/ a^3 = A - C$ も求まります。
    $ A = (2 mu_upright(r) + 1) / (3 mu_upright(r)) C, quad F / a^3 = A - C = - (mu_upright(r) - 1) / (3 mu_upright(r)) C $

    $r = b$ の2つの式からは、いらない $G$ を消します。1つめの式の2倍と2つめの式を足して
    $ (mu_upright(r) + 2) A + 2 (mu_upright(r) - 1) F / b^3 = 3 H_0 $
    となります。ここに $A$ と、$F \/ b^3 = (F \/ a^3)(a \/ b)^3$ を入れ、両辺に $3 mu_upright(r)$ をかけます。
    $ ((mu_upright(r) + 2)(2 mu_upright(r) + 1) - 2 (mu_upright(r) - 1)^2 (a / b)^3) C = 9 mu_upright(r) H_0 $

    空洞の中では $u = -C r cos theta = -C z$ なので、$bold(H) = -nabla u$ は $z$ の向きに一様で、大きさは $C$ です。空洞も外も真空なので $B \/ B_0 = mu_0 C \/ (mu_0 H_0) = C \/ H_0$ で、示す式になります。

    #strong[ほかに解はないこと]　条件をすべて満たす $u$ が2つあったとし、差を $w$ とします。$w$ は遠くで0に近づき、境目で $w$ も $mu partial w \/ partial r$ もつながります。公式 $op("div")(w nabla w) = |nabla w|^2 + w nabla^2 w$ を $mu$ 倍して、3つの領域で積分して足すと、境目の項は打ち消し合い、遠くの項は0になります。残るのは $integral mu |nabla w|^2 dif V = 0$ なので、$w = 0$ です。

    #kotae[$u$ と $mu partial u \/ partial r$ を $r = a$、$b$ でつなぐ。空洞では $u = -C z$ で、磁場は一様。\ $C \/ H_0 = 9 mu_upright(r) \/ ((2 mu_upright(r) + 1)(mu_upright(r) + 2) - 2 (mu_upright(r) - 1)^2 (a \/ b)^3)$。]

    #strong[(2)]　$k = (a \/ b)^3$ とおいて、分母を $mu_upright(r)$ について整理します。
    $ (2 mu_upright(r) + 1)(mu_upright(r) + 2) - 2 (mu_upright(r) - 1)^2 k = 2 (1 - k) mu_upright(r)^2 + (5 + 4 k) mu_upright(r) + 2 (1 - k) $
    $mu_upright(r)$ がとても大きいときは、第1項だけを残せます。分子の $9 mu_upright(r)$ と約分して
    $ B / B_0 approx 9 / (2 mu_upright(r) (1 - a^3 \/ b^3)) $
    です。第2項を捨てたので、$2 mu_upright(r) (1 - k)$ が $5 + 4 k$（9以下の数）よりずっと大きいときに使えます。

    数値では、$2 times 5000 times (1 - 0.729) = 2710$ で、9よりずっと大きいので使えます。
    $ B / B_0 approx 9 / 2710 approx 3.3 times 10^(-3) $
    およそ300分の1です。

    殻がうすいときは、$a = b - t$ なので、1次の近似で
    $ 1 - a^3 / b^3 = 1 - (1 - t / b)^3 approx (3 t) / b quad "より" quad B / B_0 approx (3 b) / (2 mu_upright(r) t) $
    です。空洞の磁場は、厚さに反比例します。厚さを2倍にすると、およそ $1 \/ 2$ 倍になります。

    厚さを増やすと $a \/ b$ が小さくなり、$1 - a^3 \/ b^3$ は大きくなりますが、1をこえません。だから、$B \/ B_0$ を小さくできるのは、およそ $9 \/ (2 mu_upright(r))$ までです。$mu_upright(r) = 5000$ なら $9 times 10^(-4)$、およそ1100分の1です。うすいうちは厚くするほど磁場が弱まりますが、やがて遮蔽の効果が頭打ちになり、あとは材料の $mu_upright(r)$ で決まります。

    #kotae[$B \/ B_0 approx 9 \/ (2 mu_upright(r) (1 - a^3 \/ b^3))$。数値では $3.3 times 10^(-3)$、およそ300分の1。\ うすい殻では $3 b \/ (2 mu_upright(r) t)$ なので、厚さを2倍にすると $1 \/ 2$ 倍。\ 厚さを増やしても、小さくできるのは、およそ $9 \/ (2 mu_upright(r))$ まで。]

    #strong[(3)]　電場の問題と磁場の問題を並べます。自由な電荷も自由な電流も、殻とそのまわりにはありません。

    #align(center, table(columns: (auto, auto, auto), align: (left, left, left), inset: (x: 8pt, y: 4.5pt), stroke: 0.5pt + c.sub,
      [], [磁場], [電場],
      [勾配で書ける], [$op("rot") bold(H) = bold(0)$], [$op("rot") bold(E) = bold(0)$],
      [湧き出しがない], [$op("div") (mu bold(H)) = 0$], [$op("div") (epsilon bold(E)) = 0$],
      [接線成分], [$bold(H)$ がつながる], [$bold(E)$ がつながる],
      [法線成分], [$mu bold(H)$ がつながる], [$epsilon bold(E)$ がつながる],
      [遠く], [一様な $bold(H)_0$], [一様な $bold(E)_0$],
    ))

    $bold(H)$ を $bold(E)$ に、$mu_upright(r)$ を $epsilon_upright(r)$ に置きかえると、すべての条件が重なります。だから、答えも置きかえられます。$epsilon_upright(r) = 10$ では、(2) の近い式は使えないので、(1) の式に入れます。
    $ E / E_0 = (9 times 10) / (21 times 12 - 2 times 9^2 times 0.729) = 90 / (252 - 118.1) approx 0.67 $

    #strong[流線の行き先]　$bold(B)$ には湧き出しがないので、流線は途中で終わりません。遠くから来た流線は、空洞を通るか、殻の中を回って空洞をよけるか、どちらかです。鉄の表面では、流線が法線から大きく離れる向きに折れるので、鉄に入った流線は殻にそって走ります。

    2つの道を通る量を、中心を通り $bold(B)_0$ に垂直な断面で比べます。断面積は、殻がおよそ $2 pi b t$、空洞がおよそ $pi b^2$ です。この断面では $bold(H)$ は境目にそっていて、殻と空洞でつながるので、$bold(B)$ は鉄の中のほうが $mu_upright(r)$ 倍大きくなります。だから、殻の中を回る流束は、空洞を通る流束のおよそ $2 mu_upright(r) t \/ b$ 倍です。

    鉄の殻では、厚さが $b$ の $1 \/ 10$ しかなくても、これが $2 times 5000 times 0.10 = 1000$ 倍になり、ほとんどの流線が殻の中を回ります（図1の左）。誘電体では、$bold(D)$ の流線が同じようにふるまいますが、$2 times 10 times 0.10 = 2$ 倍しかありません。空洞を通り抜ける流線が、多く残ります（図1の右）。

    #zu([1], fig1, [どちらも $a \/ b = 0.90$ の球殻。左の鉄では、球殻に入った流線が殻の中を回り、空洞をよける。右の誘電体では、殻を通り抜けて空洞に入る流線が多く残る。])

    静電場を完全にさえぎるには、導体（金属）の殻を使います。導体には自由に動ける電荷があり、外側の表面に集まって、電場の流線をそこで終わらせるからです。磁場には、電荷にあたるもの（流線を終わらせるもの）がないので、鉄の殻では、流線をよけさせることしかできません。

    #kotae[$E \/ E_0 approx 0.67$ 倍。\ 鉄では $mu_upright(r)$ が大きいので、ほとんどの流線が殻の中を回って空洞をよける。$epsilon_upright(r) = 10$ では、殻の中を回る分が足りず、空洞を通る分が多く残る。静電場を完全にさえぎるのは、導体の殻。]
  ]
  #verify(
    unit: [$mu_upright(r)$ も $a \/ b$ も単位のない数なので、$B \/ B_0$ にも単位がありません。$C$、$A$、$F \/ a^3$、$G \/ b^3$ は、どれも $H_0$ と同じ A/m です。],
    limit: [$mu_upright(r) = 1$（殻が真空）とすると、分母は $3 times 3 = 9$ で $B \/ B_0 = 1$ です。$a -> 0$ では、$9 mu_upright(r) \/ ((2 mu_upright(r) + 1)(mu_upright(r) + 2))$ になります。これは、鉄の球の中の $bold(H)$ の割合 $3 \/ (mu_upright(r) + 2)$ と、広い鉄の中の小さな球形の空洞の割合 $3 mu_upright(r) \/ (2 mu_upright(r) + 1)$ の積です。どちらも、誘電体の球と球形のすき間の結果の置きかえで、合っています。],
    number: [$mu_upright(r) = 5000$、$a \/ b = 0.90$ で、近似をしない (1) の式は $3.31 times 10^(-3)$、近い式は $3.32 times 10^(-3)$ です。違いは1%より小さく、近い式を使ってよいことがわかります。],
  )
  #pitfall[
    - (1) で、法線成分の条件に $mu$ をつけ忘れる誤り：$bold(H)$ の法線成分をつなげることになり、答えは $C = A = H_0$、$F = G = 0$ で、$mu_upright(r)$ によらず $B = B_0$ です。鉄を置いても何も変わらないことになるので、気づけます。
    - (1) で、空洞の磁場を $mu_upright(r) mu_0 C$ とする誤り：空洞は真空なので $mu_0 C$ です。(2) の数値では $B \/ B_0 approx 17$ となり、さえぎるはずの殻が磁場を強めることになって、気づけます。
    - (3) で、(2) の近い式に $epsilon_upright(r) = 10$ を入れる誤り：$9 \/ (2 times 10 times 0.271) approx 1.7$ 倍となり、1をこえてしまいます。近い式の条件 $2 epsilon_upright(r) (1 - a^3 \/ b^3) = 5.4$ が、9よりずっと大きくはないことを確かめると気づけます。
  ]
  #further[
    同じ量の鉄でも、1枚の厚い殻にするより、すき間を十分にあけて何枚かの殻に分けるほうが、よくさえぎれます。1枚めで弱くなった磁場を、2枚めがさらに弱めるので、弱まる割合がおよそかけ算になるからです。磁場をきらう精密な測定では、この方法が使われています。
  ]
]
