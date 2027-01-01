#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：原点を囲む閉じた面 S と、くりぬいた小さな球面 S_a（断面）
#let fig71 = cetz.canvas(length: 0.74cm, {
  import cetz.draw: *
  // ゆがんだ閉じた曲線 S（原点を囲む。原点からいちばん遠い点で約 2.06）
  let S(t) = ((1.75 + 0.3 * calc.cos(3 * t) + 0.15 * calc.sin(2 * t)) * calc.cos(t), (1.45 + 0.25 * calc.sin(3 * t)) * calc.sin(t))
  curve(S, 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.6pt), fill: c.blue-l)
  circle((0, 0), radius: 0.62, fill: white, stroke: (paint: c.red, thickness: 1.3pt))
  // 場の向き（橙）。どれも動径方向で、S の外まで描く
  for k in range(8) {
    let t = k * calc.pi / 4
    arr((0.12 * calc.cos(t), 0.12 * calc.sin(t)), (2.3 * calc.cos(t), 2.3 * calc.sin(t)), color: c.orange, w: 0.8pt, s: 0.5)
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  // S の外向きの法線（青）。曲線の接線を時計回りに90°回して求める
  for t in (3 * calc.pi / 8, 7 * calc.pi / 8, 13 * calc.pi / 8) {
    let (x0, y0) = S(t)
    let (xa, ya) = S(t - 0.001)
    let (xb, yb) = S(t + 0.001)
    let L = calc.sqrt((xb - xa) * (xb - xa) + (yb - ya) * (yb - ya))
    arr((x0, y0), (x0 + 0.5 * (yb - ya) / L, y0 - 0.5 * (xb - xa) / L), color: c.blue, w: 1.1pt, s: 0.6)
  }
  // S_a の上で、色の領域にとっての外向き（原点向き）。橙の矢印のあいだ（−22.5° と 157.5°）に置く
  for t in (-calc.pi / 8, 7 * calc.pi / 8) {
    let (ux, uy) = (calc.cos(t), calc.sin(t))
    arr((0.62 * ux, 0.62 * uy), (0.16 * ux, 0.16 * uy), color: c.red, w: 1.4pt, s: 0.75)
  }
  content((2.6, 1.0), anchor: "west", lab(fill: c.blue)[閉じた面 $S$])
  content((2.6, 0.5), anchor: "west", lab(fill: c.red)[小さな球面 $S_a$（半径 $a$）])
  content((2.6, -0.5), anchor: "west", lab[色の領域：原点を含まない])
})

