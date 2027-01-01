#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：(a) 長さ 2L の線電荷と、真ん中の平面の点 P。z′ と −z′ の小さな部分の電場の和は、線から遠ざかる向きだけが残る。
// (b) 円輪（斜め上から見る）と、軸の上の点 P。向かい合う2つの部分の電場の和は、軸の向きだけが残る。
#let unit(v) = { let m = calc.sqrt(v.at(0) * v.at(0) + v.at(1) * v.at(1)); (v.at(0) / m, v.at(1) / m) }
#let fig31a = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -1.5), (0, 1.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, 1.6), anchor: "south", lab(fill: c.sub)[$z$])
  line((0, -1.15), (0, 1.15), stroke: (paint: c.red, thickness: 2.2pt))
  let P = (1.5, 0)
  circle(P, radius: 0.035, fill: c.ink, stroke: none)
  for zp in (0.6, -0.6) {
    circle((0, zp), radius: 0.06, fill: white, stroke: (paint: c.red, thickness: 0.8pt))
    line((0, zp), P, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    let u = unit((P.at(0), -zp))
    arr(P, (P.at(0) + 0.55 * u.at(0), P.at(1) + 0.55 * u.at(1)), color: c.orange, w: 0.8pt)
  }
  arr(P, (P.at(0) + 2 * 0.55 * unit((1.5, 0.6)).at(0), 0), color: c.orange, w: 1.3pt)
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.75, -0.03), anchor: "north", lab[$s$])
  content((-0.1, 0.6), anchor: "east", lab[$z'$])
  content((-0.1, -0.6), anchor: "east", lab[$-z'$])
  content((-0.1, 1.15), anchor: "east", lab[$L$])
  content((-0.1, -1.15), anchor: "east", lab[$-L$])
  content((P.at(0) - 0.02, P.at(1) - 0.08), anchor: "north-east", lab[P])
})
#let fig31b = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, -0.5), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, 2.3), anchor: "south", lab(fill: c.sub)[$z$])
  circle((0, 0), radius: (1.0, 0.28), stroke: (paint: c.red, thickness: 1.6pt))
  let P = (0, 1.3)
  circle(P, radius: 0.035, fill: c.ink, stroke: none)
  for xp in (1.0, -1.0) {
    circle((xp, 0), radius: 0.06, fill: white, stroke: (paint: c.red, thickness: 0.8pt))
    line((xp, 0), P, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    let u = unit((-xp, 1.3))
    arr(P, (P.at(0) + 0.55 * u.at(0), P.at(1) + 0.55 * u.at(1)), color: c.orange, w: 0.8pt)
  }
  arr(P, (0, P.at(1) + 2 * 0.55 * unit((1.0, 1.3)).at(1)), color: c.orange, w: 1.3pt)
  line((0, 0), (1.0, 0), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.5, -0.05), anchor: "north", lab[$a$])
  content((0.08, 0.65), anchor: "west", lab[$z$])
  content((P.at(0) - 0.2, P.at(1)), anchor: "east", lab[P])
})
// 図3.2：一様に帯電した円板の軸の上の電場（σ/(2ε0) を単位に）と、遠くでの近似（点電荷）、無限に広い平面の値。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 2.6
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1), xl: [$z \/ a$], yl: [$E_z \/ (sigma \/ (2 epsilon_0))$])
  line((0, sy), (4 * sx, sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  fplot(t => 1 / (2 * t * t), 0.72, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  fplot(t => 1 - t / calc.sqrt(t * t + 1), 0, 4, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.1pt))
  let items = (
    ((paint: c.orange, thickness: 1.1pt), [円板（厳密）]),
    ((paint: c.blue, thickness: 0.8pt, dash: "dashed"), [点電荷の近似]),
    ((paint: c.sub, thickness: 0.7pt, dash: "dotted"), [無限に広い平面]),
  )
  for (i, (st, body)) in items.enumerate() {
    let yy = (0.8 - 0.16 * i) * sy
    line((2.15 * sx, yy), (2.55 * sx, yy), stroke: st)
    content((2.62 * sx, yy), anchor: "west", lab(body))
  }
})

#opener(no: 3, title: [電場の計算], subtitle: [線や面に広がった電荷の電場を、積分で求める])

