#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：シュヴァルツシルト座標の (r, t) 平面（単位 r_s）。灰の曲線は動径方向の光 t = ±r* + 定数、
// r* = r + ln|r − 1|。光円錐（青）は外では上向きに開くが、r → r_s で細くなる。r < r_s（赤の線の左）では、
// 光円錐は r が減る向き（左）に開く。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.4
  let sy = 0.85
  let ty0 = -0.5
  let P(x, y) = (x * sx, (y - ty0) * sy)
  line(P(0, ty0), P(5.3, ty0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(P(0, ty0), P(0, 5.8), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(P(5.35, ty0), anchor: "west", lab(size: 8pt)[$r slash r_"s"$])
  content(P(0, 5.9), anchor: "south", lab(size: 8pt)[$t slash r_"s"$])
  for k in (1, 2, 3, 4, 5) {
    line(P(k, ty0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 7.5pt)[#k])
  }
  let rst(x) = x + calc.ln(calc.abs(x - 1))
  let tmax = 5.6
  // 外の光の世界線（灰）：外へ t = r* + C、内へ t = −r* + C
  for C in (-3.0, -1.0, 1.0) {
    let pts = range(0, 81).map(j => { let x = 1.005 + j * (5.2 - 1.005) / 80; (x, rst(x) + C) }).filter(q => q.at(1) > ty0 and q.at(1) < tmax)
    if pts.len() > 1 { line(..pts.map(q => P(q.at(0), q.at(1))), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
  }
  for C in (4.0, 6.0, 8.0) {
    let pts = range(0, 81).map(j => { let x = 1.005 + j * (5.2 - 1.005) / 80; (x, -rst(x) + C) }).filter(q => q.at(1) > ty0 and q.at(1) < tmax)
    if pts.len() > 1 { line(..pts.map(q => P(q.at(0), q.at(1))), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
  }
  line(P(1, ty0), P(1, tmax), stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  // 光円錐：点 (x, t0) から、光の2つの向き (Δr, Δt) = (±f s, s) へ（f = 1 − 1/x）。図の目盛りどおりに描く
  let t0 = 2.4
  let s0 = 0.7
  for x in (4.0, 2.6, 1.7, 1.2) {
    let f = 1 - 1 / x
    line(P(x, t0), P(x + f * s0, t0 + s0), P(x - f * s0, t0 + s0), close: true, fill: c.blue.transparentize(60%), stroke: 0.8pt + c.blue)
  }
  // 中（r = 0.55）：f < 0。光の向きは (Δr, Δt) = (−|f| s, ±s) で、そのあいだ（r が減る向き）を塗る
  let x = 0.55
  let f = calc.abs(1 - 1 / x)
  line(P(x, t0), P(x - f * s0 * 0.6, t0 + s0 * 0.6), P(x - f * s0 * 0.6, t0 - s0 * 0.6), close: true, fill: c.red.transparentize(65%), stroke: 0.8pt + c.red)
  content(P(0.95, 5.35), anchor: "east", lab(size: 8pt, fill: c.red)[事象の])
  content(P(0.95, 4.95), anchor: "east", lab(size: 8pt, fill: c.red)[地平線])
  content(P(0.95, 4.55), anchor: "east", lab(size: 8pt, fill: c.red)[$r = r_"s"$])
  content(P(0.5, 0.9), anchor: "north", lab(size: 8pt, fill: c.red)[ブラック])
  content(P(0.5, 0.45), anchor: "north", lab(size: 8pt, fill: c.red)[ホール])
  content(P(4.45, t0 + s0 + 0.15), anchor: "south", lab(size: 8pt, fill: c.blue)[光円錐])
})

// 図4.2：遠くで止まっていた物体（E = 1）が r = 6 r_s から落ちるときの r。固有時 τ（青）では r_s を有限の時間で
// 越えて中心に達するが、遠くの時計の t（橙の破線）では r_s に近づくだけで越えない（時間の単位は r_s/c）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.46
  let sy = 0.62
  xy-axes(x0: 0, x1: 20.5, y0: 0, y1: 6.3, sx: sx, sy: sy, xt: (5, 10, 15, 20), yt: (1, 2, 3, 4, 5, 6), xl: [時間$slash (r_"s" slash c)$], yl: [$r slash r_"s"$])
  let x0 = 6.0
  let taus = range(0, 81).map(j => { let x = x0 - j * x0 / 80; ((2 / 3) * (calc.pow(x0, 1.5) - calc.pow(x, 1.5)) * sx, x * sy) })
  line(..taus, stroke: 1.4pt + c.blue)
  let F(y) = 2 * (y * y * y / 3 + y) + calc.ln((y - 1) / (y + 1))
  let y0 = calc.sqrt(x0)
  let tt = range(0, 121).map(j => { let x = 1.0003 + (x0 - 1.0003) * calc.pow(1 - j / 120, 3); (x, F(y0) - F(calc.sqrt(x))) }).filter(q => q.at(1) <= 20.3)
  line(..tt.map(q => (q.at(1) * sx, q.at(0) * sy)), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((0, 1 * sy), (20.3 * sx, 1 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"))
  content((20.4 * sx, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$r_"s"$])
  content((7.2 * sx, 2.2 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[固有時$tau$])
  content((13.5 * sx, 1.45 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[遠くの時計の$t$])
})

#opener(no: 4, title: [ブラックホール], subtitle: [光も出てこられない面])

#goals(time: [80〜100分],
  [動径方向に進む光の世界線を求め、$r -> r_"s"$で光円錐が細くなることと、$r < r_"s"$では$r$が減り続けることを説明できる],
  [自由落下する物体が、有限の固有時で$r_"s"$を越えて中心に達する一方、遠くの時計では$r_"s"$に着かないように見えることを計算できる],
  [#strong[事象の地平線]と#strong[ブラックホール]を説明し、その大きさや、そばの潮汐力を見積もれる],
)

#prereq[#box[第3節]（シュヴァルツシルト解）、#box[第29巻]#sym.wj;#box[第5節]（時空図、光円錐）、#box[第48巻]#sym.wj;#box[第1・6・8節]（潮汐力、シュヴァルツシルト時空の保存量、光子球）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第3節]のシュヴァルツシルト解は、星の外の真空で成り立ちます。ふつうの星では、表面の半径$R$が$r_"s" = 2 G M$よりずっと大きく（太陽は$R = 7.0 times 10^5$~km、$r_"s" = 2.95$~km）、解の$r = r_"s"$のところは星の中に隠れています。

ところが、重い星が燃えつきて自分の重さでつぶれると、半径が$r_"s"$より小さくなることがあります。

星の外に$r=r_"s"$の面が現れます。そこに外から近づくと、$g_(t t)$は0に近づき、$g_(r r)$は発散します。落下する物体の時計で測っても、この面に着くまでに無限の時間がかかるのでしょうか。

#recall(src: [#box[第3節]、#box[第29巻]#sym.wj;#box[第5節]、#box[第48巻]#sym.wj;#box[第1・6節]])[
  - シュヴァルツシルト解（#box[第3節]）：$c = 1$で、$r_"s" = 2 G M$として
    $ upright(d) s^2 = -(1 - r_"s" / r) dif t^2 + (dif r^2) / (1 - r_"s" slash r) + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
    です。$t$は、遠くに止まった時計の時間です。
  - 光円錐（#box[第29巻]#sym.wj;#box[第5節]）：時空図で、1~つのできごとを通る光の世界線がつくる円錐を光円錐と呼びました。物体の世界線は、光円錐の内側を未来の向きに進みます。$c = 1$の慣性系では、光の世界線の傾きは$plus.minus 1$です。
  - 保存量（#box[第48巻]#sym.wj;#box[第6節]）：測地線の上で$E = (1 - r_"s" slash r) upright(d) t slash upright(d) tau$は一定です。動径方向の運動では、規格化の式$-(1 - r_"s" slash r) dot(t)^2 + dot(r)^2 slash (1 - r_"s" slash r) = -1$（ドットは$tau$での微分）から、$dot(r)^2 = E^2 - (1 - r_"s" slash r)$です。
  - 潮汐力（#box[第48巻]#sym.wj;#box[第1節]）：質量$M$から距離$r$で、縦に$Delta r$離れた2#sym.wj;点の相対的な加速度は$2 G M Delta r slash r^3$です（SI）。
]

#part[動径方向の光]

#step(1, [光の世界線])[
  中心に向かう向き、または中心から遠ざかる向きに進む光では、$dif theta$と$dif phi$は0で、$upright(d) s^2 = 0$です。計量から
  $ -(1 - r_"s" / r) dif t^2 + (dif r^2) / (1 - r_"s" slash r) = 0, quad "つまり" quad (dif t) / (dif r) = plus.minus 1 / (1 - r_"s" slash r) $
  です（#h(1.2pt)$+$が外へ、#h(1.2pt)$-$が中へ進む光）。$r > r_"s"$で積分すると
  $ t = plus.minus r^* + med "定数", quad r^* = r + r_"s" ln (r / r_"s" - 1) $
  です（$r^*$を$r$で微分すると$1 + r_"s" slash (r - r_"s") = 1 slash (1 - r_"s" slash r)$に戻ります）。遠く（$r >> r_"s"$）では$r^* approx r$で、平らな時空の$t = plus.minus r + med "定数"$と同じです。
]

#step(2, [光円錐が細くなる])[
  $(r, t)$の時空図で、光の世界線の傾き$upright(d) t slash upright(d) r = plus.minus 1 slash (1 - r_"s" slash r)$は、$r -> r_"s"$で$plus.minus infinity$になります。光円錐は、$r_"s"$に近づくほど細くなります（図4.1）。

  光を受け取る半径を固定して、発光点を外から$r_"s"$に近づけます。発光点の$r^*$は$-infinity$に向かうので、受信までの座標時間$Delta t=Delta r^*$は限りなく長くなります。
]

#zu("4.1", fig41, [シュヴァルツシルト座標の時空図（単位$r_"s"$）。灰の破線は動径方向の光の世界線。光円錐（青）は$r_"s"$に近づくほど細くなり、$r < r_"s"$（赤）では$r$が減る向き（左）に開く。])

#step(3, [$r < r_"s"$では、$r$が減り続ける])[
  $r < r_"s"$では$1 - r_"s" slash r < 0$なので、$a = r_"s" slash r - 1 > 0$とおくと、計量の動径の部分は
  $ upright(d) s^2 = a dif t^2 - (dif r^2) / a $
  です。$dif t^2$の係数が正、$dif r^2$の係数が負で、外とは役割が入れかわっています。物体の世界線では$upright(d) s^2 = -upright(d) tau^2 < 0$なので、$dif r^2 slash a = upright(d) tau^2 + a dif t^2 > 0$で、$dif r$は0になれません。

  物体の$r$は、止まることも向きを変えることもできず、入ってきたときに減っていた$r$は、そのあとも減り続けて、$r = 0$に達します。

  $r < r_"s"$では、$r$が時間の役目をし、その「未来」は$r$の小さい向きです（図4.1の赤い円錐）。

  光も同じで、$r < r_"s"$から出た光は、外へ出られません。
]

#definition(title: [定義　事象の地平線とブラックホール])[
  時空のある領域から出た光が、どれも遠くまで届かないとき、その領域を#strong[ブラックホール]（black hole）と呼び、その境界を#strong[事象の地平線]（event horizon）と呼びます。

  天体の半径が$r_"s"$より小さいとき、シュヴァルツシルト解の$r = r_"s" = 2 G M$の球面が事象の地平線で、$r < r_"s"$がブラックホールです。
]

#misread[
  $r=r_"s"$で$g_(r r)$が発散するのは、シュヴァルツシルト座標がこの面で使えなくなるためです。計量の成分が発散するだけでは、時空の曲率が発散するとはいえません。

  ステップ4で見るように、落ちていく物体の固有時は有限で、別の時間の座標を選ぶと、計量の成分は$r_"s"$でも有限です（確認問題4.1(3)）。

  潮汐力（曲率）は$r_"s"$で有限です。#study-ref("read-6")[解説例「ブラックホールの大きさと潮汐力」]で値を求めます。限りなく大きくなるのは$r = 0$のほうです。
]

#part[落ちていく物体]

#step(4, [固有時で見る])[
  遠くで止まっていた物体が、まっすぐ中心に向かって落ちるとします。遠くでは$dot(t) = 1$なので$E = 1$で、保存量の式は
  $ dot(r)^2 = E^2 - (1 - r_"s" / r) = r_"s" / r, quad (dif r) / (dif tau) = -sqrt(r_"s" / r) $
  です。落下中は$r$が減るので負の根を選びました。速さはニュートン力学の$sqrt(2 G M slash r)$と同じ形です。$dif tau=-sqrt(r slash r_"s") dif r$を$r_1$から$r_2$まで積分すると、落下にかかる固有時は
  $ Delta tau = 2 / (3 sqrt(r_"s")) (r_1^(3 slash 2) - r_2^(3 slash 2)) $
  です。$r_2=r_"s"$を代入しても、この式は有限です。さらに地平線から中心までの固有時は$2 r_"s" slash 3$で、SIでは$2 r_"s" slash (3 c)$です。
]

#step(5, [遠くの時計で見る])[
  同じ落下を、遠くの時計$t$で見ます。$dot(t) = E slash (1 - r_"s" slash r) = 1 slash (1 - r_"s" slash r)$なので
  $ (dif t) / (dif r) = dot(t) / dot(r) = -1 / ((1 - r_"s" slash r) sqrt(r_"s" slash r)) $
  です。地平線のすぐ外では右辺を$-r_"s" slash (r-r_"s")$で近似できます。積分すると$t approx -r_"s" ln(r slash r_"s"-1)+ med "定数"$です。落下する時計では有限の時間でも、座標時刻は$r -> r_"s"$で無限大に向かいます。遠方には地平線を越えたことを知らせる光は届きません。図4.2で2つの時間を比べてください。

  物体から届く光は、だんだん間隔がのびて赤くなり、暗くなって見えなくなります。
]

#zu("4.2", fig42, [遠くで止まっていた物体が$6 r_"s"$から落ちるとき。固有時$tau$（青）では有限の時間で$r_"s"$を越えて中心に達するが、遠くの時計の$t$（橙の破線）では$r_"s"$に近づくだけに見える。])

#readeq[
  - #strong[意味]：同じ落下が、落ちる物体の時計では有限の時間、遠くの時計では無限の時間です。2~つの時計は、重力の中で進み方が違う（#box[第48巻]）ので、矛盾ではありません。
  - #strong[符号]：$upright(d) r slash upright(d) tau < 0$を選びました（落ちる向き）。$r < r_"s"$では、ステップ3から、向きを変えることはできません。
  - #strong[単位]：$c = 1$では時間も長さです。SIでは$Delta tau = 2 (r_1^(3 slash 2) - r_2^(3 slash 2)) slash (3 c sqrt(r_"s"))$です。
  - #strong[確かめ]：$r >> r_"s"$では$upright(d) t slash upright(d) r approx -1 slash sqrt(r_"s" slash r) = upright(d) tau slash upright(d) r$で、2~つの時計の違いは小さくなります。
]

#part[ブラックホールの大きさ]

#example("read-6",split:false,title: [ブラックホールの大きさと潮汐力])[
  太陽の質量を$M_dot.o$と書きます。太陽の$r_"s" = 2 G M_dot.o slash c^2$は2.95~kmで、$r_"s"$は質量に比例するので
  $ r_"s" = 2.95 "km" times M / M_dot.o $
  です。星がつぶれてできる$10 M_dot.o$のブラックホールでは29.5~kmです。私たちの銀河の中心にあるブラックホール、いて座A\*（質量は$4.3 times 10^6 M_dot.o$）では$1.27 times 10^10$~mで、太陽の半径の約18~倍です。

  地平線での潮汐力を、ニュートンの式で見積もります。$r = r_"s"$では$2 G M slash r_"s"^3 = c^2 slash r_"s"^2$なので、縦に2~m離れた2#sym.wj;点の加速度の差は
  $ 10 M_dot.o colon (3.0 times 10^8)^2 / (2.95 times 10^4)^2 times 2 approx 2 times 10^8 space "m/s"^2 $
  $ "いて座 A*" colon (3.0 times 10^8)^2 / (1.27 times 10^10)^2 times 2 approx 1 times 10^(-3) space "m/s"^2 $
  です。小さなブラックホールでは、地平線に着く前に体が引きのばされますが、大きなブラックホールでは、地平線を越えるときに何も感じません。

  地平線は、その場で何かがある面ではなく、「もう外へ光を送れない」という時空の性質の境目です。
]

#stuck[
  #qa(
    [光さえ出てこないのに、ブラックホールがあることを、どうやって確かめるのですか。],
    [まわりへの重力で確かめます。いて座A\* は、そのまわりを十数年で回る星などの軌道から質量が求められ、2020~年のノーベル物理学賞になりました。また、まわりのガスが出す電波を地球規模の電波望遠鏡でとらえ、#box[第48巻]#sym.wj;#box[第8節]の光子球のあたりで光の輪ができ、中が暗くなる「影」の画像が、M87の中心といて座A\* について得られています（観測は2017~年、発表は2019~年と2022~年）。],
  )
]