// 図7.2：原点から出た細い束が、閉じた面を横切るところ
// 点の列を順に通る、閉じたなめらかな曲線（キャットマル-ロムの曲線を折れ線で描く）
#let smooth72(pts, n: 40) = {
  let m = pts.len()
  let out = ()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(n) {
      let t = k / n
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (a2 - a0) * t + (2 * a0 - 5 * a1 + 4 * a2 - a3) * t * t + (3 * a1 - a0 - 3 * a2 + a3) * t * t * t)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out
}
#let pol72(r, d) = (r * calc.cos(d * 1deg), r * calc.sin(d * 1deg))
#let W72 = 7 // 束の半分の開き（度）
// 曲線のうち、束の中にある部分を、ひと続きごとに返す
#let inside72(path) = {
  let runs = ()
  let cur = ()
  for p in path {
    let ang = calc.atan2(p.at(0), p.at(1)).deg()
    if calc.abs(ang) <= W72 and p.at(0) > 0 { cur.push(p) } else if cur.len() > 0 { runs.push(cur); cur = () }
  }
  if cur.len() > 0 { runs.push(cur) }
  runs
}
#let panel72(path, marks) = cetz.canvas(length: 0.7cm, {
  import cetz.draw: *
  let L = 3.3
  line((0, 0), pol72(L, W72), pol72(L, -W72), close: true, fill: c.orange-l, stroke: none)
  line((0, 0), pol72(L, W72), stroke: (paint: c.orange, thickness: 0.6pt))
  line((0, 0), pol72(L, -W72), stroke: (paint: c.orange, thickness: 0.6pt))
  line(..path, close: true, fill: c.blue-l.transparentize(30%), stroke: (paint: c.blue, thickness: 1.2pt))
  for run in inside72(path) { line(..run, stroke: (paint: c.ink, thickness: 2.4pt)) }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab(size: 8pt)[原点])
  // 符号の印は、束の上（up: true）か下に置く
  for (x, s, col, up) in marks {
    let y = x * calc.tan(W72 * 1deg) + 0.04
    content((x + 0.04, if up { y } else { -y }), anchor: if up { "south-west" } else { "north-west" }, text(size: 11pt, weight: "bold", fill: col, s))
  }
})
#let fig72 = {
  // (a) くぼみのある面（原点を囲む）。束の中心の向きで、半径 1.0、1.75、2.65 のところを横切る
  let pa = (
    pol72(1.0, 180), pol72(1.0, 225), pol72(1.0, 270), pol72(1.0, 315),
    pol72(1.0, 0), pol72(1.0, 40), pol72(1.35, 62), pol72(1.75, 38), pol72(1.75, 0), pol72(1.8, -32), pol72(2.2, -50),
    pol72(2.65, -30), pol72(2.65, 0), pol72(2.6, 40), pol72(2.35, 78), pol72(1.6, 108), pol72(1.1, 140),
  )
  // (b) 原点を囲まない面（楕円）
  let (cx, cy, ea, eb) = (2.1, 0.2, 0.8, 0.65)
  let pb = range(360).map(k => (cx + ea * calc.cos(k * 1deg), cy + eb * calc.sin(k * 1deg)))
  let dx = ea * calc.sqrt(1 - cy * cy / (eb * eb))
  grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + horizon,
    panel72(smooth72(pa), ((1.0, [$+$], c.blue, true), (1.75, [$-$], c.red, true), (2.65, [$+$], c.blue, true))),
    panel72(pb, ((cx - dx, [$-$], c.red, true), (cx + dx, [$+$], c.blue, false))),
    text(size: 9pt)[(a) 原点を囲む面：出る・入る・出る], text(size: 9pt)[(b) 原点を囲まない面：入る・出る])
}

// 図7.3：なまらせた場の発散に r² をかけたもの（縦は 0.45 倍に縮めて描く）
#let fig73 = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let X = 3.2
  let Y = 2.5
  let k = 0.45
  line((0, 0), (X + 0.2, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, 0), (0, k * Y + 0.2), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((X + 0.25, 0), anchor: "west", lab(fill: c.sub, size: 8pt)[$r$])
  content((0.1, k * Y + 0.2), anchor: "west", lab(fill: c.sub, size: 8pt)[$r^2 op("div") bold(A)_epsilon$])
  let w(r, e) = 3 * e * e * r * r / calc.pow(r * r + e * e, 2.5)
  let styles = ((1.0, (paint: c.blue, thickness: 1.2pt)), (0.5, (paint: c.orange, thickness: 1.2pt, dash: "dashed")), (0.25, (paint: c.red, thickness: 1.2pt, dash: "dotted")))
  for (e, st) in styles {
    curve(r => (r, k * w(r, e)), 0.001, X, n: 160, stroke: st)
  }
  content((1.6, k * 0.62), anchor: "west", lab(fill: c.blue)[$epsilon = 1$])
  content((0.75, k * 1.15), anchor: "west", lab(fill: c.orange)[$epsilon = 0.5$])
  content((0.38, k * 2.25), anchor: "west", lab(fill: c.red)[$epsilon = 0.25$])
  for t in (1, 2, 3) { line((t, 0), (t, -0.06), stroke: (paint: c.sub, thickness: 0.5pt)); content((t, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t]) }
})

#opener(no: 7, title: [逆2乗の場と点の湧き出し], subtitle: [原点に集まった湧き出しを、デルタ関数で書く])

#goals(time: [70〜90分],
  [逆2乗の場 $hat(bold(r)) \/ r^2$ の流束が、原点を囲む閉じた面なら $4 pi$、囲まない面なら0になることを示せる],
  [この結果を、立体角を符号つきで足し合わせて説明できる],
  [原点に集まった湧き出しを、3次元のデルタ関数を使って $op("div") (hat(bold(r)) \/ r^2) = 4 pi delta^3 (bold(r))$ と書ける],
)

