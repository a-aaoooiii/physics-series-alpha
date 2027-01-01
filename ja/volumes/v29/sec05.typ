#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：Sの時空図（横にx、縦にct）と、β = 0.5で動くS′の軸。ct′軸はO′の世界線x = βct、
// x′軸はt′ = 0のできごとct = βx。どちらも光の世界線（45°、橙の破線）のほうへ傾く。
// 点はS′の目盛り（ct′ = 1, 2とx′ = 1, 2）で、灰色の双曲線の上にある。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.5
  let g = 1 / calc.sqrt(1 - b * b)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (3.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 3.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  // 目盛りの双曲線
  for k in (1, 2) {
    curve(u => (k * calc.sinh(u), k * calc.cosh(u)), 0, calc.asinh(3.0 / k) * 0.5 + 0.35, n: 60, stroke: (paint: c.line, thickness: 0.8pt))
    curve(u => (k * calc.cosh(u), k * calc.sinh(u)), 0, calc.asinh(3.0 / k) * 0.5 + 0.35, n: 60, stroke: (paint: c.line, thickness: 0.8pt))
  }
  // 光
  line((0, 0), (3.1, 3.1), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((3.05, 3.15), anchor: "south-west", lab(size: 8pt, fill: c.orange)[光$x = c t$])
  // S′の軸
  line((0, 0), (1.6, 3.2), stroke: 1.1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line((0, 0), (3.2, 1.6), stroke: 1.1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((1.62, 3.25), anchor: "south", lab(size: 8pt, fill: c.blue)[$c t'$])
  content((3.25, 1.6), anchor: "west", lab(size: 8pt, fill: c.blue)[$x'$])
  for k in (1, 2) {
    circle((k * g * b, k * g), radius: 0.06, fill: c.blue, stroke: none)
    circle((k * g, k * g * b), radius: 0.06, fill: c.blue, stroke: none)
    content((k * g * b - 0.06, k * g + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[#k])
    content((k * g + 0.06, k * g * b - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[#k])
  }
  for k in (1, 2) {
    line((-0.06, k), (0.06, k), stroke: st)
    content((-0.12, k), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
    line((k, -0.06), (k, 0.06), stroke: st)
    content((k, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
})

// 図5.2：列車の思考実験（第2節）をSの時空図にかいたもの（β = 0.5）。列車の後ろと前の端の世界線（青）、
// 真ん中で出た光（橙）。光が端に届く2つのできごとRとFは、x′軸に平行な線（破線）の上にあり、S′で同時。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.5
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-2.0, 0), (3.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 2.8), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.85), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  // 列車の両端の世界線
  line((-1, 0), (-1 + b * 2.6, 2.6), stroke: 1.1pt + c.blue)
  line((1, 0), (1 + b * 2.6, 2.6), stroke: 1.1pt + c.blue)
  content((-1.05, -0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[後ろの端])
  content((1.05, -0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[前の端])
  // 光
  let tr = 1 / (1 + b)
  let tf = 1 / (1 - b)
  line((0, 0), (-tr, tr), stroke: 1pt + c.orange)
  line((0, 0), (tf, tf), stroke: 1pt + c.orange)
  circle((0, 0), radius: 0.07, fill: c.orange, stroke: none)
  circle((-tr, tr), radius: 0.07, fill: c.ink, stroke: none)
  circle((tf, tf), radius: 0.07, fill: c.ink, stroke: none)
  content((-tr - 0.08, tr + 0.08), anchor: "south-east", lab(size: 8pt)[R])
  content((tf + 0.1, tf - 0.08), anchor: "north-west", lab(size: 8pt)[F])
  // x′軸に平行な線
  line((-tr - 0.6, tr - 0.3), (tf + 0.6, tf + 0.3), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  content((tf + 0.62, tf + 0.32), anchor: "west", lab(size: 8pt, fill: c.green)[S′で同時])
  // Sの時刻
  line((-tr, tr), (0, tr), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((tf, tf), (0, tf), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

// 図5.3：できごとOの光円錐（xとctの断面）。光の世界線（橙）の内側の上が未来、下が過去、
// 外側が「どちらでもない領域」。上下の楕円は、y方向も含めた円錐の形を表す。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.8
  line((-R, R), (0, 0), (R, R), close: true, fill: c.blue-l, stroke: none)
  line((-R, -R), (0, 0), (R, -R), close: true, fill: c.orange-l, stroke: none)
  line((-R - 0.3, -R - 0.3), (R + 0.3, R + 0.3), stroke: 1pt + c.orange)
  line((-R - 0.3, R + 0.3), (R + 0.3, -R - 0.3), stroke: 1pt + c.orange)
  circle((0, R), radius: (R, 0.28), stroke: 0.6pt + c.orange)
  circle((0, -R), radius: (R, 0.28), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  line((-2.6, 0), (2.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.3), (0, 2.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.65), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.42, 0.05), anchor: "south-west", lab(size: 8pt)[O])
  content((0.5, 1.2), anchor: "center", lab(size: 8pt, fill: c.blue)[未来])
  content((0.5, -1.2), anchor: "center", lab(size: 8pt, fill: c.orange)[過去])
  content((1.95, 0.56), anchor: "center", lab(size: 8pt, fill: c.sub)[どちらでも])
  content((1.95, 0.24), anchor: "center", lab(size: 8pt, fill: c.sub)[ない領域])
  content((-1.95, 0.56), anchor: "center", lab(size: 8pt, fill: c.sub)[どちらでも])
  content((-1.95, 0.24), anchor: "center", lab(size: 8pt, fill: c.sub)[ない領域])
})

#opener(no: 5, title: [時空図], subtitle: [時間と空間を1枚の図にかくと、ローレンツ変換が見えてくる])

#goals(time: [80〜100分],
  [#strong[時空図]に、止まった物・動く物・光の#strong[世界線]をかける],
  [動く慣性系の時間の軸と空間の軸を時空図にかき入れ、同時性の相対性と時間の遅れを図から読みとれる],
  [#strong[光円錐]でできごとを分け、原因と結果の順番がどの慣性系でも変わらないことを示せる],
)

#prereq[第2〜4節（同時性の相対性、ローレンツ変換、時間の遅れ）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ローレンツ変換は式で書くと少しとっつきにくいのですが、時間と空間を1枚の図にかくと、2つの慣性系の関係が、軸の傾きとして目に見えるようになります。

同時性の相対性も、時間の遅れも、図の上で読みとれます。光の速さで決まる「影響が届く範囲」も、図の中の円錐としてはっきりします。

#recall(src: [第2〜4節])[
  - ローレンツ変換（第3節）：$beta = V \/ c$、$gamma = 1 \/ sqrt(1 - beta^2)$として、$c t' = gamma (c t - beta x)$、$x' = gamma (x - beta c t)$です。
  - 同時性の相対性（第2節）と時間の遅れ（第4節）：Sで同時のできごとはS′で同時ではなく、動く時計の刻みは$gamma$倍に延びます。
]

#part[時空図と世界線]

#step(1, [時空図の約束])[
  横軸に位置$x$、縦軸に$c t$をとった図を考えます。どちらも長さの単位（たとえば~m）で、同じ目盛りの間隔でかくので、光の進み方$x = plus.minus c t$は、軸と$45 degree$の直線になります。

  図の1つの点が、1つのできごとです。$y$と$z$は、ここでは省きます。
]

#step(2, [世界線])[
  物体が時間とともにたどるできごとをつないだ線を考えます。止まった物体は縦の直線、一定の速さ$u$で動く物体は、縦軸から角$theta$（$tan theta = u \/ c$）だけ傾いた直線です。

  どんな物体も光より遅いので、その線はいつも$45 degree$より立っています。加速する物体の線は曲線ですが、どの点でも傾きは$45 degree$より立っています。
]

#definition(title: [定義　時空図、世界線])[
  縦軸に$c t$、横軸に$x$をとり、できごとを点で表した図を#strong[時空図]（spacetime diagram）と呼びます。

  時空図の上で、物体が時間とともにたどるできごとをつないだ線を、その物体の#strong[世界線]（world line）と呼びます。
]

#part[動く慣性系の軸]

#step(3, [S′の軸を書き入れる])[
  S′の時間の軸（$c t'$軸）は$x' = 0$のできごと、つまりO′（S′の原点）の世界線です。空間の軸（$x'$軸）は$t' = 0$のできごとです。ローレンツ変換から
  $ x' = gamma (x - beta c t) = 0 quad -> quad x = beta c t, quad quad c t' = gamma (c t - beta x) = 0 quad -> quad c t = beta x $
  です。2つの軸は、縦軸と横軸からそれぞれ同じ角だけ、光の線のほうへ傾きます（図5.1）。直交していませんが、S′の座標は、点を2つの軸に平行に読みとって求めます。
]

#zu("5.1", fig51, [Sの時空図に、$beta = 0.5$で動くS′の軸（青）をかき入れたもの。$c t'$軸はO′の世界線、$x'$軸はS′で$t' = 0$のできごと。どちらも光の世界線（橙の破線）に向かって傾く。青い点はS′の目盛り1と2で、Sの目盛りより外にある。])

#step(4, [同時を読む])[
  S′で同時のできごとは、$c t'$が等しいできごとで、$x'$軸に平行な直線の上に並びます。この直線は横軸に平行ではないので、Sでは同時ではありません。

  第2節の列車の思考実験をかくと（図5.2）、光が列車の後ろの端に届くできごとRと、前の端に届くできごとFは、$x'$軸に平行な線の上にあり、S′では同時、SではRが先です。
]

#zu("5.2", fig52, [第2節の列車の思考実験の時空図（$beta = 0.5$）。列車の両端の世界線（青）と、真ん中で出た光（橙）。光が後ろの端に届くできごとRと、前の端に届くできごとFは、$x'$軸に平行な線（緑の破線）の上にありS′では同時だが、Sでは高さ（時刻）が違う。])

#step(5, [目盛りと時間の遅れ])[
  S′の目盛りは、Sの目盛りと同じ長さではありません。$c t' = 1$、$x' = 0$のできごとは、逆変換（第3節。$V$を$-V$にした式）
  $ c t = gamma (c t' + beta x') = gamma, quad x = gamma (x' + beta c t') = gamma beta $
  から$(c t, x) = (gamma, gamma beta)$にあり、$(c t)^2 - x^2 = gamma^2 (1 - beta^2) = 1$を満たします。つまりS′の目盛り1は、双曲線$(c t)^2 - x^2 = 1$と$c t'$軸の交点です（図5.1の灰色の線。第6節で、この双曲線の意味を学びます）。

  O′の時計が$c t' = 1$を指すとき、Sの時刻は$c t = gamma > 1$で、時間の遅れがそのまま図に表れています。
]

#example("read-8",split:false,title: [目盛りの点を求める])[
  $beta = 0.60$（$gamma = 1.25$）とします。S′の2つの目盛りの点は、Sの座標$(c t, x)$で
  $ (c t' = 1 "m", x' = 0) -> (1.25 "m", 0.75 "m"), quad (c t' = 0, x' = 1 "m") -> (0.75 "m", 1.25 "m") $
  です。前者は$(c t)^2 - x^2 = 1.5625 - 0.5625 = 1$、後者は$x^2 - (c t)^2 = 1$を満たします（単位は$"m"^2$）。
]

#part[光円錐と因果]

#step(6, [光円錐])[
  できごとOから出た光の世界線は、時空図ではOを通る$45 degree$の2本の直線です。$y$も含めると円錐、$z$も含めると、各時刻の切り口が、光の速さで広がる球面になります。

  Oで起きたことが影響を及ぼせるのは、光より速くない信号が届くできごと、つまりこの円錐の面と内側の、上の部分だけです（図5.3）。
]

#definition(title: [定義　光円錐])[
  できごとOを通る光の世界線がつくる円錐を、Oの#strong[光円錐]（light cone）と呼びます。

  円錐の内側の上をOの未来、内側の下をOの過去、外側を、Oの未来でも過去でもない領域と呼びます。円錐の面の上は、Oと光で結べるできごとです。
]

#zu("5.3", fig53, [できごとOの光円錐（$x$と$c t$の断面）。光の世界線（橙）の内側の上（青）がOの未来、下（橙）がOの過去、外側がどちらでもない領域。楕円は、$y$の向きも含めた円錐の形を表す。])

#step(7, [順番が変わらないできごと])[
  Oの未来のできごとP（$c t_"P" > abs(x_"P")$）を考えます。どの慣性系S′（$abs(beta) < 1$）でも
  $ c t'_"P" = gamma (c t_"P" - beta x_"P") >= gamma (c t_"P" - abs(beta) abs(x_"P")) >= gamma (c t_"P" - abs(x_"P")) > 0 $
  です。Oの未来のできごとは、どの慣性系でもOより後に起きます。原因と結果の順番は、どの慣性系でも変わりません。

  一方、$abs(x_"Q") > c t_"Q" > 0$なら、$beta=c t_"Q" \/ x_"Q"$でQと原点Oは同時です。同じ向きにさらに速く動く慣性系ではQが先になります。

  順番が入れかわるのは、光でも結べないできごとどうしだけです。
]

#readeq[
  - #strong[意味]：Oの未来のできごとは、どの慣性系から見てもOより後に起きます。
  - #strong[符号]：$abs(beta) < 1$なので、$beta x_"P"$が正でも負でも、$c t_"P" - beta x_"P"$は正です。
  - #strong[単位]：$c t$、$c t'$、$x$はどれも長さ（m）で、$beta$と$gamma$には単位がありません。
  - #strong[確かめ]：$beta = 0$なら$c t'_"P" = c t_"P"$に戻ります。光の世界線の上（$c t = abs(x)$）でも$c t' = gamma (c t - beta x) > 0$です。
]

#example("read-9",split:false,title: [地球と火星])[
  地球と火星が$9.0 times 10^10$~m（光で5分）離れているとき、地球でのできごとの1分後に、火星でできごとが起きたとします（太陽が静止する系で）。

  $c Delta t = 1.8 times 10^10$~mは距離より小さいので、2つのできごとは光でも結べません。$beta > 1.8 \/ 9.0 = 0.20$で地球から火星の向きに動く慣性系では、火星のできごとのほうが先に起きます。

  地球のできごとが、火星のできごとの原因になることはできません。
]

#stuck[
  #qa(
    [S′の軸が直交していないのに、座標を読みとれるのですか。],
    [読みとれます。点から$x'$軸に平行な線を引いて$c t'$軸と交わる目盛りが$c t'$、$c t'$軸に平行な線を引いて$x'$軸と交わる目盛りが$x'$です。紙の上で直交していないのは、紙の上の長さが、ローレンツ変換で保たれる量ではないからです（第6節）。],
  )
  #qa(
    [光の世界線は、S′ではどこにありますか。],
    [S′の時空図でも$45 degree$の線です。図5.1で、光の線が$c t'$軸と$x'$軸のちょうど真ん中を通っていることが、光速不変の原理を表しています。],
  )
]

#misread[
  「時空図の上で長い線ほど、長い時間がかかる」は誤りです。図5.1のように、紙の上の長さは慣性系の目盛りと合いません。

  たとえば、$c t'$軸上の目盛り1までの線は、$c t$軸上の目盛り1までの線より紙の上では長いのに、どちらも同じ1です。紙の上の長さではなく、目盛りの双曲線で比べます。
]

#summary[時空図で、動く慣性系の軸と同時の線は、光の世界線のほうへ傾きます。\ 光円錐の未来のできごとは、どの慣性系でも後に起きます。]

#exercise("E5-0", [同時の線と光の交点],kind:[例題])[
慣性系$S'$は慣性系$S$に対して$+x$向きに$V=0.50c$で進みます。両原点が重なる$t=t'=0$に、原点から左右へ光を放ちます。

$S$の時空図で横軸を$x$、縦軸を$c t$とし、どちらもmで測ります。$S'$で点$P$の表すできごと$(c t,x)=(6,0)$~mと同時の線を引き、左右の光の世界線との交点を$(c t,x)$で求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  Sの時空図（$c t$と$x$の単位はm）に、次の世界線をかき、式で表しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = 2.0$~mに止まった物体。],
    [(2)　$t = 0$に原点を出て、$+x$の向きに$0.50 c$で動く物体。],
    [(3)　$t = 0$に$x = 1.0$~mから$-x$の向きに出た光。],
  )
]