#goals(time: [80〜100分],
  [一様な線電荷の電場を、打ち消し合う成分を対称性で見分けてから積分で求め、無限に長い直線では $lambda \/ (2 pi epsilon_0 s)$ になることを導ける],
  [一様に帯電した円輪と円板の、軸の上の電場を求め、遠くで点電荷の電場に近づくことを確かめられる],
  [無限に広い平面の電場 $sigma \/ (2 epsilon_0)$ を導き、距離によらない理由を説明できる],
)

#prereq[第2節（電荷密度、電場を積分で書く）、第1巻第6節（置換積分）、第2巻第1節（1次の近似）、第5巻第7節（円筒座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、広がった電荷の電場を積分の形に書きました。この節では、その積分を、まっすぐな線、円輪、円板に一様に広がった電荷で、実際に計算します。

電線は細長い線電荷、帯電した金属板は広い面電荷とみなせることが多く、これらの電場は、この先何度も使います。

計算の中で、2つの技を身につけます。1つは、対称性から打ち消し合う成分を先に見つけて、計算する成分を減らすことです。

もう1つは、得られた式を「遠く」「近く」の極限で確かめることです。

#recall(src: [第1巻第6節、第2巻第1節、第5巻第7節])[
  - 置換積分（第1巻第6節）：積分の変数を $x = g(t)$ と置きかえる方法です。$dif x$ を $g'(t) dif t$ に変え、積分の範囲も、$a = g(alpha)$、$b = g(beta)$ となる $alpha$、$beta$ に変えます。
    $ integral_a^b f(x) dif x = integral_alpha^beta f(g(t)) g'(t) dif t $
  - 1次の近似（第2巻第1節）：$|x|$ が1よりずっと小さいとき、$(1 + x)^n approx 1 + n x$ です。
  - 円筒座標（第5巻第7節）：$z$ 軸からの距離 $s$、$x$ 軸から測った方位角 $phi$、高さ $z$ で点を表します。$z$ 軸のまわりの回転で変わらない配置では、$z$ 軸から遠ざかる向きの単位ベクトルを $hat(bold(s))$ と書きます（第15巻第6節の軸対称な場 $g(s) hat(bold(s))$ と同じ記号です）。
]

#part[線電荷の電場]

#step(1, [打ち消し合う成分を先に見つける])[
  $z$ 軸の上の $-L <= z <= L$ に、線電荷密度 $lambda$ の電荷が一様に広がっています。真ん中の平面（$z = 0$）の上で、線から距離 $s$ の点 P の電場を求めます。

  $z$ 軸のまわりで配置は変わらないので、P を $(s, 0, 0)$ にとります。

  高さ $z'$ の小さな部分（長さ $dif z'$、電荷 $lambda dif z'$）がつくる電場は、$bold(r) - bold(r)' = (s, 0, -z')$ なので
  $ dif bold(E) = (lambda dif z') / (4 pi epsilon_0 (s^2 + z'^2)^(3\/2)) (s, 0, -z') $
  です。高さ $-z'$ の部分と組にすると、$z$ 成分の $-z'$ と $+z'$ が打ち消し合います（図3.1(a)）。

  $y$ 成分はもともと0なので、残るのは $x$ 成分（線から遠ざかる向き）だけです。
]

#zu("3.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig31a, fig31b,
    [(a) 長さ $2 L$ の線電荷], [(b) 半径 $a$ の円輪（斜め上から見る）],
  )
}, [線電荷と円輪がつくる電場。赤が電荷、白い丸が向かい合う2つの小さな部分、細い橙の矢印がそれぞれのつくる電場、太い橙の矢印がその和。(a) では線にそう成分が、(b) では軸に垂直な成分が打ち消し合う。])

