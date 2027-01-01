#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：球面（半径 a）の北極 N から、面に沿って距離 ρ の点を集めた円（緯線 θ = ρ/a）。
// 円の半径（空間の中での）は a sin(ρ/a) で、面に沿った距離 ρ より短い。左は球の断面、右は同じ ρ の平面の円。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.5
  let th = 55deg
  circle((0, 0), radius: a, stroke: 0.8pt + c.ink)
  // 緯線（楕円で）
  let rr = a * calc.sin(th)
  let zz = a * calc.cos(th)
  circle((0, zz), radius: (rr, 0.22), stroke: 1.2pt + c.orange)
  // 中心から北極と円の点へ
  line((0, 0), (0, a), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (rr, zz), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: a, anchor: "origin", stroke: 1.6pt + c.blue)
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 0.45, anchor: "origin", stroke: 0.5pt + c.sub)
  content((0.24, 0.5), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$theta$])
  line((0, zz), (rr, zz), stroke: 0.9pt + c.green)
  content((rr + 0.1, zz - 0.03), anchor: "west", lab(size: 7.5pt, fill: c.green)[$a sin theta$])
  circle((0, a), radius: 0.05, fill: c.ink, stroke: none)
  content((0, a + 0.08), anchor: "south", lab(size: 8pt)[N])
  content((0.75, a * 0.98), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[$rho = a theta$])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  content((-0.08, -0.05), anchor: "north-east", lab(size: 7.5pt)[O])
  content((0, -a - 0.12), anchor: "north", lab(size: 8pt)[球面（半径$a$）])
  // 平面の円
  let cx = 4.3
  let rh = a * th / 1rad
  circle((cx, 0.2), radius: rh, stroke: 1.2pt + c.orange)
  line((cx, 0.2), (cx + rh, 0.2), stroke: 1.6pt + c.blue)
  circle((cx, 0.2), radius: 0.04, fill: c.ink, stroke: none)
  content((cx + rh / 2, 0.28), anchor: "south", lab(size: 7.5pt, fill: c.blue)[$rho$])
  content((cx, -a - 0.12), anchor: "north", lab(size: 8pt)[平面])
})

// 図3.2：面に沿った半径 ρ の円の周の長さと 2πρ の比。球面では sin(ρ/a)/(ρ/a)、平面と円柱では 1。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.6
  let sy = 2.6
  let P(u, v) = (u * sx, v * sy)
  line(P(0, 0), P(3.35, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 1.2), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(3.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$rho slash a$])
  content((0.08, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$C slash (2 pi rho)$])
  line(P(0, 1), P(3.14159, 1), stroke: 1.2pt + c.green)
  content(P(2.0, 1.03), anchor: "south", lab(size: 7.5pt, fill: c.green)[平面・円柱])
  let pts = range(1, 61).map(i => { let u = i * 3.14159 / 60; P(u, calc.sin(u) / u) })
  line(P(0, 1), ..pts, stroke: 1.2pt + c.blue)
  content(P(2.1, 0.6), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[球面])
  for (u, t) in ((1, [1]), (2, [2]), (3.14159, [$pi$])) {
    line(P(u, 0), (u * sx, -0.07), stroke: 0.5pt + c.sub)
    content((u * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1, [1])) {
    line(P(0, v), (-0.07, v * sy), stroke: 0.5pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
})

#opener(no: 3, title: [曲面の幾何], subtitle: [曲面の上に住む人が、長さと面積だけで測れること])

#goals(time: [70〜90~分],
  [曲面の表し方から、#strong[第一基本形式]（曲面の計量）を求められる],
  [曲面の上の曲線の長さと、曲面の一部の面積を、第一基本形式で計算できる],
  [円柱は平面と同じ幾何をもち、球面はもたないことを、円周で確かめられる],
)

#prereq[#box[第2節]（計量テンソル、線要素）、#box[第15巻]#sym.wj;#box[第5節]（面のパラメータ表示、面要素）、#box[第2巻]#sym.wj;#box[第4節]（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

一般相対論の時空は、外から眺めることのできない「曲がった空間」です。曲がりを、外の空間を使わずに、中に住む人の測定だけで表す必要があります。

その練習として、まずは外から眺められる曲面（球面や円柱）を使います。曲面の上に計量を作り、曲面の上に住む人が長さと面積だけから、自分の面が平らかどうかを判定できることを見ます。

#recall(src: [#box[第2節]、#box[第15巻]#sym.wj;#box[第5節]、#box[第2巻]#sym.wj;#box[第4節]])[
  - 計量（#box[第2節]）：$dif s^2 = g_(i j) dif x^i dif x^j$を決める対称な$(0, 2)$#sym.wj;型のテンソルです。
  - 面のパラメータ表示（#box[第15巻]#sym.wj;#box[第5節]）：曲面を2~つの数$(u, v)$の関数$bold(r)(u, v)$で表し、$bold(r)_u = partial bold(r) slash partial u$、$bold(r)_v = partial bold(r) slash partial v$と書きます。面要素は$dif S = abs(bold(r)_u times bold(r)_v) dif u dif v$です。
  - テイラー展開（#box[第2巻]#sym.wj;#box[第4節]）：$f(x) = f(0) + f'(0) x + (1 slash 2) f''(0) x^2 + dots.c$です。
]