#prereq[第4節「ガウスの定理」、第6節「対称な場の発散」、第5巻第7節「体積要素」、第7巻第10節「立体角」、第10巻第8節「デルタ関数」（5つとも下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原点に質量 $M$ の質点を置くと、点 $bold(r)$ にある質量 $m$ の物体は、大きさ $G M m \/ r^2$ の万有引力で原点へ引かれます（$G$ は万有引力定数）。

原点に正の点電荷 $q$ を置くと、点 $bold(r)$ の電場は、大きさ $k q \/ r^2$ で原点から遠ざかる向きです（高校で学んだクーロンの法則。$k$ は比例定数）。

原点から外へ向かう単位ベクトル $hat(bold(r)) = bold(r) \/ r$ を使うと、どちらも定数倍（万有引力は $-G M m$ 倍、電場は $k q$ 倍）を除いて
$ bold(A) = hat(bold(r)) / r^2 $
の形です。大きさが距離の2乗に反比例し、原点から外を向くこの場を、#strong[逆2乗の場]（inverse-square field）と呼び、この節では $bold(A)$ と書きます。

前の節では、球対称な場の例として $hat(bold(r)) \/ r^2$ の発散を計算し、原点の外でどこでも0になることを確かめました。

ところが、原点を中心とする半径 $R$ の球面の上では、外向きの法線が $hat(bold(n)) = hat(bold(r))$ なので $bold(A) dot hat(bold(n)) = 1 \/ R^2$ で、球面から出ていく流束は
$ 1/R^2 dot 4 pi R^2 = 4 pi $
となり、0ではありません。ガウスの定理によれば、正味の流束は中の発散の合計のはずです。発散が原点の外でどこでも0なら、流束も0になるはずではないでしょうか。

この食い違いを解くと、「点電荷は、電場が1点から湧き出している場所だ」ということを、式で正確に書けるようになります。

高校で学んだガウスの法則（閉じた面を貫いて出ていく電気力線の本数は、中の電荷に比例する）も、点電荷の場合は、この節の結果を電場に当てはめたものです。

#recall(src: [第4節・第6節・第5巻第7節・第7巻第10節・第10巻第8節])[
  - ガウスの定理：閉じた面から出ていく正味の流束は、中の発散の体積積分に等しくなります。ただし、場が中でなめらかなときに限ります。
  - 球対称な場の発散：$r > 0$ では $op("div") (f(r) hat(bold(r))) = (1 \/ r^2) dif (r^2 f) \/ upright(d) r$ です。$f = 1 \/ r^2$ なら $r^2 f = 1$ が一定で、発散は0です。原点では場が無限大で、式は使えませんでした。
  - 球対称な関数の体積積分：$f$ が $r$ だけで決まるなら、体積要素 $r^2 sin theta dif r dif theta dif phi$ の角度の積分をすませて、$integral f dif V = integral f(r) thin 4 pi r^2 dif r$ です。
  - 立体角：原点から見た方向の広がりを、原点を中心とする半径1の球面の上で切り取る面積で測った量です（単位はステラジアン、sr）。すべての方向で $4 pi$~sr です。半径 $r$ の球面では、$dif Omega$ が切り取る面積は $r^2 dif Omega$ です（球座標で $dif Omega = sin theta dif theta dif phi$）。
  - デルタ関数：$delta(x)$ は、$x != 0$ では0で、全体の積分が1の「関数」です。積分の中で $integral f(x) delta(x - a) dif x = f(a)$ のように使います。細く高い山の極限と考えました。
]

#part[原点を囲むか、囲まないか]

まず、原点を通らない閉じた面なら、どんな形でも、流束は2つの値のどちらかになることを示します。

- #strong[原点を囲まない閉じた面]では、中に原点がないので、場は中でなめらかで、発散はどこでも0です。ガウスの定理がそのまま使えて、流束は0です。
- #strong[原点を囲む閉じた面 $S$] では、原点を中心とする半径 $a$ の小さな球を、$S$ の内側に収まるようにくりぬきます。くりぬいた穴の表面（球面）を $S_a$ とします（図7.1）。$S$ と $S_a$ にはさまれた領域には原点がないので、場はその中でなめらかで、発散は0です。表面が2枚ある領域でも、第6節の殻と同じようにガウスの定理が使えるので、この領域の表面全体の流束は0です。$S_a$ の上で、領域にとっての外向きは原点を向く $-hat(bold(r))$ です。