#step(2, [残った成分を置換積分で計算する])[
  $x$ 成分を、$z'$ について $-L$ から $L$ まで足し合わせます。
  $ E_x = (lambda s) / (4 pi epsilon_0) integral_(-L)^L (dif z') / (s^2 + z'^2)^(3\/2) $
  分母の $s^2 + z'^2$ を簡単にするため、$z' = s tan alpha$ とおきます。$dif z' = s \/ cos^2 alpha dif alpha$、$s^2 + z'^2 = s^2 \/ cos^2 alpha$ で、$-pi \/ 2 < alpha < pi \/ 2$ では $cos alpha > 0$ なので
  $ (dif z') / (s^2 + z'^2)^(3\/2) = s / (cos^2 alpha) times (cos^3 alpha) / s^3 dif alpha = (cos alpha) / s^2 dif alpha $
  です。$z' = plus.minus L$ には、$tan alpha_0 = L \/ s$ となる $alpha = plus.minus alpha_0$ が対応し、$sin alpha_0 = L \/ sqrt(s^2 + L^2)$ です。したがって
  $ integral_(-L)^L (dif z') / (s^2 + z'^2)^(3\/2) = 1 / s^2 integral_(-alpha_0)^(alpha_0) cos alpha dif alpha = (2 sin alpha_0) / s^2 = (2 L) / (s^2 sqrt(s^2 + L^2)) $
  となり
  $ E_x = (lambda L) / (2 pi epsilon_0 s sqrt(s^2 + L^2)) $
  です。
]

#step(3, [遠くの極限と、無限に長い極限])[
  ステップ2の式を、2つの極限で調べます。
  - 線から十分遠いとき（$s$ が $L$ よりずっと大きいとき）は、根号の中の $L^2$ が無視できて、$sqrt(s^2 + L^2) approx s$ です。
    $ E_x approx (lambda L) / (2 pi epsilon_0 s^2) = (2 L lambda) / (4 pi epsilon_0 s^2) $
    で、$2 L lambda$ は全電荷なので、遠くからは点電荷に見えます。
  - 線が十分長いとき（$L$ が $s$ よりずっと大きいとき）は、$sqrt(s^2 + L^2) approx L$ です。分子と分母の $L$ が約分で消えて、$E_x approx lambda \/ (2 pi epsilon_0 s)$ になります。
]

#theorem(title: [無限に長い直線の電場])[
  線電荷密度 $lambda$ で一様に帯電した、無限に長い直線から距離 $s$ の点の電場は
  $ bold(E) = lambda / (2 pi epsilon_0 s) hat(bold(s)) $
  です。$hat(bold(s))$ は、直線から遠ざかる向きの単位ベクトルです。
]

#readeq[
  - #strong[意味]：電場は直線から放射状に広がり、大きさは距離に反比例します。点電荷（距離の2乗に反比例）よりゆっくり弱まります。
  - #strong[符号]：$lambda > 0$ なら直線から遠ざかる向き、$lambda < 0$ なら直線へ向かう向きです。
  - #strong[単位]：$("C/m") \/ ("C"^2"/(N" dot "m"^2")" times "m") = "N/C"$ です。
  - #strong[確かめ]：距離を2倍にすると、電場は半分になります。有限の長さの線でも、$s$ が $L$ よりずっと小さい点では、この式に近い値になります（ステップ3）。
]

#part[円輪と円板]

#step(4, [円輪の軸の上の電場])[
  半径 $a$ の円輪が $x y$ 平面にあり、全電荷 $Q$ が一様に広がっています。軸の上の点 $upright(P) (0, 0, z)$ の電場を求めます。

  円輪のどの部分も、P から同じ距離 $sqrt(z^2 + a^2)$ にあります。

  向かい合う2つの部分の電場は、軸に垂直な成分が打ち消し合い、軸の向きの成分だけが残ります（図3.1(b)）。

  電荷 $dif Q$ の部分の電場の大きさは $dif Q \/ (4 pi epsilon_0 (z^2 + a^2))$ で、そのうち軸の向きの成分は、$z \/ sqrt(z^2 + a^2)$ 倍です。どの部分でもこの倍率は同じなので、$dif Q$ を足し合わせて $Q$ にすれば
  $ E_z = (Q z) / (4 pi epsilon_0 (z^2 + a^2)^(3\/2)) $
  です。$z = 0$（円輪の中心）では0、$z$ が $a$ よりずっと大きいと $Q \/ (4 pi epsilon_0 z^2)$ で、点電荷の電場です。$Q > 0$ なら、$z < 0$ でも円輪から遠ざかる向き（$E_z < 0$）です。
]

