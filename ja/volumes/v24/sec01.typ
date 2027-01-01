#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：境目（縦の線 z = 0）に斜めに当たる光。横軸が z（右が物質2）、縦軸が x。
// 細い青の線は、ある時刻の入射波（左）と屈折波（右）の山の面。山の面は境目の上で同じ点に並ぶ。
// n1 = 1、n2 = 1.5、θ1 = 50°（θ2 ≈ 30.7°）。λ1 = 0.62、λ2 = λ1 / 1.5。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.9
  let H = 1.9
  let th1 = 50deg
  let n2 = 1.5
  let th2 = calc.asin(calc.sin(th1) / n2)
  let lam1 = 0.62
  let lam2 = lam1 / n2
  let wl(body, col, bg: white) = box(fill: bg, inset: 1.2pt, lab(size: 8pt, fill: col, body))
  // 線 aX + bY = cc を長方形 [x0, x1] × [y0, y1] で切った両端
  let seg(a, b, cc, x0, x1, y0, y1) = {
    let pts = ()
    for X in (x0, x1) {
      let Y = (cc - a * X) / b
      if Y >= y0 - 1e-6 and Y <= y1 + 1e-6 { pts.push((X, Y)) }
    }
    for Y in (y0, y1) {
      let X = (cc - b * Y) / a
      if X >= x0 - 1e-6 and X <= x1 + 1e-6 { pts.push((X, Y)) }
    }
    let best = none
    let bd = -1
    for p in pts {
      for q in pts {
        let d = calc.pow(p.at(0) - q.at(0), 2) + calc.pow(p.at(1) - q.at(1), 2)
        if d > bd { bd = d; best = (p, q) }
      }
    }
    if bd > 1e-4 { best } else { none }
  }
  rect((0, -H), (W, H), fill: c.blue-l, stroke: none)
  // 山の面
  for j in range(-12, 14) {
    let p = seg(calc.cos(th1), calc.sin(th1), j * lam1, -W, 0, -H, H)
    if p != none { line(p.at(0), p.at(1), stroke: (paint: c.blue, thickness: 0.45pt)) }
    let q = seg(calc.cos(th2), calc.sin(th2), j * lam2, 0, W, -H, H)
    if q != none { line(q.at(0), q.at(1), stroke: (paint: c.blue, thickness: 0.45pt)) }
  }
  // 境目と法線
  line((0, -H), (0, H), stroke: (paint: c.ink, thickness: 0.9pt))
  line((-W, 0), (W, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 進む向き（入射・反射・屈折）
  let L = 2.2
  let pin = (-L * calc.cos(th1), -L * calc.sin(th1))
  let pmid = (-0.9 * calc.cos(th1), -0.9 * calc.sin(th1))
  arr(pin, pmid, color: c.red, w: 1.1pt, s: 0.5)
  line(pmid, (0, 0), stroke: (paint: c.red, thickness: 1.1pt))
  arr((0, 0), (-L * calc.cos(th1), L * calc.sin(th1)), color: c.red, w: 1.1pt, s: 0.5)
  arr((0, 0), (L * calc.cos(th2), L * calc.sin(th2)), color: c.red, w: 1.1pt, s: 0.5)
  // 角
  let st = (paint: c.ink, thickness: 0.6pt)
  arc((0, 0), start: 180deg, stop: 180deg + th1, radius: 0.62, anchor: "origin", stroke: st)
  arc((0, 0), start: 180deg - th1, stop: 180deg, radius: 0.78, anchor: "origin", stroke: st)
  arc((0, 0), start: 0deg, stop: th2, radius: 0.78, anchor: "origin", stroke: st)
  content((-0.98 * calc.cos(th1 / 2), -0.98 * calc.sin(th1 / 2)), wl([$theta_1$], c.ink))
  content((-1.14 * calc.cos(th1 / 2), 1.14 * calc.sin(th1 / 2)), wl([$theta'_1$], c.ink))
  content((1.14 * calc.cos(th2 / 2), 1.14 * calc.sin(th2 / 2)), wl([$theta_2$], c.ink, bg: c.blue-l))
  // 物質の名前
  content((-W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[物質1（$n_1$）])
  content((W / 2, H + 0.08), anchor: "south", lab(size: 8pt)[物質2（$n_2$）])
  content((W + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[法線（$z$）])
  content((-L * calc.cos(th1) - 0.05, -L * calc.sin(th1)), anchor: "east", wl([入射波], c.red))
  content((-L * calc.cos(th1) - 0.05, L * calc.sin(th1)), anchor: "east", wl([反射波], c.red))
  content((L * calc.cos(th2) + 0.05, L * calc.sin(th2) + 0.05), anchor: "south-west", wl([屈折波], c.red, bg: c.blue-l))
})

#opener(no: 1, title: [反射と屈折の法則], subtitle: [境目にそって、3つの波の山の並びがそろう])

#goals(time: [70〜90分],
  [境目のどの点でも、どの時刻でも境界条件が成り立つことから、入射・反射・屈折する3つの波の角振動数と、波数の境目にそった成分が等しいことを示せる],
  [#strong[反射の法則]と#strong[スネルの法則] $n_1 sin theta_1 = n_2 sin theta_2$ を導き、屈折角を計算できる],
  [屈折率の大きい物質へ入る光と出る光の曲がり方の違いと、角そのものは比例しないことを説明できる],
)

#prereq[第23巻第2・3・5節（平面電磁波、複素振幅、誘電体中の電磁波、屈折率）、第22巻第4・8節（電場の境界条件、磁場の境界条件）、第11巻第10節（平面波と波数ベクトル）、第3巻第7節（複素表示）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水に差した棒は、水面のところで折れて見えます。夜の窓ガラスには、部屋の中がうっすら映ります。光は、性質の違う物質の境目で、一部がはね返り（反射）、残りは向きを変えて進みます（屈折）。

第23巻第5節では、光が物質に入っても振動数は変わらず、波長が $1 \/ n$ に縮むことを見ました。

この節では、境目に斜めに当たる光を考え、はね返る向きと曲がる向きを、マクスウェル方程式の境界条件から導きます。

どれだけの割合がはね返るかは、次の第2節で求めます。

#recall(src: [第23巻第2・3・5節、第22巻第4・8節、第11巻第10節、第3巻第7節])[
  - 平面波と波数ベクトル（第11巻第10節）：$cos(bold(k) dot bold(r) - omega t)$ の形の波は $bold(k)$ の向きに進み、山の面（波面）は $bold(k)$ に垂直な平面です。波長は $2 pi \/ abs(bold(k))$ です。
  - 誘電体中の電磁波（第23巻第2・5節）：屈折率 $n$ の一様な物質の中を進む平面電磁波は横波で、$omega = (c \/ n) abs(bold(k))$、$bold(B) = (n \/ c) hat(bold(k)) times bold(E)$ です。真空の中の波数を $k_0 = omega \/ c$、波長を $lambda_0$ とすると、物質の中の波数は $n k_0$、波長は $lambda_0 \/ n$ です。
  - 境界条件（第22巻第4・8節）：境目に自由な電荷も電流もないとき、$bold(E)$ と $bold(H)$ の接線成分、$bold(D)$ と $bold(B)$ の法線成分は、境目の両側でつながります。
  - 複素表示（第3巻第7節、第23巻第3節）：場を $bold(E) = op("Re")[tilde(bold(E)) ee^(ii (bold(k) dot bold(r) - omega t))]$ と書きます。$tilde(bold(E))$ は、成分が複素数の一定のベクトル（複素振幅）です。
]

#part[境目での3つの波]

#step(1, [3つの波を置く])[
  平らな境目を $z = 0$ の平面にとり、$z < 0$ を屈折率 $n_1$ の物質1、$z > 0$ を屈折率 $n_2$ の物質2 とします。境目は静止し、両側は一様で等方な透明な物質です。まず屈折波が奥へ進む場合を考えます。

  物質1 から、平面電磁波（入射波）が境目に当たります。入射波の波数ベクトルを $bold(k)_1$ とし、$x$ 軸を、$bold(k)_1$ と境目の法線（$z$ 軸）を含む平面の中にとります。

  この平面を#strong[入射面]（plane of incidence）と呼びます。波数の接線成分が正になるように $+x$ を選びます。$bold(k)_1$ と法線のなす角 $theta_1$（入射角）を使うと
  $ bold(k)_1 = n_1 k_0 (sin theta_1, thin 0, thin cos theta_1) $
  です。物質1 には、はね返る反射波が、物質2 には、通りぬける屈折波もできるはずです。反射波と屈折波の角振動数を $omega'$、$omega''$、波数ベクトルを $bold(k)'_1$、$bold(k)_2$ として、3つの波を
  $ tilde(bold(E))_1 ee^(ii (bold(k)_1 dot bold(r) - omega t)), quad tilde(bold(E))'_1 ee^(ii (bold(k)'_1 dot bold(r) - omega' t)), quad tilde(bold(E))_2 ee^(ii (bold(k)_2 dot bold(r) - omega'' t)) $
  とおきます（場はそれぞれの実部）。物質1 の場は入射波と反射波の和、物質2 の場は屈折波だけです。
]

#block(breakable:false)[
#step(2, [境目の上で、位相がそろう])[
  境界条件は、境目 $z = 0$ の上の、どの点 $(x, y)$ でも、どの時刻 $t$ でも成り立たなければなりません。たとえば、電場の $y$ 成分（接線成分の1つ）がつながる条件は
  $ tilde(E)_(1 y) ee^(ii (k_(1 x) x + k_(1 y) y - omega t)) + tilde(E)'_(1 y) ee^(ii (k'_(1 x) x + k'_(1 y) y - omega' t)) = tilde(E)_(2 y) ee^(ii (k_(2 x) x + k_(2 y) y - omega'' t)) $
  です（$z = 0$ なので、波数の $z$ 成分は出てきません）。ここでは、3つの振幅がどれも0でないとします。

  まず、$y = 0$、$t = 0$ として $x$ だけを動かします。左辺の2つの項の位相の差 $(k'_(1 x) - k_(1 x)) x$ が $x$ とともに変わると、2つの項は、強め合う点と弱め合う点を交互につくり、左辺の大きさは $x$ とともに変わります（うなりと同じです）。

  ところが、右辺の大きさ $abs(tilde(E)_(2 y))$ は $x$ によりません。どの $x$ でも等しくなるには $k'_(1 x) = k_(1 x)$ でなければなりません。

  すると、左辺は $(tilde(E)_(1 y) + tilde(E)'_(1 y)) ee^(ii k_(1 x) x)$ なので、右辺と位相がそろうには $k_(2 x) = k_(1 x)$ です。$y$ と $t$ についても同じ議論で
  $ k'_(1 x) = k_(2 x) = k_(1 x), quad k'_(1 y) = k_(2 y) = k_(1 y) = 0, quad omega' = omega'' = omega $
  です。3つの波は、境目の上で、同じ間隔で山が並び、同じ角振動数で振動します（図1.1）。反射で位相が一定量ずれても、山の間隔は同じです。
]
]

  #zu("1.1", fig11, [縦の線が境目です。右が $+z$、上が $+x$ で、$n_1=1$、$n_2=1.5$、$theta_1=50 degree$ です。青い波面は境目でつながり、赤い矢印は進む向きを示します。])

#block(breakable:false)[
#step(3, [反射の法則])[
  反射波は物質1 の中を進むので、波数の大きさは $abs(bold(k)'_1) = n_1 k_0 = abs(bold(k)_1)$ です。$x$ 成分と $y$ 成分が入射波と同じなので、$z$ 成分の2乗も同じで、$k'_(1 z) = plus.minus k_(1 z)$ です。

  $+$ の符号は、入射波と同じ向きに進む波なので、境目から離れていく反射波は $-$ の符号です。
  $ bold(k)'_1 = n_1 k_0 (sin theta_1, thin 0, thin -cos theta_1) $
  反射波は入射面の中を進み、法線となす角（反射角）$theta'_1$ は、入射角 $theta_1$ に等しくなります。
]
]