#summary[$r < r_"s" = 2 G M$では$r$が減り続け、光も外へ出られません（ブラックホール）。\ 落ちる物体は有限の固有時で地平線を越えますが、遠くからは見えません。]

#exercise("E4-0", [同じ受信機に届く2つの光],kind:[例題])[
$c=1$とします。シュヴァルツシルト座標で同じ時刻に、半径$2 r_"s"$と$1.1 r_"s"$から同じ動径に沿って外向きに光を出します。

$10 r_"s"$で静止する受信機に届く座標時刻の差と、受信機の時計で測る時間差を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  動径方向の光を調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$t = plus.minus (r + r_"s" ln(r slash r_"s" - 1)) + med "定数"$が、$upright(d) t slash upright(d) r = plus.minus 1 slash (1 - r_"s" slash r)$を満たすことを確かめなさい。],
    [(2)　$r = 1.1 r_"s"$から外へ出した光が$r = 10 r_"s"$に届くまでの$t$の差を、$r_"s"$の何倍かで求めなさい。$M = 10 M_dot.o$（$r_"s" = 29.5$~km）では何sですか（$c = 3.0 times 10^8$~#box[m/s]）。],
    [(3)　$v = t + r^*$を時間の代わりに使うと、計量の動径の部分が$-(1 - r_"s" slash r) dif v^2 + 2 dif v dif r$になることを示し、$r = r_"s"$でも成分が有限であることを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  落ちていく物体の時間を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　遠くで止まっていた物体が、$r_"s"$から中心まで落ちる固有時を求めなさい。質量$10 M_dot.o$（$r_"s" = 29.5$~km）と、いて座A\*（$r_"s" = 1.27 times 10^10$~m）について、sで答えなさい。],
    [(2)　$10 M_dot.o$のブラックホールに$10 r_"s"$から落ちるとき、$r_"s"$に着くまでの固有時を求めなさい（遠くで止まっていた物体とする）。],
    [(3)　ステップ5の式で、$r$が$r_"s"$に近いとき$upright(d) t slash upright(d) r approx -r_"s" slash (r - r_"s")$になることを確かめ、$r - r_"s"$が$1 slash 10$になるたびに、$t$がどれだけふえるかを答えなさい。],
  )
]