#part[曲面の計量]

#step(1, [曲面の上の線要素])[
  曲面の上で$(u, v)$を少し変えると、点は$dif bold(r) = bold(r)_u dif u + bold(r)_v dif v$だけ動きます。その長さの2~乗は
  $ dif s^2 = upright(d) bold(r) dot dif bold(r) = E dif u^2 + 2 F dif u dif v + G dif v^2 $
  で、係数は$E = bold(r)_u dot bold(r)_u$、$F = bold(r)_u dot bold(r)_v$、$G = bold(r)_v dot bold(r)_v$です。$x^1 = u$、$x^2 = v$とすると、これは2~次元の計量$g_(1 1) = E$、$g_(1 2) = g_(2 1) = F$、$g_(2 2) = G$です。
]

#definition(title: [定義　第一基本形式])[
  曲面$bold(r)(u, v)$の上の線要素$dif s^2 = E dif u^2 + 2 F dif u dif v + G dif v^2$を、曲面の#strong[第一基本形式]（first fundamental form）と呼びます。

  曲面の上に住む人が測る長さ・角度・面積は、すべて$E$、$F$、$G$で決まります。
]

#step(2, [球面と円柱])[
  半径$a$の球面を、$bold(r) = a (sin theta cos phi, sin theta sin phi, cos theta)$と表します。
  $ bold(r)_theta = a (cos theta cos phi, cos theta sin phi, -sin theta), quad bold(r)_phi = a (-sin theta sin phi, sin theta cos phi, 0) $
  なので、$E = a^2$、$F = 0$、$G = a^2 sin^2 theta$で
  $ dif s^2 = a^2 dif theta^2 + a^2 sin^2 theta dif phi^2 $
  です。半径$a$の円柱は、次のように表せます。
  $ bold(r) = (a cos phi, a sin phi, z), quad bold(r)_phi = (-a sin phi, a cos phi, 0), quad bold(r)_z = (0, 0, 1) $
  したがって
  $ dif s^2 = a^2 dif phi^2 + dif z^2 $
  です。$w = a phi$とおくと$dif s^2 = upright(d) w^2 + dif z^2$で、平面の直交座標と同じです。円柱の紙は、切って平らに広げても、長さが変わりません。
]