#zu("7.1", fig71, [閉じた面 $S$ と小さな球面 $S_a$（断面）。橙は場 $hat(bold(r)) \/ r^2$ の向き、青は $S$ の外向きの法線、赤は $S_a$ の上で色の領域にとっての外向き（原点向き）。色の領域は原点を含まない。])

$S_a$ の上では $bold(A) dot (-hat(bold(r))) = -1 \/ a^2$ で一定です。これに球面の面積 $4 pi a^2$ をかけると、$S_a$ を通る流束は $-4 pi$ です。領域の表面全体で0になることから
$ (S "の流束") + (-4 pi) = 0 $
となり、$S$ の流束は $4 pi$ です。$S$ の形はどんなものでもかまいません。

#theorem(title: [定理　逆2乗の場の流束])[
  原点を通らない閉じた面 $S$ について、次が成り立ちます。
  $ integral.surf_S (hat(bold(r)) / r^2 dot hat(bold(n))) dif S = cases(4 pi & (S "が原点を囲むとき"), 0 & (S "が原点を囲まないとき")) $
]

#part[立体角で見る]

なぜ面の形によらないのかを、別の見方で確かめます。そのために、第7巻第10節の立体角を、傾いた面のかけらにも使えるように広げます。

面を原点から見たときの立体角を、面が原点に対して張る立体角と言います。

原点から距離 $r$ にある面の小さなかけら（面積 $dif S$、法線 $hat(bold(n))$）の立体角は、かけらを、原点を中心とする半径1の球面に、原点から見たとおりに映した影の面積です。

かけらが半径 $r$ の球面の一部（$hat(bold(n)) = hat(bold(r))$）なら、$dif S = r^2 dif Omega$ から、立体角は $dif S \/ r^2$ です。かけらが視線（$hat(bold(r))$ の向き）に対して傾いていると、視線に垂直な向きに映した影の面積は $|hat(bold(r)) dot hat(bold(n))| dif S$ に減ります（第2節の影の考えと同じ）。

この影は半径 $r$ の球面のかけらとみなせるので、立体角の大きさは $|hat(bold(r)) dot hat(bold(n))| dif S \/ r^2$ です。法線が原点から遠ざかる側を向くか、原点の側を向くかも区別できるように、絶対値をはずした
$ dif Omega = (hat(bold(r)) dot hat(bold(n))) / r^2 dif S $
を、かけらが原点に対して張る立体角とします。

#readeq[
  - #strong[意味]：かけらを原点から見た、見かけの大きさです（$|dif Omega|$ は半径1の球面に映した影の面積）。
  - #strong[符号]：法線 $hat(bold(n))$ が原点から遠ざかる側を向く（$hat(bold(r)) dot hat(bold(n)) > 0$）なら正、原点の側を向くなら負です。真横から見る（$hat(bold(r)) dot hat(bold(n)) = 0$）と0です。
  - #strong[単位]：m²/m² で、単位のない数です（この数を sr で表します）。
  - #strong[確かめ]：半径 $R$ の球面の一部で法線が外向きなら、$dif Omega = upright(d) S \/ R^2$ です。球面全体では $4 pi R^2 \/ R^2 = 4 pi$ で、すべての方向の立体角に戻ります。
]

逆2乗の場では $(hat(bold(r)) \/ r^2) dot hat(bold(n)) dif S = upright(d) Omega$ なので、閉じた面の流束は、面が原点に対して張る立体角を、符号もこめて足し合わせたものです。

この合計を、方向ごとに数えます。原点から1つの方向へ視線を伸ばすと、視線は閉じた面を横切るたびに、面の外へ出るか中へ入るかし、出ると入るは交互に並びます。

出るところでは法線が原点から遠ざかる側を向くので立体角は正、入るところでは負です。同じ方向の細い束が切り取るかけらは、遠さや傾きが違っても半径1の球面の上で同じ影になるので、立体角の大きさは同じです（図7.2）。

だから、同じ方向の「入る」と「出る」は1組ずつ打ち消し合います（面をかすめるだけのところでは、立体角は0です）。

残るのは、方向ごとの「出る回数 − 入る回数」だけで、これは面の形を変えても、原点を通らない限り変わりません。