#exercise("s5.2", [5.2])[
  $beta = 0.60$で動くS′について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　Sの時空図で、$c t'$軸と$x'$軸の式を求めなさい。],
    [(2)　S′で$c t' = 2.0$~m、$x' = 1.0$~mのできごとの、Sでの座標を求めなさい。],
    [(3)　(2)のできごとを通る、S′で同時の線（$c t' = 2.0$~m）の式を、Sの座標で書きなさい。],
    [(4)　O′の時計が$c t' = 2.0$~mを指すできごとの、Sでの時刻$c t$を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  原点Oに対して、次のできごとが未来・過去・どちらでもない領域のどれにあるかを答えなさい（$(c t, x)$の単位はm）。

  A$(3, 2)$、B$(2, 3)$、C$(-4, 1)$。また、Bについて、Oと同時になる慣性系の$beta$を求め、BがOより先に起きる慣性系があることを示しなさい。

  Aは、どの慣性系でもOより後に起きることも示しなさい。
]

#deepdive[
  たがいに相手の光円錐の外側にある2つのできごとのあいだには、どの慣性系でも、信号を送れません。

  もし光より速い信号があれば、ある慣性系では、結果が原因より先に届くことになり、過去に信号を送れてしまいます。

  特殊相対論が「光より速く情報を送れない」ことを要求するのは、この因果の順番を守るためです。時空図は、加速する物体（第30巻）や、重力のある時空（第48巻）でも、考えをまとめる基本の道具になります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時空図に世界線をかける], [ステップ1・2、定義（時空図、世界線）、確認問題5.1]),
  ([動く慣性系の軸をかき、同時性の相対性と時間の遅れを読みとれる], [ステップ3〜5、図5.1・5.2、#study-ref("read-8")[解説例「目盛りの点を求める」]、手が止まりやすいところ、よくある誤解、確認問題5.2]),
  ([光円錐でできごとを分け、因果の順番が保たれることを示せる], [ステップ6・7、定義（光円錐）、図5.3、式を読む、#study-ref("read-9")[解説例「地球と火星」]、確認問題5.3]),
)

#nextsec([第6節　不変間隔])[
  図5.1の双曲線は、どの慣性系で測っても変わらない「時空の距離」を表しています。
]
]
