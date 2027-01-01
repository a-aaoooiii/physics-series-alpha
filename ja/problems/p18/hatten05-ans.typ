#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：κ = R⁴（根号の中が4）のとき。(a) G(r)/R² = x² + 1/(x² − 1)（x = r/R）と、b² = 2.5R²・3.2R² の線。(b) その2つのイオンの軌道（運動方程式を小さな刻みで追ったもの）
#let fig2a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x0 = 1.0
  let sx = 2.9
  let sy = 0.62
  let G(x) = x * x + 1 / (x * x - 1)
  let px(x) = (x - x0) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (px(2.2) + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 5.4 * sy + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((px(2.2) + 0.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 5.4 * sy + 0.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$b^2$ と $G(r)$（単位 $R^2$）])
  for (x, t) in ((1.0, [$R$]), (calc.sqrt(2), [$sqrt(2) R$]), (2.0, [$2 R$])) {
    line((px(x), -0.05), (px(x), 0.05), stroke: st)
    content((px(x), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for y in (1, 2, 3, 4, 5) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  line((0, 2.5 * sy), (px(2.2), 2.5 * sy), stroke: (paint: c.blue, thickness: 1pt))
  line((px(1.6) + 0.02, 3.2 * sy), (px(2.2), 3.2 * sy), stroke: (paint: c.red, thickness: 1pt))
  line((0, 3.2 * sy), (px(1.6), 3.2 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  curve(x => (px(x), G(x) * sy), 1.112, 2.2, n: 120, stroke: (paint: c.ink, thickness: 1.4pt))
  line((px(calc.sqrt(2)), 0), (px(calc.sqrt(2)), 3 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  circle((px(calc.sqrt(2)), 3 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((px(1.36), 4.6 * sy), anchor: "west", lab(size: 8.5pt)[$G(r)$])
  content((px(2.24), 2.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$2.5$])
  content((px(2.24), 3.2 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$3.2$])
})
#let trace-ion(b2, back) = {
  // R = 1、遠くの速さ 1、質量 1（K0 = 1/2）、κ = 1。4次のルンゲ-クッタ
  let acc(u) = {
    let r2 = u.at(0) * u.at(0) + u.at(1) * u.at(1)
    let d = 0.5 * (2 * r2 - 1) / calc.pow(r2 * (r2 - 1), 2)
    (u.at(2), u.at(3), -2 * d * u.at(0), -2 * d * u.at(1))
  }
  let add(u, k, h) = range(4).map(i => u.at(i) + h * k.at(i))
  let u = (-12.0, calc.sqrt(b2), 1.0, 0.0)
  let pts = ()
  for i in range(900) {
    let r2 = u.at(0) * u.at(0) + u.at(1) * u.at(1)
    if u.at(0) > -3.6 { pts.push((u.at(0), u.at(1))) }
    if r2 < 1.02 or u.at(0) > back or u.at(1) < -2.2 { break }
    let h = calc.min(0.06, 0.05 * (r2 - 1))
    let k1 = acc(u)
    let k2 = acc(add(u, k1, h / 2))
    let k3 = acc(add(u, k2, h / 2))
    let k4 = acc(add(u, k3, h))
    u = range(4).map(i => u.at(i) + h / 6 * (k1.at(i) + 2 * k2.at(i) + 2 * k3.at(i) + k4.at(i)))
  }
  pts
}
#let fig2b = cetz.canvas(length: 0.88cm, {
  import cetz.draw: *
  line((-3.6, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: calc.sqrt(2), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 1, fill: luma(232), stroke: (paint: c.ink, thickness: 0.9pt))
  let p1 = trace-ion(2.5, 3.0)
  let p2 = trace-ion(3.2, 2.9)
  line(..p2, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  line(..p1, stroke: (paint: c.blue, thickness: 1.2pt))
  circle(p1.last(), radius: 0.08, fill: c.blue, stroke: none)
  content((-3.6, calc.sqrt(3.2) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[$b^2 = 3.2 R^2$：通りすぎる])
  content((-3.6, calc.sqrt(2.5) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$b^2 = 2.5 R^2$：つく])
  content((0, -0.35), lab(size: 8pt)[粒])
  content((-1.2, -1.2), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$r = sqrt(2) R$])
})

#solution([5], level: "hatten", title: [電荷0の粒が、イオンをつかまえる], aim: [像から受ける力をポテンシャルエネルギーに直し、角運動量をもって近づく粒子が表面に届く条件を、すべての距離についての1つの不等式にまとめること。], fuda: "18-5, 18-8, 6-5", back: [第5節の電荷0の孤立した導体球の像、第8節の導体球に生じる双極子、第6巻第5節の有効ポテンシャル。衝突径数と断面積は第7巻第9節])[
  #plan[
    (1) では、像から受ける力を無限遠から積分します。像の電荷も位置もイオンとともに変わるので、「$q$ × 像のポテンシャル」をそのまま $U$ とすることはできません。

    (2) では、エネルギーと角運動量の保存から、中心へ向かう速さの2乗を $r$ の関数で表します。表面に届くのは、途中で1度も近づく速さが0にならないときです。この条件を「$b^2 <$（$r$ の関数）」の形に直すと、右辺のいちばん小さい値を求める問題になります。

    (3) は、同じ手順を近似のポテンシャルエネルギーで行って、式を並べます。
  ]
  #solve[
    #strong[(1)]　#strong[イオンが受ける力]。電荷0の孤立した導体球の像は2つあります。中心からイオンの向きに距離 $R^2 \/ r$ の点の $-q R \/ r$ と、中心の $+q R \/ r$ です。イオンからこの2つの像までの距離は、$r - R^2 \/ r = (r^2 - R^2) \/ r$ と $r$ です。中心から遠ざかる向きを正とすると、力は
    $ F(r) &= q / (4 pi epsilon_0) (-(q R) / r dot r^2 / (r^2 - R^2)^2 + (q R) / r dot 1 / r^2) \
      &= -(q^2 R) / (4 pi epsilon_0) (r / (r^2 - R^2)^2 - 1 / r^3) $
    です。かっこの中は正なので、引力です。

    #strong[力を積分する]。無限遠を基準にすると $U(r) = integral_r^infinity F(r') dif r'$ です。$r'$ は積分の変数です。2つの項の積分は
    $ integral_r^infinity r' / (r'^2 - R^2)^2 dif r' = 1 / (2 (r^2 - R^2)), quad integral_r^infinity 1 / r'^3 dif r' = 1 / (2 r^2) $
    です（1つめは $r'^2 - R^2$ を1つの変数とみる置換積分です）。したがって
    $ U(r) = -(q^2 R) / (8 pi epsilon_0) (1 / (r^2 - R^2) - 1 / r^2) = -(q^2 R^3) / (8 pi epsilon_0 r^2 (r^2 - R^2)) $
    です。最後の等号では、$1 \/ (r^2 - R^2) - 1 \/ r^2 = R^2 \/ (r^2 (r^2 - R^2))$ と通分しました。

    この $U$ は、「$q$ × 2つの像がイオンの位置につくるポテンシャル」のちょうど半分です。場をつくる相手（像、つまり粒の表面の電荷）が $q$ といっしょに変わるときは、$1 \/ 2$ がつきます。相手が止まっていて変わらない外の場なら、$1 \/ 2$ はつきません。

    #kotae[像 $-q R \/ r$ と $+q R \/ r$ から受ける力の和を、$r$ から無限遠まで積分すると、示したい式になる。]

    #strong[(2)]　#strong[中心へ向かう速さ]。力は中心を向くので、角運動量 $L$ が保存します。遠くでの速さを $v_0$ とすると $L = m v_0 b$、$K_0 = m v_0^2 \/ 2$ なので、有効ポテンシャルに入る項は
    $ L^2 / (2 m r^2) = (m^2 v_0^2 b^2) / (2 m r^2) = K_0 b^2 / r^2 $
    です。無限遠でポテンシャルエネルギーは0なので、全エネルギーは $K_0$ です。エネルギーの保存から
    $ 1 / 2 m dot(r)^2 = K_0 - K_0 b^2 / r^2 - U(r) $
    です。式を短くするため、$kappa = q^2 R^3 \/ (8 pi epsilon_0 K_0)$ とおきます。$U(r) = -K_0 kappa \/ (r^2 (r^2 - R^2))$ なので
    $ 1 / 2 m dot(r)^2 = K_0 / r^2 (r^2 + kappa / (r^2 - R^2) - b^2) $
    と書けます。

    #strong[表面に届く条件]。遠くから近づくイオンは $dot(r) < 0$ です。向きを変えて遠ざかり始めるには、途中で $dot(r) = 0$ にならなければなりません。そこで
    $ G(r) = r^2 + kappa / (r^2 - R^2) $
    とおくと、$R < r$ のすべての $r$ で $b^2 < G(r)$ なら、$dot(r)$ は0にならず、イオンは表面に届きます。逆に、$b^2 > G(r)$ となる距離があれば、イオンはそこに入れず、その手前で向きを変えます。

    条件は、$b^2$ が $G(r)$ の最小値より小さいことです。$y = r^2 - R^2$（$y > 0$）とおくと
    $ G = R^2 + y + kappa / y = R^2 + 2 sqrt(kappa) + (sqrt(y) - sqrt(kappa) / sqrt(y))^2 $
    です。2乗の項は0以上で、$y = sqrt(kappa)$ のとき0になるので、最小値は $R^2 + 2 sqrt(kappa)$ です。

    イオンが粒につく条件は $b^2 < R^2 + 2 sqrt(kappa)$ です。ちょうど等しいときは、$r^2 = R^2 + sqrt(kappa)$ の円に近づき続けます。このような $b$ は1つの値だけなので、面積には影響しません。$b_"max"^2 = R^2 + 2 sqrt(kappa)$ から、つかまる断面積が求められます。
    $ S_"c" = pi (R^2 + 2 sqrt(kappa)) = pi R^2 (1 + sqrt((4 kappa) / R^4)) = pi R^2 (1 + sqrt(q^2 / (2 pi epsilon_0 R K_0))) $

    #kotae[$b^2 < R^2 + 2 sqrt(kappa)$、$kappa = q^2 R^3 \/ (8 pi epsilon_0 K_0)$。\ $S_"c" = pi R^2 (1 + sqrt(q^2 \/ (2 pi epsilon_0 R K_0)))$。]

    #strong[(3)]　#strong[双極子とみなした $U$]。イオンが粒の位置につくる電場の大きさは $E = q \/ (4 pi epsilon_0 r^2)$ です。導体球には、電場の向きに双極子モーメント $p = 4 pi epsilon_0 R^3 E = q R^3 \/ r^2$ が生じます。双極子が、その軸の上の距離 $r$ の点につくる電場の大きさは $2 p \/ (4 pi epsilon_0 r^3)$ なので、イオンが受ける引力の大きさは
    $ q dot (2 p) / (4 pi epsilon_0 r^3) = (q^2 R^3) / (2 pi epsilon_0 r^5) $
    です。無限遠から積分すると
    $ U_"双" (r) = -integral_r^infinity (q^2 R^3) / (2 pi epsilon_0 r'^5) dif r' = -(q^2 R^3) / (8 pi epsilon_0 r^4) = -(K_0 kappa) / r^4 $
    です。(1) の式で $r$ が $R$ よりずっと大きいとして、$r^2 - R^2$ を $r^2$ とみなした形と一致します。$E$ と $p$ で書くと、$U_"双" = -p E \/ 2$ です。ここでも、双極子が $q$ といっしょに変わるので、$1 \/ 2$ がつきます。

    #strong[近似の断面積]。(2) と同じ手順で考えると、中心まで落ちこむのは、$r > 0$ のどの距離でも $b^2 < r^2 + kappa \/ r^2$ が成り立つときです。右辺の最小値は $r^2 = sqrt(kappa)$ のときの $2 sqrt(kappa)$ なので、断面積は $2 pi sqrt(kappa)$ です。

    #strong[くらべる]。(2) の結果は
    $ S_"c" = pi R^2 + 2 pi sqrt(kappa) $
    と、2つの部分の和になっています。$pi R^2$ は、引力がなくてもまっすぐ当たる、粒の断面そのものです。$2 pi sqrt(kappa)$ は、大きさのない双極子の引力だけでつかまる断面積です。近似なしの答えが、この2つのちょうど和になっています。

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 7mm, row-gutter: 5pt, align: center + bottom,
        fig2a, fig2b,
        [(a) $G(r)$ と、2つの $b^2$], [(b) 2つのイオンの軌道],
      )
    }, [数値の場合（$kappa = R^4$）。(a) $G(r)$ は $r = sqrt(2) R$ で最小値 $3 R^2$ をとる。$b^2 = 3.2 R^2$（赤）は $G$ のグラフにぶつかり、そこで向きを変える。$b^2 = 2.5 R^2$（青）はぶつからない。(b) 運動方程式を追った軌道。橙の破線は $r = sqrt(2) R$。])

    #strong[数値]。$q^2 \/ (2 pi epsilon_0) = 2 times e^2 \/ (4 pi epsilon_0) = 2.88 "eV" dot "nm"$ なので、根号の中は
    $ q^2 / (2 pi epsilon_0 R K_0) = 2.88 / (40 times 0.018) = 2.88 / 0.72 = 4 $
    です。$sqrt(4) = 2$ なので、$S_"c" = 3 pi R^2$ で、粒の断面の3倍です。値は
    $ S_"c" = 3 pi times (40 times 10^(-9))^2 approx 1.5 times 10^(-14) space "m"^2 $
    です。$b_"max" = sqrt(3) R approx 69$~nm で、粒の縁から約 29 nm 外を通るはずのイオンまで、つかまります（図2）。

    #kotae[$U_"双" = -q^2 R^3 \/ (8 pi epsilon_0 r^4)$、断面積は $2 pi sqrt(kappa)$。\ $S_"c" = pi R^2 + 2 pi sqrt(kappa)$ は、粒の断面と、双極子の引力の分の和。\ 数値では粒の断面の3倍で、$1.5 times 10^(-14) space "m"^2$。]
  ]
  #verify(
    unit: [$q^2 \/ (epsilon_0 R)$ は J なので、$q^2 R^3 \/ epsilon_0$ は J·m⁴ です。$K_0$ で割った $kappa$ は m⁴ になります。$sqrt(kappa)$ は面積で、$R^2$ と足せます。],
    limit: [$K_0 -> infinity$（とても速いイオン）では $kappa -> 0$ で、$S_"c" -> pi R^2$ です。引力に曲げられるひまがなく、まっすぐ当たるものだけがつかまります。$K_0 -> 0$ では $S_"c"$ が限りなく大きくなり、$2 pi sqrt(kappa)$ の項がほとんどを占めます。],
    number: [$kappa = R^4$ では、$r = sqrt(2) R$ での $G$ は $2 R^2 + R^4 \/ R^2 = 3 R^2$ です。少しずらした $r^2 = 1.5 R^2$ では $3.5 R^2$、$r^2 = 3 R^2$ でも $3.5 R^2$ で、どちらも大きくなります。],
  )
  #pitfall[
    #slip([$U$ を「$q$ × 像がつくるポテンシャル」とする], [像の電荷 $plus.minus q R \/ r$ は、イオンが近づくにつれて大きくなります。はじめから今の大きさの像があったわけではないので、仕事は半分です。], [数値では、$S_"c"$ が粒の断面の $1 + 2 sqrt(2) approx 3.8$ 倍になります。$U$ を微分して力 $-upright(d) U \/ upright(d) r$ に戻すと、像から受ける力の2倍になることで気づけます。])
    #slip([中心の像 $+q R \/ r$ を忘れる], [それは接地した球の像です。この粒は孤立していて、全電荷は0のままです。], [$U$ は $-q^2 R \/ (8 pi epsilon_0 (r^2 - R^2))$ となり、遠くで $1 \/ r^2$ に比例します。電荷0の粒の双極子なら $1 \/ r^4$ のはずです。数値では、$S_"c"$ が $4 pi R^2$ になります。])
    #slip([表面 $r = R$ で $dot(r)$ が実数なら届く、とする], [表面の近くでは $U$ が負で限りなく大きくなるので、この条件はどんな $b$ でも満たされます。途中で向きを変えるかどうかを調べていません。], [$b$ に上限がなくなり、断面積が無限大になってしまいます。図2の赤い線のように、表面より外で $G(r)$ のグラフにぶつかる場合を見落としています。])
  ]
  #further[
    導体の粒でなくても、電場の中では原子や分子に双極子が生じ、同じ $1 \/ r^4$ の引力でイオンを引きよせます。電場に比例して双極子が生じるしくみは、第22巻第1節「分極」で扱います。断面積 $2 pi sqrt(kappa)$ が $1 \/ sqrt(K_0)$ に比例するので、遅いイオンほどつかまりやすくなります。
  ]
]