- #strong[原点を囲む面]では、視線は面の内側から出発し、遠くでは必ず外にいるので、出る回数が入る回数より1回多くなります。どの方向も差し引き1回ぶん正に数えられ、合計は $4 pi$ です。
- #strong[原点を囲まない面]では、視線は外から出発して外で終わるので、出る回数と入る回数が同じです（1回も横切らない方向も含みます）。どの方向も差し引き0で、合計は0です。

これが、流束が面の形によらない理由です。

#zu("7.2", fig72, [原点から出た細い束（橙）が閉じた面（断面）を横切るところ（太線）。立体角は、出るところ（$+$）と入るところ（$-$）で大きさが同じ。(a) では差し引き1回ぶんが残り、(b) では打ち消し合う。])

#part[点に集まった湧き出し]

ここで、最初の食い違いに戻ります。原点を囲む面の流束は $4 pi$ なのに、発散は原点の外でどこでも0でした。

答えは、#strong[湧き出しのすべてが原点の1点に集まっている]、ということです。原点では場が無限大で、ガウスの定理の条件（中でなめらか）が成り立っていなかったのです。

このことを目で見るために、原点で無限大にならないように少しなまらせた場を考えます。$epsilon$ を小さな正の定数として
$ bold(A)_epsilon = bold(r) / (r^2 + epsilon^2)^(3\/2) $
とします。分母の $r^2 + epsilon^2$ は $epsilon^2$ より小さくならないので、$bold(A)_epsilon$ は原点でも無限大にならず、なめらかです。

だから、$bold(A)_epsilon$ には、原点を含む領域でもガウスの定理が使えます。$r$ が $epsilon$ よりずっと大きいところでは、分母の $epsilon^2$ が無視できるので、$bold(A)_epsilon approx bold(r) \/ r^3 = hat(bold(r)) \/ r^2$ です。

#step(1, [なまらせた場の発散])[
  $bold(A)_epsilon$ は球対称な場 $f(r) hat(bold(r))$ で、$f(r) = r \/ (r^2 + epsilon^2)^(3\/2)$ です。球対称な場の発散の式を使うために、$r^2 f = r^3 (r^2 + epsilon^2)^(-3\/2)$ を $r$ で微分します。後ろの因子の微分は、合成関数の微分で
  $ (dif)/(dif r) (r^2 + epsilon^2)^(-3\/2) = -3/2 (r^2 + epsilon^2)^(-5\/2) dot 2 r = -(3 r)/(r^2 + epsilon^2)^(5\/2) $
  です。これと $r^3$ の微分 $3 r^2$ を、積の微分で組み合わせると
  $ (dif)/(dif r) (r^2 f) = (3 r^2)/(r^2 + epsilon^2)^(3\/2) - (3 r^4)/(r^2 + epsilon^2)^(5\/2) = (3 r^2 epsilon^2)/(r^2 + epsilon^2)^(5\/2) $
  です（2つの項を通分して、分子が $3 r^2 (r^2 + epsilon^2) - 3 r^4 = 3 r^2 epsilon^2$）。$r^2$ で割って
  $ op("div") bold(A)_epsilon = (3 epsilon^2)/(r^2 + epsilon^2)^(5\/2) $
  となります。
]

#step(2, [発散の合計はいつも $4 pi$])[
  原点を中心とする半径 $R$ の球の中で、発散を合計します。球対称な関数の体積積分で $dif V$ を $4 pi r^2 dif r$ に直し、ステップ1の $r^2 op("div") bold(A)_epsilon = upright(d) (r^2 f) \/ upright(d) r$ を使うと
  $ integral_(r < R) op("div") bold(A)_epsilon dif V = 4 pi integral_0^R (dif)/(dif r) (r^2 f) dif r = 4 pi R^2 f(R) = (4 pi R^3)/(R^2 + epsilon^2)^(3\/2) $
  です（$r = 0$ では $r^2 f = 0$）。$R$ が $epsilon$ よりずっと大きいと、分母の $epsilon^2$ が無視できて $4 pi$ に近づきます。

  全空間での合計は、$epsilon$ によらず、いつも $4 pi$ です。
]