#step(3, [面積])[
  $(u, v)$の小さな長方形は、曲面の上では$bold(r)_u dif u$と$bold(r)_v dif v$を2~辺とする平行四辺形です。面積は$abs(bold(r)_u times bold(r)_v) dif u dif v$で、#box[第4巻]#sym.wj;#box[第3節]の$abs(bold(a) times bold(b))^2 = abs(bold(a))^2 abs(bold(b))^2 - (bold(a) dot bold(b))^2$から
  $ dif A = sqrt(E G - F^2) dif u dif v = sqrt(det g) dif u dif v $
  です。球面では$dif A = a^2 sin theta dif theta dif phi$で、全体は$a^2 times 2 times 2 pi = 4 pi a^2$です。面積も、第一基本形式だけで決まります（$dif A$は、思い出そうの面要素$dif S$と同じものです）。
]

#part[内側から測る幾何]

#step(4, [面に沿った円の周の長さ])[
  曲面の上の1~点から、面に沿って測った距離が$rho$の点を集めた円を考えます。球面で北極から測ると、$rho = a theta$なので、円は緯線$theta = rho slash a$で、周の長さは
  $ C = 2 pi a sin (rho / a) $
  です（緯線の上の$dif s = a sin theta dif phi$を1~周足した長さ。図3.1）。$x > 0$では$sin x < x$なので、$C$は平面の$2 pi rho$より短くなります。

  $sin x = x - x^3 slash 6 + dots.c$から
  $ C = 2 pi rho (1 - rho^2 / (6 a^2) + dots.c) $
  です。円柱では$dif s^2 = upright(d) w^2 + dif z^2$が平面と同じなので、円が円柱の裏側（面に沿って$pi a$先）に届くまでの$rho <= pi a$では、$C = 2 pi rho$です。
]

#zu("3.1", fig31, [球面の北極Nから、面に沿って距離$rho$の点を集めた円（橙）。円の半径（空間の中で）は$a sin theta$で、面に沿った距離$rho = a theta$より短いので、周の長さは平面の$2 pi rho$より短い。])

#step(5, [中に住む人が測る曲がり])[
  曲面の上に住む人は、面から出られませんが、半径$rho$の円の周を測ることはできます。ステップ4の式から$2 pi rho - C = pi rho^3 slash (3 a^2) + dots.c$なので
  $ 1 / a^2 = lim_(rho -> 0) 3 / pi (2 pi rho - C) / rho^3 $
  です。右辺は、面に沿った長さだけで決まる量です。この量を、その点の曲面の曲がりの大きさと考えます。
]

#readeq[
  - #strong[意味]：円の周が$2 pi rho$より短くなる度合いで、単位は#box[1/m²]です。
  - #strong[確かめ]：平面と円柱では$C = 2 pi rho$なので0、球面では$1 slash a^2$です（図3.2）。
]

#zu("3.2", fig32, [面に沿った半径$rho$の円の周の長さ$C$と$2 pi rho$の比。球面（青）では$sin(rho slash a) slash (rho slash a)$で、$rho$が大きいほど1より小さくなる。平面と、切り開いたときに円が重ならない範囲の円柱（緑）では1。])

#example("read-3",split:false,title: [地球の上の円])[
  地球を半径$a = 6371$~kmの球とし、ある点から地表に沿って$rho = 1000$~kmの点を集めた円の周を求めます。

  $rho slash a = 0.15696$で、$sin(0.15696) = 0.15632$なので
  $ C = 2 pi a sin(rho / a) = 2 pi times 6371 times 0.15632 "km" approx 6257 "km" $
  です。平面の$2 pi rho approx 6283$~kmより26~kmほど短く、比は$1 - 0.0041$で、近似の$rho^2 slash (6 a^2) = 0.0041$とも合います。地表を測れば、地球が平らでないとわかります。
]

#stuck[
  #qa(
    [地球の表面を、平らな紙の地図に正しく写せないのはなぜですか。],
    [距離をすべて正しく写せる地図があれば、地図の上の円の周は$2 pi rho$のはずです。ところが地表の円の周は$2 pi rho$より短いので、どこかの長さが必ずずれます。メルカトル図法のように角度を保つ地図や、面積を保つ地図はありますが、長さをすべて保つ地図はありません。],
  )
]