#step(4, [スネルの法則])[
  屈折波は物質2 の中を進むので、$abs(bold(k)_2) = n_2 k_0$ です。法線となす角（屈折角）を $theta_2$ とすると $k_(2 x) = n_2 k_0 sin theta_2$ で、これが $k_(1 x) = n_1 k_0 sin theta_1$ に等しいので
  $ n_1 sin theta_1 = n_2 sin theta_2 $
  です。屈折波の $z$ 成分は $k_(2 z) = n_2 k_0 cos theta_2 > 0$ で、境目から物質2 の奥へ進みます。

  斜めに当たる光では、この式は、境目にそって山が並ぶ間隔で言いかえられます。物質1 の中の波長を $lambda_1 = lambda_0 \/ n_1$、物質2 の中の波長を $lambda_2 = lambda_0 \/ n_2$ とすると、入射波の山は境目の上に $2 pi \/ k_(1 x) = lambda_1 \/ sin theta_1$ の間隔で並び、屈折波では $lambda_2 \/ sin theta_2$ の間隔で並びます。スネルの法則は、この2つの間隔が等しいこと
  $ lambda_1 / (sin theta_1) = lambda_2 / (sin theta_2) $
  と同じです。
]

#theorem(title: [定理　反射の法則とスネルの法則])[
  屈折率 $n_1$ の物質から屈折率 $n_2$ の物質との境目に、入射角 $theta_1$ で当たる平面電磁波について、反射波と屈折波は入射面の中を進み、角振動数は変わらず
  $ theta'_1 = theta_1, quad n_1 sin theta_1 = n_2 sin theta_2 $
  が成り立ちます。前の式を#strong[反射の法則]（law of reflection）、後の式を#strong[スネルの法則]（Snell's law）と呼びます。
]