#exercise("s4.3", [4.3])[
  ブラックホールの大きさを見積もります（$G M_dot.o slash c^2 = 1.48$~km）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　地球（$M = 3.0 times 10^(-6) M_dot.o$）の$r_"s"$を求めなさい。],
    [(2)　太陽（$M_dot.o = 2.0 times 10^30$~kg）を、半径が$r_"s"$の球に縮めたときの平均の密度を求めなさい。],
    [(3)　M87の中心のブラックホール（$6.5 times 10^9 M_dot.o$、距離$5.2 times 10^23$~m）の光子球のふちに見える輪の直径$2 times 3 sqrt(3) G M slash c^2$は、地球から何秒角に見えますか。],
    [(4)　地平線で縦に2~m離れた2#sym.wj;点の加速度の差が、地表の重力の加速度$9.8 space "m/s"^2$と同じになるのは、質量が太陽の何倍のブラックホールですか。そこへ落ちた人が地平線を越えたあと、外へ光の信号を送れない理由を、ステップ3を使って説明しなさい。],
  )
]

#deepdive[
  確認問題4.1（3）の$v$を使った座標（エディントン-フィンケルシュタイン座標）や、内と外をまとめて1~枚の時空図に描く座標（クラスカル座標）を使うと、地平線を越える世界線を、$r_"s"$で途切れずに描けます。

  $r = 0$では曲率が無限大になり、一般相対論そのものが使えなくなります（特異点）。量子論を入れると、ブラックホールは温度をもち、わずかに光を出して（ホーキング放射）ゆっくり蒸発しますが、星の質量のブラックホールでは、その温度は$10^(-8)$~K程度です。

  ブラックホールのまわりのガスが光る話は、#box[第58巻]#sym.wj;#box[第8節]「ブラックホールと降着」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([動径方向の光の世界線を求め、光円錐が細くなることと、$r < r_"s"$で$r$が減り続けることを説明できる], [ステップ1〜3、図4.1、よくある誤解、確認問題4.1・4.3(4)]),
  ([落ちる物体の固有時と、遠くの時計の時間を計算できる], [ステップ4・5、図4.2、式を読む、確認問題4.2]),
  ([事象の地平線とブラックホールを説明し、大きさや潮汐力を見積もれる], [定義（事象の地平線とブラックホール）、#study-ref("read-6")[解説例「ブラックホールの大きさと潮汐力」]、手が止まりやすいところ、確認問題4.3]),
)

#nextsec([第5節　線形化した重力])[
  ここからは、重力が弱い場合にもどり、計量を平らな時空からの小さなずれとして扱います。アインシュタイン方程式は、電磁気のポテンシャルの方程式とよく似た波動方程式になり、重力波の準備が整います。
]
]