#step(5, [円板を円輪に分ける])[
  半径 $a$ の円板に、面電荷密度 $sigma$ の電荷が一様に広がっています。円板を、半径 $s'$、幅 $dif s'$ の細い円輪に分けます。

  円輪の電荷は $sigma times 2 pi s' dif s'$ です。ステップ4の式の $Q$ と $a$ を、$sigma 2 pi s' dif s'$ と $s'$ に置きかえて足し合わせると
  $ E_z = (sigma z) / (2 epsilon_0) integral_0^a (s' dif s') / (z^2 + s'^2)^(3\/2) $
  です。$u = z^2 + s'^2$ とおくと $dif u = 2 s' dif s'$ なので、積分は
  $ integral_0^a (s' dif s') / (z^2 + s'^2)^(3\/2) = [-1 / sqrt(z^2 + s'^2)]_0^a = 1 / abs(z) - 1 / sqrt(z^2 + a^2) $
  です。$z > 0$ では $abs(z) = z$ なので
  $ E_z = sigma / (2 epsilon_0) (1 - z / sqrt(z^2 + a^2)) $
  です。$z < 0$ では、同じ大きさで向きが逆（$sigma > 0$ なら下向き）になります。
]

#step(6, [遠くでは点電荷に戻る])[
  $z$ が $a$ よりずっと大きいときを調べます。$z \/ sqrt(z^2 + a^2) = (1 + a^2 \/ z^2)^(-1\/2)$ で、$a^2 \/ z^2$ は1よりずっと小さいので、$a^2 \/ z^2$ について1次の近似（$n = -1 \/ 2$）で
  $ (1 + a^2 / z^2)^(-1\/2) approx 1 - a^2 / (2 z^2) $
  です。これを入れると
  $ E_z approx sigma / (2 epsilon_0) times a^2 / (2 z^2) = (pi a^2 sigma) / (4 pi epsilon_0 z^2) $
  となります。$pi a^2 sigma$ は円板の全電荷なので、遠くからは点電荷の電場です（図3.2の破線）。
]

#zu("3.2", fig32, [一様に帯電した円板の軸の上の電場（$z > 0$）。縦軸は $sigma \/ (2 epsilon_0)$ を1とした値。円板に近いところでは無限に広い平面の値に近く、遠いところでは点電荷の近似（破線）に近い。])

#part[無限に広い平面]

#step(7, [平面の電場は、距離によらない])[
  ステップ5の式で、点の高さ $z$ を止めたまま、円板の半径 $a$ を限りなく大きくします。分母の $sqrt(z^2 + a^2)$ が限りなく大きくなって、$z \/ sqrt(z^2 + a^2)$ は0に近づくので
  $ E_z -> sigma / (2 epsilon_0) quad (z > 0) $
  です。$z < 0$ では $-sigma \/ (2 epsilon_0)$ です。
]

#theorem(title: [無限に広い平面の電場])[
  面電荷密度 $sigma$（$sigma > 0$）で一様に帯電した、無限に広い平面の電場は、平面に垂直で平面から遠ざかる向きで、大きさは
  $ E = sigma / (2 epsilon_0) $
  です。平面からの距離によりません。$sigma < 0$ なら、平面へ向かう向きです。
]

平面を横切ると、電場の向きが逆になるので、平面に垂直な成分は $sigma \/ epsilon_0$ だけ跳びます。図3.2では、$z$ が $a$ よりずっと小さいところで、円板の電場が平面の値に近づいています。

円板のすぐ近くでは、円板は無限に広い平面のように見えるからです。

#example("read-7",title: [向かい合う2枚の平面])[
  平面 $z = 0$ に面電荷密度 $sigma$、平面 $z = d$ に $-sigma$ の電荷が、どちらも一様に広がっています（$sigma > 0$）。

  上の定理と重ね合わせで、電場の $z$ 成分を求めます。$z = 0$ の平面の電場は、上で $+sigma \/ (2 epsilon_0)$、下で $-sigma \/ (2 epsilon_0)$ です。

  $z = d$ の平面は電荷が負なので、平面へ向かう向きで、上で $-sigma \/ (2 epsilon_0)$、下で $+sigma \/ (2 epsilon_0)$ です。

  - $0 < z < d$：$sigma \/ (2 epsilon_0) + sigma \/ (2 epsilon_0) = sigma \/ epsilon_0$ です。
  - $z > d$：$sigma \/ (2 epsilon_0) - sigma \/ (2 epsilon_0) = 0$ です。$z < 0$ でも同じく0です。

  電場は2枚のあいだだけにあり、一様で、正の面から負の面へ向かいます。高校物理のコンデンサーの電場は、この形です。
]