ステップ1の式は $r > 0$ で導いたので、原点ではデカルト座標で確かめます。$bold(A)_epsilon$ の $x$ 成分は $x$ と $(x^2 + y^2 + z^2 + epsilon^2)^(-3\/2)$ の積で、積の微分で $x$ について偏微分すると、$x$ がかかった項は原点で0、残りは $(epsilon^2)^(-3\/2) = 1 \/ epsilon^3$ です。

$y$、$z$ も同じで、合計 $3 \/ epsilon^3$ はステップ1の式で $r = 0$ とした値と一致するので、あの式は原点でも使えます。

発散は原点でいちばん大きく、$r$ が $epsilon$ より大きくなると急に小さくなる山の形です。

図7.3は、$r^2 op("div") bold(A)_epsilon$ を描いたものです。全空間での合計は $4 pi integral r^2 op("div") bold(A)_epsilon dif r$ なので、曲線の下の面積（どれも1）の $4 pi$ 倍が発散の合計です。

$r^2$ をかけたので、曲線は原点で0になり、山の頂上は少し外側（$r approx 0.8 epsilon$）にずれます。

#zu("7.3", fig73, [なまらせた場の発散に $r^2$ をかけたもの。曲線の下の面積は、$epsilon$ によらずどれも1。])

$epsilon -> 0$ とすると、発散の山は原点の1点に縮み、高さは無限大になり、合計は $4 pi$ のまま残ります。1次元のデルタ関数を作ったときと同じ状況なので、次のように決めます。

#definition(title: [定義　3次元のデルタ関数])[
  #strong[3次元のデルタ関数]（three-dimensional delta function）を $delta^3 (bold(r)) = delta(x) delta(y) delta(z)$ とします。原点を中に含む領域 $V$ では $integral_V delta^3 (bold(r)) dif V = 1$、原点を含まない領域では0です（原点が $V$ の表面の上にある場合は考えません）。点 $bold(r)_0$ にずらした $delta^3 (bold(r) - bold(r)_0)$ は、$bold(r)_0$ を含む領域で積分すると1、含まなければ0です。また、全空間で $integral f(bold(r)) delta^3 (bold(r) - bold(r)_0) dif V = f(bold(r)_0)$ です。
]

$delta(x) delta(y) delta(z)$ を原点を含む小さな箱で積分すると、$x$・$y$・$z$ の積分がどれも1で、合わせて1です（原点を含まなければ、どれかが0）。

ステップ2の発散の山を $4 pi$ で割ったもの（合計1）の、$epsilon -> 0$ の極限も同じ性質なので、同じ $delta^3$ を表すと考えます。

$f$ をかけた積分は、1次元の $integral f(x) delta(x - a) dif x = f(a)$ を $x$・$y$・$z$ に1回ずつ使うと出てきます。

これを使うと、逆2乗の場の発散は、原点も含めて
$ op("div") (hat(bold(r)) / r^2) = 4 pi delta^3 (bold(r)) $
と書けます。この書き方をすれば、ガウスの定理は原点を含む領域でもそのまま成り立ちます。原点を含む領域で右辺を積分すると $4 pi$、含まなければ0で、上の定理「逆2乗の場の流束」と一致するからです。

#stuck[
  #qa(
    [$delta^3 (bold(r))$ は、原点で無限大になる関数ですか。そんなものを式に入れてよいのですか。],
    [$delta^3$ は、ふつうの意味の関数ではありません。いつも積分の中で使い、「原点を含む領域で積分すると1、含まなければ0」という性質だけを表す記号です。$op("div") (hat(bold(r)) \/ r^2) = 4 pi delta^3 (bold(r))$ という式も、「どんな領域で両辺を積分しても等しい」という意味です。],
  )
]

#readeq[
  - #strong[意味]：逆2乗の場は、原点の1点だけから合計 $4 pi$ の強さで湧き出し、ほかの場所には湧き出しも吸い込みもありません。
  - #strong[符号]：原点へ向かう場 $-hat(bold(r)) \/ r^2$ なら、原点は強さ $4 pi$ の吸い込み（発散は $-4 pi delta^3 (bold(r))$）です。
  - #strong[単位]：$delta^3$ は体積で積分すると1なので 1/m³。左辺も (1/m²)/m = 1/m³ です。
  - #strong[確かめ]：原点の外（$r > 0$）では $delta^3 (bold(r)) = 0$ なので、第6節の $op("div") (hat(bold(r)) \/ r^2) = 0$ に戻ります。なまらせた場でも、発散の合計は $epsilon$ によらず $4 pi$ でした（ステップ2）。
]