#readeq[
  - #strong[意味]：2つの法則は、境目にそって3つの波の位相がそろうことだけから出ました。電場の向き（偏光）にも、境界条件の細かい形にもよりません。音や水面の波でも、同じ形で成り立ちます。
  - #strong[向き]：$n_2 > n_1$（屈折率の大きい物質へ入る）なら $sin theta_2 < sin theta_1$ で、光は法線に近づくように曲がります。$n_2 < n_1$（屈折率の小さい物質へ出る）なら、法線から離れるように曲がります。
  - #strong[単位]：屈折率は比なので、両辺とも単位をもちません。
  - #strong[確かめ]：$n_1 = n_2$ なら $theta_2 = theta_1$ で、光はまっすぐ進み、境目がないのと同じです。$theta_1 = 0$（垂直に当たる）なら $theta_2 = 0$ で、第23巻第5節の場合に戻ります。
]

#stuck[
  #qa(
    [ステップ2では、3つの振幅がどれも0でないとしました。たとえば電場が入射面（$x z$ 平面）の中にある入射波では $tilde(E)_(1 y) = 0$ ですが、どうなりますか。],
    [そのときは、ほかの境界条件（電場の $x$ 成分や、$bold(H)$ の接線成分）を使います。進む向きが境目にそっていない横波では、電場の接線成分（$x$ か $y$ のどちらか）は0になりません。0でない成分の条件で同じ議論をすれば、同じ結論になります。反射波か屈折波の振幅が0のときは、その項がないだけです。残りの2つの項に同じ議論を使えば、0でない波どうしの位相がそろいます。],
  )
  #qa(
    [屈折波は、なぜ入射面から外れないのですか。],
    [入射波は $k_(1 y) = 0$ で、境目の上で $y$ の向きには位相が変わりません。屈折波の位相もそろうので $k_(2 y) = 0$ で、$bold(k)_2$ は $x z$ 平面、つまり入射面の中にあります。反射波も同じです。],
  )
]