#misread[
  「円柱は曲がった面なので、その上の幾何は平面と違う」は誤りです。円柱を外から見たときの曲がり（空間の中での曲がり方）と、面の中に住む人が測る曲がりは別のものです。

  第一基本形式で決まる幾何は、円柱では平面と同じです。一般相対論で使うのは、中から測る曲がりです。
]

#summary[曲面の第一基本形式$E dif u^2 + 2 F dif u dif v + G dif v^2$は、曲面の上の計量です。\ 面に沿った円の周の長さから、中に住む人は曲がりを測れます。]

#exercise("E3-0", [らせん階段の内側と外側],kind:[例題])[
らせん階段の斜面を$bold(r)(u,v)=(u cos v,u sin v,2v)$で表します。第一基本形式を求め、$u=1$と$u=4$でそれぞれ$v$を0から$2 pi$まで増やしたときの道のりと高さの増分を比べてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  円すいの面を調べます。頂点から面に沿って測った距離を$rho$、頂点のまわりの角を$phi$、円すいの軸と面のなす角を$alpha$とし、$bold(r) = (rho sin alpha cos phi, rho sin alpha sin phi, rho cos alpha)$と表します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　第一基本形式を求めなさい。],
    [(2)　$psi = phi sin alpha$とおくと、平面の極座標の線要素になることを示しなさい。$psi$はどの範囲の値をとりますか。],
    [(3)　頂点から距離$rho$の円の周の長さを求め、$2 pi rho$とくらべなさい。円すいの紙を切り開くと、どんな形になりますか。],
  )
]

#exercise("s3.2", [3.2])[
  球面の面積を計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　半径$a$の球面の、北極から$theta <= theta_0$の部分（帽子の形）の面積を求めなさい。],
    [(2)　(1)の面積を、面に沿った半径$rho = a theta_0$の平面の円の面積$pi rho^2$とくらべ、$rho << a$での比を$rho^2 slash a^2$の1~次まで求めなさい。],
    [(3)　地球を半径6371~kmの球とし、北極から面に沿って測った半径$rho = 1000$~kmの円の内側の地表の面積を求め、$pi rho^2$とくらべなさい。],
  )
]

#exercise("s3.3", [3.3])[
  ドーナツの形の面（トーラス）を調べます。$R > b > 0$として、次のように表します。
  $ bold(r) = ((R + b cos v) cos u, (R + b cos v) sin u, b sin v) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　第一基本形式を求めなさい。],
    [(2)　面全体の面積が$4 pi^2 R b$になることを示しなさい。],
    [(3)　$v$を一定にした円（$u$を0から$2 pi$まで動かす）の長さを、$v = 0$（外側）と$v = pi$（内側）で求めなさい。],
  )
]

#deepdive[
  曲面の曲がりの大きさ$1 slash a^2$は、ガウス曲率と呼ばれます。外から見た曲がり（2~つの向きの曲がり方の積）として定義しても、第一基本形式だけで計算できる量になります（ガウスの驚異の定理。この巻では導きません）。

  #box[第7節]では、計量だけから曲率を計算する方法を作ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([曲面の表し方から第一基本形式を求められる], [ステップ1・2、定義（第一基本形式）、確認問題3.1(1)・3.3(1)]),
  ([曲線の長さと面積を、第一基本形式で計算できる], [ステップ3、#study-ref("read-3")[解説例「地球の上の円」]、確認問題3.2・3.3(2)(3)]),
  ([円柱は平面と同じ幾何をもち、球面はもたないことを確かめられる], [ステップ4・5、図3.1・3.2、手が止まりやすいところ、よくある誤解、確認問題3.1(2)(3)]),
)

#nextsec([第4節　共変微分])[
  曲がった座標や曲面の上で、ベクトルの場を微分すると、成分の偏微分だけではテンソルになりません。基底の変わり方を足した共変微分を作り、その係数（クリストッフェル記号）を計量から求めます。
]
]
