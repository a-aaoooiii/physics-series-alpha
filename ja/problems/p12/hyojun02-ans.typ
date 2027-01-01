#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 速さの違う層を重ねたときの折れ線の道。(b) 層を限りなく薄くした、なめらかな道
// sinψ/v = 一定。(a) は5つの層で sinψ = 0.24, 0.42, 0.60, 0.78, 0.94。(b) は sinψ = 0.15 + 0.85 (深さ/全体)
#let fig-layers = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ss = (0.24, 0.42, 0.60, 0.78, 0.94)
  let h = 0.62
  let W = 4.7
  // (a)
  for i in range(5) {
    rect((0, -i * h), (W, -(i + 1) * h), fill: if calc.rem(i, 2) == 0 { c.blue-l } else { white }, stroke: (paint: c.sub, thickness: 0.4pt))
    content((W + 0.08, -(i + 0.5) * h), anchor: "west", lab(size: 8pt, fill: c.sub)[$v_#(i + 1)$])
  }
  let pts = ((0.45, 0.0),)
  for i in range(5) {
    let q = pts.last()
    let t = ss.at(i) / calc.sqrt(1 - ss.at(i) * ss.at(i))
    pts.push((q.at(0) + h * t, q.at(1) - h))
  }
  line(..pts, stroke: (paint: c.blue, thickness: 1.4pt))
  for i in range(1, 5) { circle(pts.at(i), radius: 0.05, fill: c.blue, stroke: none) }
  let q3 = pts.at(3)
  line((q3.at(0), q3.at(1) + 0.55), (q3.at(0), q3.at(1) - 0.58), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  arc(q3, start: -90deg, stop: -90deg + calc.asin(0.78), radius: 0.42, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt))
  content((q3.at(0) - 0.08, q3.at(1) - 0.36), anchor: "east", lab(fill: c.red)[$psi_4$])
  content((W / 2, -5 * h - 0.12), anchor: "north", lab(size: 8.5pt)[(a) 層を重ねる])
  // (b)
  let x0 = 6.2
  rect((x0, 0), (x0 + W, -5 * h), fill: c.blue-l, stroke: (paint: c.sub, thickness: 0.4pt))
  let n = 200
  let g = ((x0 + 0.45, 0.0),)
  for i in range(n) {
    let s = 0.15 + 0.82 * (i + 0.5) / n
    let q = g.last()
    g.push((q.at(0) + 5 * h / n * s / calc.sqrt(1 - s * s), q.at(1) - 5 * h / n))
  }
  line(..g, stroke: (paint: c.blue, thickness: 1.4pt))
  let m = g.at(110)
  let sm = 0.15 + 0.82 * 110 / n
  line((m.at(0), m.at(1) + 0.55), (m.at(0), m.at(1) - 0.75), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  arc(m, start: -90deg, stop: -90deg + calc.asin(sm), radius: 0.5, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt))
  content((m.at(0) + 0.22, m.at(1) - 0.68), anchor: "center", lab(fill: c.red)[$psi$])
  content((x0 + W - 0.1, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[速さ $v(y)$])
  content((x0 + W / 2, -5 * h - 0.12), anchor: "north", lab(size: 8.5pt)[(b) 層を限りなく薄くする])
})

#solution([2], level: "hyojun", title: [いちばん早い道は、境目で折れる], aim: [第一積分「$(sin psi) \/ v$ が一定」の意味を、境目で折れる道から組み立てること。方程式を解かずに、第一積分から道の形を読むこと。], fuda: "12-2, 12-4", back: [第2節の折れ線で考える停留、第4節の第一積分と最速降下線])[
  #plan[
    道の形は、境目を横切る点の位置 $u$ だけで決まります。まず、$T(u)$ をふつうの関数として微分し、停留の条件を角で読みかえます。層をいくつ重ねても、となり合う2つの層のあいだで同じ条件が成り立つので、$(sin psi) \/ v$ は全部の層で同じ値です。これを汎関数の第一積分と見比べると、第一積分が「向きと速さの関係」を表しているとわかります。(4) は、この関係だけを使って形を読みます。
  ]
  #solve[
    #strong[(1)]　A から $(u, 0)$ までの長さは $sqrt(3^2 + u^2)$、$(u, 0)$ から B までの長さは $sqrt(4^2 + (7 - u)^2)$ です。それぞれを速さで割って足します。
    $ T(u) = sqrt(9 + u^2) / v_1 + sqrt(16 + (7 - u)^2) / v_2 $
    $u$ で微分すると、2つ目の項は $7 - u$ の微分から $-1$ がかかるので
    $ (dif T) / (dif u) = 1 / v_1 u / sqrt(9 + u^2) - 1 / v_2 (7 - u) / sqrt(16 + (7 - u)^2) $
    です。固い地面では、横に進む長さが $u$、道の長さが $sqrt(9 + u^2)$ なので、その比 $u \/ sqrt(9 + u^2)$ は $sin psi_1$ です。同じように、砂地での比 $(7 - u) \/ sqrt(16 + (7 - u)^2)$ は $sin psi_2$ です。したがって
    $ (dif T) / (dif u) = (sin psi_1) / v_1 - (sin psi_2) / v_2 $
    で、これが0になる条件が、問題文の式です。

    最も短いことは、$dif T \/ upright(d) u$ の符号からわかります。横切る点を右へ動かすと（$u$ を増やすと）、固い地面の道は寝ていき、砂地の道は立っていくので、$sin psi_1$ は増え、$sin psi_2$ は減ります。そのため $dif T \/ upright(d) u$ は $u$ とともに増え続け、停留点の左では負、右では正です。$T(u)$ は停留点まで減り、そのあと増えるので、停留点で最も短くなります。
    #kotae[$T(u) = sqrt(9 + u^2) \/ v_1 + sqrt(16 + (7 - u)^2) \/ v_2$。$dif T \/ upright(d) u = (sin psi_1) \/ v_1 - (sin psi_2) \/ v_2$ は $u$ とともに増えるので、0になるところで最も短い。]

    #strong[(2)]　$u = 4$ では、固い地面の道の長さは $sqrt(9 + 16) = 5$~m、砂地の道の長さは $sqrt(16 + 9) = 5$~m です。$sin psi_1 = 4 \/ 5$、$sin psi_2 = 3 \/ 5$ なので
    $ (sin psi_1) / v_1 = 0.80 / 4.0 = 0.20 "s/m", quad (sin psi_2) / v_2 = 0.60 / 3.0 = 0.20 "s/m" $
    で、等しくなります。かかる時間は次のとおりです。
    $ T(4) = 5 / 4 + 5 / 3 = 35 / 12 approx 2.92 "s" $

    A と B を結ぶ線分は $y = 3 - x$ なので、境目を $u = 3$ で横切ります。長さは固い地面で $3 sqrt(2)$~m、砂地で $4 sqrt(2)$~m です。
    $ T(3) = (3 sqrt(2)) / 4 + (4 sqrt(2)) / 3 = (25 sqrt(2)) / 12 approx 2.95 "s" $
    線分より約 0.03 s 早く着きます。速く走れる固い地面を長めに、遅い砂地を短めに通る道です。
    #kotae[$(sin psi) \/ v$ はどちらも 0.20 s/m。$T(4) = 35 \/ 12 approx 2.92$~s で、線分の約 2.95 s より短い。]

    #strong[(3)]　速さが $v_1, v_2, v_3, dots$ の薄い層が、上から順に重なっているとします（図2 (a)）。道の全体がいちばん早いなら、となり合う2つの層を通る部分だけを取り出しても、いちばん早くなっています。そうでなければ、その部分だけを取りかえて、全体をもっと早くできるからです。そこで、どの境目でも (1) の条件が成り立ちます。
    $ (sin psi_1) / v_1 = (sin psi_2) / v_2 = (sin psi_3) / v_3 = dots.c $
    層を限りなく薄くすると、折れ線はなめらかな曲線に近づき、速さは $v(y)$ になります（図2 (b)）。等しい関係は層の数によらないので、極限でも、道に沿って $(sin psi) \/ v(y)$ は一定です。

    #zu([2], fig-layers, [(a) 速さの違う層を重ねると、道は境目ごとに折れ、$(sin psi) \/ v$ はどの層でも等しい（図は、下の層ほど速い場合）。(b) 層を限りなく薄くすると、なめらかな曲線になる。点線は層に垂直な線。])

    次に、第一積分を計算します。$f$ を $y'$ で偏微分すると、$v$ は $y$ だけの関数なのでそのまま残り、$partial f \/ partial y' = y' \/ (v sqrt(1 + y'^2))$ です。したがって
    $ y' (partial f) / (partial y') - f = y'^2 / (v sqrt(1 + y'^2)) - (1 + y'^2) / (v sqrt(1 + y'^2)) = - 1 / (v sqrt(1 + y'^2)) $
    です。道に沿って $x$ が $dif x$ だけ増えるとき、道の長さは $dif s = sqrt(1 + y'^2) dif x$ だけ増えます。$psi$ は層に垂直な線からの角なので、$sin psi$ は横に進む割合です。
    $ sin psi = (dif x) / (dif s) = 1 / sqrt(1 + y'^2) $
    したがって、第一積分は $-(sin psi) \/ v(y)$ です。これが一定であることと、$(sin psi) \/ v(y)$ が一定であることは、同じ内容です。
    #kotae[どの境目でも (1) の条件が成り立ち、層を薄くした極限で $(sin psi) \/ v(y)$ が一定。\ 第一積分は $-1 \/ (v sqrt(1 + y'^2)) = -(sin psi) \/ v(y)$ で、同じ内容。]

    #strong[(4)]　$(sin psi) \/ v = C$ に $v = sqrt(2 g y)$ を入れると、針金の向きが深さだけで決まります。
    $ sin psi = C sqrt(2 g y) $
    $psi$ は鉛直な線からの角です。

    - 出発点：$y = 0$ なので $sin psi = 0$、つまり $psi = 0$ です。針金は真下を向いて始まります。
    - 最も深いところ：$sin psi$ は1をこえられないので、$C sqrt(2 g y) <= 1$、つまり $y <= 1 \/ (2 g C^2)$ です。最も深いところでは $sin psi = 1$、$psi = 90°$ で、針金は水平です。
    - #set par(justify: false)
      深さ $y_upright(m) \/ 4$：$sin psi$ は $sqrt(y)$ に比例し、$y = y_upright(m)$ で1です。$y = y_upright(m) \/ 4$ では $sin psi = sqrt(1 \/ 4) = 1 \/ 2$ で、$psi = 30°$ です。
    深さの4分の1まで下りても、向きは真下から 30° しか傾いていません。いちばん早い針金は、はじめに急に下って、速さをかせぎます。
    #kotae[出発点では真下を向く。$y_upright(m) = 1 \/ (2 g C^2)$ で、そこでは水平。深さ $y_upright(m) \/ 4$ では $psi = 30°$。]
  ]
  #verify(
    unit: [$(sin psi) \/ v$ は 1 ÷（m/s）= s/m で、$C$ も s/m です。$1 \/ (2 g C^2)$ は 1 ÷（m/s² × s²/m²）= m となり、深さの単位です。],
    limit: [$v_1 = v_2$ とすると、(1) の条件は $psi_1 = psi_2$ で、道は境目で折れず、線分になります。速さが同じなら、長さの最も短い道が最も早いことと合います。],
    number: [最速降下線はサイクロイド $x = R (theta - sin theta)$、$y = R (1 - cos theta)$ でした。最も深いところは $y_upright(m) = 2 R$ で、その4分の1は $cos theta = 1 \/ 2$、$theta = 60°$ の点です。傾き $y' = sin theta \/ (1 - cos theta) = sqrt(3)$ は水平から 60° なので、鉛直から 30° で、(4) と一致します。],
  )
  #pitfall[
    #slip([角を、境目に垂直な線からでなく、境目そのものから測って $sin$ に入れる。], [境目からの角の $sin$ は、横でなく縦に進む割合です。$dif T \/ upright(d) u$ に出てくるのは、横に進む割合です。], [この条件で横切る点を求めると $u approx 2.0$~m になり、時間は約 3.04 s です。線分の 2.95 s より遅いので、最短ではないとわかります。])
    #slip([遅い砂地をいちばん短く通ればよいと考え、$u = 7$~m で横切る。], [砂地は短くなりますが、固い地面の道が長くなります。最短になるのは、一方で増える時間ともう一方で減る時間がつり合うところです。], [$T(7) = sqrt(58) \/ 4 + 4 \/ 3 approx 3.24$~s で、線分よりも遅くなります。])
    #slip([(4) で、$psi$ を水平からの角（傾きの角）と取り違え、出発点で水平、最も深いところで真下を向くとする。], [$sin psi = 1 \/ sqrt(1 + y'^2)$ の $psi$ は、鉛直な線からの角です。], [出発点で水平な針金では、静かにはなしたビーズは動き出しません。])
  ]
  #further[
    光が空気から水に入るときも、境目で道が折れ、$(sin psi) \/ v$ が両側で等しくなります（$v$ はそれぞれの中の光の速さ）。この法則を電磁波の性質から導くのが、第24巻第1節「反射と屈折の法則」です。日なたの道路の近くのように速さが高さで少しずつ変わると、(3) のとおり、光の道は曲がります。
  ]
]