#misread[
  「無限に広い平面の電場が距離によらないのは、逆2乗の法則に反する」は誤りです。平面の電場は、逆2乗の電場を重ね合わせた結果です。

  点 P を頂点とする細い円すいを考えます。P が平面から2倍遠ざかると、円すいが平面を切り取る部分までの距離も2倍になり、電荷あたりの電場は $1 \/ 4$ になります。

  けれども、切り取る面積（中の電荷）は4倍になるので、1つの円すいが切り取る部分の電荷が作る電場は、距離によりません。

  しかも無限に広い平面は、P がどれだけ遠ざかっても平面の側のすべての向きを覆うので、足し合わせる円すいの集まりも変わりません。
]

#summary[対称性で打ち消し合う成分を見つけてから、残る成分を積分します。\ 無限に長い直線の電場は $lambda \/ (2 pi epsilon_0 s)$、無限に広い平面の電場は $sigma \/ (2 epsilon_0)$ です。]

#exercise("E3-0", [軸のどこでいちばん強いか],kind:[例題])[
半径 $a>0$ の円輪を、原点を中心に $x y$ 平面に置き、全電荷 $Q>0$ を一様に広げます。軸上の $z>=0$ で電場の大きさが最大となる位置を求めてください。中心でも遠くでも弱いのはなぜですか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  半径 $a$ の半円の弧（$x^2 + y^2 = a^2$、$y >= 0$）に、線電荷密度 $lambda$（$lambda > 0$）の電荷が一様に広がっています。円の中心（原点）の電場を求めなさい。向きも答えなさい。
]

#exercise("s3.2", [3.2])[
  $x$ 軸の上の $0 <= x <= L$ に、線電荷密度 $lambda$ の電荷が一様に広がっています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　線の延長の上の点 $x = L + d$（$d > 0$）の電場を求めなさい。],
    [(2)　$d$ が $L$ よりずっと大きいとき、(1) が点電荷の電場に近づくことを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  半径 $R$ の半球の殻（球面の上半分）に、面電荷密度 $sigma$（$sigma > 0$）の電荷が一様に広がっています。球の中心の電場を、殻を細い円輪に分けて求めなさい。
]

#exercise("s3.4", [3.4])[
  一様に帯電した円板の軸の上の電場（図3.2）は、円板のすぐ近くでは無限に広い平面の値に近く、遠ざかると弱まります。無限に広い平面の電場との違いを、点から見た細い円すいを使って説明しなさい。
]

#deepdive[
  円輪や円板でも、軸の上にない点の電場は、積分を簡単な関数で書き表せません。球・無限に長い円柱・無限に広い平面のように対称性が高いときは、次の節のガウスの法則を使うと、積分せずに電場を求められます（第5節）。

  円輪や円板の対称性だけでは足りません。それ以外のときは、ポテンシャルを使う方法（第7〜9節）や、計算機で解く方法（第18巻第6節「ラプラス方程式の解の性質」）を使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([線電荷の電場を、打ち消す成分を見分けてから積分で求められる], [ステップ1・2、図3.1(a)、確認問題3.1・3.2]),
  ([無限に長い直線の電場の式を導き、遠くと長い線の極限で確かめられる], [ステップ3、無限に長い直線の電場、式を読む、確認問題3.2]),
  ([円輪と円板の軸の上の電場を求め、遠くで点電荷に戻ることを確かめられる], [ステップ4〜6、図3.1(b)・図3.2、確認問題3.3]),
  ([無限に広い平面の電場を導き、距離によらない理由を説明できる], [ステップ7、無限に広い平面の電場、#study-ref("read-7")[解説例「向かい合う2枚の平面」]、よくある誤解、確認問題3.4]),
)

#nextsec([第4節　ガウスの法則])[
  この節の計算は、電荷が対称に並んでいても、積分が長くなりました。次の節では、閉じた面から出ていく電場の流束が、面の中の電荷だけで決まること（ガウスの法則）を、第15巻の逆2乗の場の流束の定理から導きます。
]
]