#part[光の曲がり方]

#example("read-1",split:false,title: [空気から水へ])[
  空気（$n_1 = 1.00$）から水（$n_2 = 1.33$）へ、入射角 $45 degree$ で光が入ります。スネルの法則から
  $ sin theta_2 = (n_1 sin theta_1) / n_2 = (1.00 times 0.707) / 1.33 approx 0.532 $
  なので、$theta_2 approx 32.1 degree$ です。光は法線に近づくように曲がります。反射光は、法線の反対側へ $45 degree$ ではね返ります。

  逆に、水の中から入射角 $30 degree$ で水面に当たった光は、$sin theta_2 = 1.33 times 0.500 approx 0.665$ なので、空気の中では屈折角 $41.7 degree$ で、法線から離れるように曲がって出ていきます。
]

#example("read-2",split:false,title: [見かけの深さ])[
  深さ $h$ のプールの底の小石を、ほぼ真上から見ます。小石から出た光は、水面で法線と小さな角 $alpha$ をなして水（屈折率 $n$）から出て、空気の中では法線と角 $beta$ をなして目に届きます。

  スネルの法則は $n sin alpha = sin beta$ です。

  目は、届いた光をまっすぐさかのぼった先に小石があると感じます。光が水面を出る点の、小石の真上からの横のずれを $s$ とすると、$s = h tan alpha$ です。

  見かけの深さを $h'$ とすると、同じずれが $s = h' tan beta$ です。角が小さいとき、$tan$ と $sin$ はほぼ等しいので
  $ h' = h (tan alpha) / (tan beta) approx h (sin alpha) / (sin beta) = h / n $
  です。深さ $1.33$~m のプールは、真上から見ると、約 $1.0$~m の深さに見えます。
]