#misread[
  「原点の外で発散が0なら、どんな閉じた面の流束も0」は誤りです。それが正しいのは、面が原点を囲んでいないときだけです。

  逆2乗の場 $hat(bold(r)) \/ r^2$ では、原点を囲む面の流束は、面の大きさや形によらず $4 pi$ です。
]

#summary[逆2乗の場の流束は立体角の合計で、原点を囲めば $4 pi$、囲まなければ0です。\ 湧き出しは原点の1点に集まり、$op("div") (hat(bold(r)) \/ r^2) = 4 pi delta^3 (bold(r))$ と書けます。]

#exercise("E7-0", [空洞の内壁での符号],kind:[例題])[
原点中心の球の殻 $a<=r<=b$（$0<a<b$）で $bold(A)=2 hat(bold(r)) \/ r^2$ とします。殻から出ていく流束を内壁、外壁、両方の合計について求めてください。原点の湧き出しはこの合計に入りますか。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  場 $bold(A) = hat(bold(r)) \/ r^2$ が、次の面から出ていく流束を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　立方体 $-1 <= x, y, z <= 1$ の表面（小さな球をくりぬく方法で、理由もつけて）],
    [(2)　直方体 $1 <= x <= 3$、$-1 <= y <= 1$、$-1 <= z <= 1$ の表面],
    [(3)　(1) の立方体の6枚の面のうち、$x = 1$ の1枚だけ（法線は $bold(e)_x$）。理由も説明しなさい。],
    [(4)　(2) の直方体の $x = 1$ の面（直方体にとっての外向きの法線は $-bold(e)_x$）の流束を、(3) を使って求めなさい。また、残りの5枚の流束の合計を、立体角を使って説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  次の積分を求めなさい。(1) と (2) は全空間で積分します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral (x^2 + y^2 + z^2 + 1) thin delta^3 (bold(r)) dif V$],
    [(2)　$integral x upright(e)^y thin delta^3 (bold(r) - bold(r)_0) dif V$、ただし $bold(r)_0 = (2, 0, 1)$],
    [(3)　$integral_V delta^3 (bold(r)) dif V$、ただし $V$ は中心 $(0, 0, 3)$、半径1の球],
  )
]

#exercise("s7.3", [7.3])[
  原点と、点 $bold(r)_1 = (5, 0, 0)$ の2か所から湧き出す場
  $ bold(A) = bold(r) / r^3 + (bold(r) - bold(r)_1) / (|bold(r) - bold(r)_1|^3) $
  を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(bold(r) - bold(r)_1) \/ abs(bold(r) - bold(r)_1)^3$ は、点 $bold(r)_1$ を原点とみなすと $hat(bold(r)) \/ r^2$ と同じ形です。このことを使って、$op("div") bold(A)$ を3次元のデルタ関数で書きなさい。],
    [(2)　(1) を使って、原点を中心とする半径2の球面と、半径10の球面から出ていく流束を、それぞれ求めなさい。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([逆2乗の場の流束が、原点を囲めば $4 pi$、囲まなければ0になることを示せる], [原点を囲むか、囲まないか、確認問題7.1]),
  ([立体角を使って、流束が面の形によらない理由を説明できる], [立体角で見る、確認問題7.1の(3)(4)]),
  ([湧き出しが原点に集まっていることを、$4 pi delta^3 (bold(r))$ で表す意味を言える], [点に集まった湧き出し、確認問題7.3]),
  ([3次元のデルタ関数を含む積分を計算できる], [3~次元のデルタ関数の定義、確認問題7.2]),
)

#nextsec([第8節　ラプラシアン])[
  第1節の $nabla (1 \/ r) = -hat(bold(r)) \/ r^2$ とこの節の結果を組み合わせると何が言えるかを、次の節で見ます。勾配をとってから発散をとる組み合わせをラプラシアンと呼び、熱の広がり（第9節）や静電場（第17巻）の方程式で主役になります。

  この節の結果を電場に使うのは、第17巻第4節「ガウスの法則」です。
]
]