#misread[
  「屈折角は入射角に比例し、$theta_1 \/ theta_2 = n_2 \/ n_1$ が成り立つ」は誤りです。比例するのは、角そのものではなく、角の正弦 $sin theta$ です。

  角が小さいときは $sin theta approx theta$ なので、ほぼ比例しますが、角が大きくなるとずれます。空気から水へ入射角 $45 degree$ で入る光の屈折角は $32.1 degree$ で、比例するとした値 $45 degree \/ 1.33 approx 33.8 degree$ と違います。

  入射角 $80 degree$ では、正しい値 $47.8 degree$ と比例の値 $60.2 degree$ の差が $12 degree$ にもなります。
]

#summary[境目にそった位相が3つの波でそろうことから、反射角は入射角に等しく、屈折角は $n_1 sin theta_1 = n_2 sin theta_2$ で決まります。]

#exercise("E1-0", [境目に並ぶ波の山],kind:[例題])[
真空と屈折率1.60の透明な物質の境目を $z=0$ とします。真空で波長600~nmの平面波が真空側から $+x,+z$ の向きに斜めに入ります。

入射面は $x z$ 平面で、電場の向きは $y$ 方向です。物質の比透磁率は1です。ある瞬間に境目を $x$ 軸に沿って調べると、電場の山が800~nmごとに並んでいました。

入射角と屈折角の正弦、物質中の波長を求めてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  真空の中の波長 $600$~nm の光が、空気（$n = 1.00$）からガラス（$n = 1.50$）へ、入射角 $60 degree$ で入ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　反射角と屈折角を求めなさい。屈折角は入射角の $1 \/ 1.50$ 倍ですか。],
    [(2)　ガラスの中の光の波長を求めなさい。],
    [(3)　入射波と屈折波の山が、境目の上に並ぶ間隔をそれぞれ求め、等しいことを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  厚さ $d$、屈折率 $n$ の両面が平行なガラス板が屈折率1の空気の中にあり、光が入射角 $theta$ で板に当たります。板内で反射せずに通り抜ける光を追います。$n>1$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　板を通りぬけて出てくる光は、入る前の光と平行に進むことを示しなさい。],
    [(2)　出てくる光の道すじは、入る前の道すじを延ばした直線から、どれだけ離れていますか（2本の平行な直線の距離）。$d = 1.0$~cm、$n = 1.50$、$theta = 45 degree$ のときの値も求めなさい。],
  )
]

#exercise("s1.3", [1.3])[
  境目を平面 $z = 0$ にとり、物質1（$z < 0$、屈折率 $n_1$）の点 $upright(A) = (0, 0, -a)$ と、物質2（$z > 0$、屈折率 $n_2$）の点 $upright(B) = (D, 0, b)$ を考えます（$a$、$b$、$D$ は正）。

  光が A から境目の点 $upright(P) = (x, 0, 0)$ を通り、それぞれの物質の中をまっすぐ進んで B に着くとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　A から B までにかかる時間 $T(x)$ を書きなさい（屈折率 $n$ の物質の中の光の速さは $c \/ n$）。],
    [(2)　$T(x)$ が最小になる $x$ で、スネルの法則が成り立つことを示しなさい。],
  )
]

#deepdive[
  確認問題1.3では、光が通る道で所要時間が最小になります。一般には、道を少しずらしたときに所要時間の変化の1次の項が消えます。これを「所要時間が停留する」といいます。

  これをフェルマーの原理と呼び、第12巻第5節「作用とラグランジアン」の最小作用の原理と同じ形をしています。

  波の見方では、停留する道のまわりの道を通る波は、位相がそろって強め合い、ほかの道の波は打ち消し合います。

  量子力学の粒子についても同じ考え方で、古典力学の道が現れることを、第51巻第7節「経路積分」で見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([境界条件がどの点・どの時刻でも成り立つことから、3つの波の角振動数と、波数の境目にそった成分がそろうことを説明できる], [ステップ1・2、図1.1、手が止まりやすいところ、確認問題1.1]),
  ([反射の法則とスネルの法則を導き、反射角と屈折角を計算できる], [ステップ3・4、定理、式を読む、#study-ref("read-1")[解説例「空気から水へ」]、確認問題1.1・1.2・1.3]),
  ([屈折率の大小で曲がる向きが変わることと、角そのものは比例しないことを説明できる], [式を読む、#study-ref("read-2")[解説例「見かけの深さ」]、よくある誤解、確認問題1.1・1.2]),
)

#nextsec([第2節　フレネルの式])[
  向きは決まりましたが、反射波と屈折波がどれだけの強さになるかは、まだわかりません。次の節では、境界条件の中身を使って、反射と透過の振幅の比を、偏光の向きごとに求めます。
]
]
