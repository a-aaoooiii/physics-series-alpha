#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：2~次元の小さな正方形の面にはたらく応力。右の面に σ_xx（右向き）と σ_yx（上向き）、
// 上の面に σ_yy（上向き）と σ_xy（右向き）。左と下の面は逆向き。せん断の矢印は垂直の矢印と交わらない位置に置く。
#let fig21 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let a = 1.6
  rect((-a / 2, -a / 2), (a / 2, a / 2), stroke: (paint: c.ink, thickness: 0.9pt), fill: rgb("#eef3fa"))
  let ar(p, q, col) = line(p, q, stroke: (paint: col, thickness: 1.1pt), mark: (end: "stealth", fill: col, scale: 0.5))
  // 垂直応力（赤）
  ar((a / 2, 0), (a / 2 + 0.85, 0), c.red)
  ar((-a / 2, 0), (-a / 2 - 0.85, 0), c.red)
  ar((0, a / 2), (0, a / 2 + 0.75), c.red)
  ar((0, -a / 2), (0, -a / 2 - 0.75), c.red)
  // せん断応力（青）：右の面は上半分、左の面は下半分、上の面は右半分、下の面は左半分
  ar((a / 2 + 0.12, 0.12), (a / 2 + 0.12, 0.7), c.blue)
  ar((-a / 2 - 0.12, -0.12), (-a / 2 - 0.12, -0.7), c.blue)
  ar((0.12, a / 2 + 0.12), (0.7, a / 2 + 0.12), c.blue)
  ar((-0.12, -a / 2 - 0.12), (-0.7, -a / 2 - 0.12), c.blue)
  content((a / 2 + 0.9, 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[$sigma_(x x)$])
  content((a / 2 + 0.2, 0.62), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma_(y x)$])
  content((0.08, a / 2 + 0.78), anchor: "south-west", lab(size: 8pt, fill: c.red)[$sigma_(y y)$])
  content((0.76, a / 2 + 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$sigma_(x y)$])
  // 座標軸
  line((-2.3, -1.65), (-1.6, -1.65), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  line((-2.3, -1.65), (-2.3, -0.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.55, -1.65), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-2.3, -0.9), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

// 図2.2：引っぱった棒（σ0）を、法線が軸と θ = 30° をなす面で切った左の部分。切り口の力 t は軸の向きで、
// 面に垂直な成分 σ_n と、面に沿った成分 τ に分かれる（分解は切り口から少し外に出して描く）。
#let fig22 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let th = 30deg
  let h = 0.6
  let cx = 2.4
  let dl = h / calc.cos(th) * calc.sin(th)
  line((0, -h), (cx + dl, -h), (cx - dl, h), (0, h), close: true, stroke: (paint: c.ink, thickness: 0.9pt), fill: rgb("#eef3fa"))
  let ar(p, q, col, w: 1.1pt, d: none) = line(p, q, stroke: (paint: col, thickness: w, dash: d), mark: (end: "stealth", fill: col, scale: 0.5))
  ar((0, 0), (-0.9, 0), c.red)
  content((-0.95, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[$sigma_0$])
  let off = 0.32
  let p0 = (cx + off * calc.cos(th), off * calc.sin(th))
  let px = p0.at(0)
  let py = p0.at(1)
  circle(p0, radius: 0.03, fill: c.ink, stroke: none)
  let tl = 1.3
  ar(p0, (px + tl, py), c.red)
  content((px + tl + 0.05, py), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(t)$])
  let nl = tl * calc.cos(th)
  ar(p0, (px + nl * calc.cos(th), py + nl * calc.sin(th)), c.blue, d: "dashed")
  content((px + nl * calc.cos(th) + 0.05, py + nl * calc.sin(th) + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$sigma_n$])
  let sl = tl * calc.sin(th)
  ar(p0, (px + sl * calc.sin(th), py - sl * calc.cos(th)), c.green, d: "dashed")
  content((px + sl * calc.sin(th) + 0.08, py - sl * calc.cos(th) - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.green)[$tau$])
  // 法線
  ar((cx - dl - 0.05, h + 0.02), (cx - dl - 0.05 + 0.7 * calc.cos(th), h + 0.02 + 0.7 * calc.sin(th)), c.sub, w: 0.7pt)
  content((cx - dl - 0.05 + 0.7 * calc.cos(th) + 0.06, h + 0.02 + 0.7 * calc.sin(th)), anchor: "west", lab(size: 8pt, fill: c.sub)[$hat(bold(n))$])
  arc((px, py), start: 0deg, stop: 30deg, radius: 0.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt))
  content((px + 0.6 * calc.cos(15deg), py + 0.6 * calc.sin(15deg)), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$theta$])
})

#opener(no: 2, title: [応力テンソル], subtitle: [面の向きから、その面にどんな力がはたらくかを求める])

#goals(time: [80〜100分],
  [面を通してはたらく力（応力）を、面の向きと力の向きをもつ#strong[応力テンソル]で表し、どんな向きの面にはたらく力も求められる],
  [小さな体積の力のモーメントから応力テンソルが対称なことを示し、主軸と主応力を求められる],
  [ガウスの定理で面の力を体積あたりの力に直し、静止した流体の圧力が向きによらないことと、静水圧の式を導ける],
)

#prereq[#box[第1節]（流体の粒子）、#box[第13巻第7節]（2#sym.wj;階のテンソル、主軸）、#box[第15巻第4節]（ガウスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

流体や弾性体の粒子を動かす力には、重力のように体積全体にはたらく力と、まわりの物質が粒子の表面を押したり引いたりこすったりする力があります。

表面の力は、どの向きの面かによって、大きさも向きも変わります。この節では、この力を、面の向きと力の向きの2~つの向きをもつ「応力テンソル」で書きます。

応力テンソルは、流体の運動方程式（#box[第3節]）、粘性（#box[第7節]）、弾性体（#box[第11節]）のすべての土台になります。

#recall(src: [#box[第13巻第7節]、#box[第15巻第4節]])[
  - 2#sym.wj;階のテンソル（#box[第13巻第7節]）：座標軸を回してベクトルの成分が$bold(a)' = R bold(a)$と変わるとき、成分が$T' = R T R^upright(T)$と変わる、3#sym.wj;行3#sym.wj;列の量を2#sym.wj;階のテンソルと呼びました。慣性テンソルのように対称なら、たがいに直交する3~つの主軸で対角化できます。
  - ガウスの定理（#box[第15巻第4節]）：閉じた面$S$と、その中の領域$V$について、外向きの単位法線ベクトルを$hat(bold(n))$として
    $ integral.surf_S bold(A) dot hat(bold(n)) dif S = integral_V nabla dot bold(A) dif V $
    です。
]

#part[応力ベクトルと応力テンソル]

#step(1, [体積力と面の力])[
  流体の粒子にはたらく力のうち、重力は体積に比例し、単位体積あたり$rho bold(g)$です。このような力を体積力（body force）と呼びます。

  一方、粒子の表面の小さな面$dif S$には、外側の物質から、面積に比例する力$bold(t) dif S$がはたらきます。

  $bold(t)$（単位はPa）を応力ベクトル（stress vector）と呼びます。$bold(t)$は、面の外向きの法線$hat(bold(n))$によって変わります。

  たとえば静止した水の中では、どの面も外側から垂直に押され、$bold(t) = -p hat(bold(n))$（$p$は圧力）です。
]

#step(2, [小さな四面体のつり合い])[
  座標軸に垂直な3~つの面と、法線が$hat(bold(n)) = (n_x, n_y, n_z)$の斜めの面でできた、小さな四面体を考えます。斜めの面の面積を$dif S$とすると、$x$#sym.wj;軸に垂直な面の面積は、斜めの面をその面に映した$n_x dif S$で、$y$、$z$も同じです。

  $x$#sym.wj;軸に垂直な面にはたらく応力ベクトルの成分を、面の法線が$+x$の向きのとき$(sigma_(x x), sigma_(y x), sigma_(z x))$と書きます（$y$、$z$も同じ。図2.1）。

  四面体の$x$#sym.wj;軸に垂直な面は、外向きの法線が$-x$の向きなので、作用反作用で、逆向きの力$-(sigma_(x x), sigma_(y x), sigma_(z x)) n_x dif S$を受けます。

  四面体の運動方程式では、質量と体積力は体積に、つまり$(dif S)^(3 slash 2)$に比例するので、四面体を小さくした極限では、面の力だけがつり合います。
  $ bold(t) dif S - (sigma_(x x), sigma_(y x), sigma_(z x)) n_x dif S - (sigma_(x y), sigma_(y y), sigma_(z y)) n_y dif S - (sigma_(x z), sigma_(y z), sigma_(z z)) n_z dif S = bold(0) $
  したがって、どんな向きの面の応力ベクトルも、9~つの成分$sigma_(i j)$で決まります。
  $ t_i = sum_j sigma_(i j) n_j quad (i, j = x, y, z) $
]

#definition(title: [定義　応力テンソル])[
  座標を$x_x = x$、$x_y = y$、$x_z = z$とも書きます。法線が$x_j$の向きの面に、その外側からはたらく単位面積あたりの力の$x_i$#sym.wj;成分を$sigma_(i j)$とします。

  9~つの成分$sigma_(i j)$をまとめた量を、#strong[応力テンソル]（stress tensor）と呼びます。

  法線$hat(bold(n))$の面の応力ベクトルは$bold(t) = sigma hat(bold(n))$（$t_i = sum_j sigma_(i j) n_j$）です。$sigma_(x x)$のように同じ添字の成分を垂直応力（normal stress。正なら引っぱり）、ちがう添字の成分をせん断応力（shear stress）と呼びます。
]

#zu("2.1", fig21, [2~次元の小さな正方形にはたらく応力。赤は面に垂直な成分（垂直応力）、青は面に沿った成分（せん断応力）。右の面の$sigma_(y x)$と上の面の$sigma_(x y)$は等しい（ステップ3）。])

#step(3, [応力テンソルは対称])[
  図2.1の正方形（1辺$a$、奥行き1）の中心のまわりの力のモーメントを考えます。右と左の面のせん断の力$sigma_(y x) a$は、腕$a slash 2$で反時計まわりに、上と下の面の$sigma_(x y) a$は時計まわりにはたらくので、モーメントは$(sigma_(y x) - sigma_(x y)) a^2$です。

  正方形の慣性モーメントは$a^4$に比例するので、角加速度は$(sigma_(y x) - sigma_(x y)) slash a^2$に比例し、$a -> 0$で有限であるためには
  $ sigma_(x y) = sigma_(y x) $
  でなければなりません。ほかの組も同じで、応力テンソルは対称です（$sigma_(i j) = sigma_(j i)$）。独立な成分は6~つです。
]

#step(4, [テンソルとしての変わり方と主応力])[
  座標軸を回すと、$bold(t)$と$hat(bold(n))$はどちらもベクトルなので$bold(t)' = R bold(t)$、$hat(bold(n))' = R hat(bold(n))$です。$bold(t) = sigma hat(bold(n))$から$bold(t)' = R sigma R^upright(T) hat(bold(n))'$なので、新しい軸での成分は$sigma' = R sigma R^upright(T)$で、応力テンソルは2#sym.wj;階のテンソルです。

  対称な2#sym.wj;階のテンソルなので、慣性テンソルと同じく、たがいに直交する3~つの主軸があり、その軸で書くとせん断応力はすべて0になります。

  主軸に垂直な面には垂直応力だけがはたらき、その値（固有値）を主応力と呼びます。
]

#example("read-2",split:false,title: [引っぱった棒の斜めの断面])[
  断面積$A$の棒を、軸の向き（$x$）に力$F$で引っぱると、応力テンソルの成分は、$sigma_(x x) = sigma_0 = F slash A$のほかは0です。法線が軸と角$theta$をなす面では
  $ hat(bold(n)) = (cos theta, sin theta, 0), quad bold(t) = sigma hat(bold(n)) = (sigma_0 cos theta, 0, 0) $
  です。面に垂直な成分と、面に沿った成分の大きさは
  $ sigma_n = bold(t) dot hat(bold(n)) = sigma_0 cos^2 theta, quad tau = sigma_0 cos theta sin theta = sigma_0 / 2 sin 2 theta $
  で（図2.2）、せん断応力は$theta = 45 degree$でいちばん大きく、$sigma_0 slash 2$になります。金属の棒を引っぱると、軸から$45 degree$ほど傾いた面にそってずれが生じるのは、このためです。
]

#zu("2.2", fig22, [引っぱった棒を、法線が軸と$theta$をなす面で切る。切り口の力$bold(t)$は軸の向きで、面に垂直な成分$sigma_n$と面に沿った成分$tau$に分かれる。])

#part[体積あたりの力と静水圧]

#step(5, [面の力を体積あたりの力に直す])[
  流体の粒子（領域$V$、表面$S$）にはたらく面の力の合計の$x_i$#sym.wj;成分は、#h(1.2pt)$sum_j sigma_(i j) n_j$を表面で積分したものです。

  ベクトル$(sigma_(i x), sigma_(i y), sigma_(i z))$にガウスの定理を使うと
  $ integral.surf_S sum_j sigma_(i j) n_j dif S = integral_V sum_j (partial sigma_(i j)) / (partial x_j) dif V $
  です。したがって、面の力は、単位体積あたり$f_i = sum_j partial sigma_(i j) slash partial x_j$の力と同じはたらきをします。応力が一様なら、向かい合う面の力は打ち消し合って0です。応力の場所による差が、正味の力を生みます。
]

#step(6, [静止した流体の圧力])[
  静止した流体は、ずれる変形に逆らう力をもたず、せん断応力が0です。どの向きの面でもせん断応力が0なら、どの軸も主軸なので、3~つの主応力は等しくなければなりません。等しくないと、主軸から傾いた面にせん断応力が生じます。確認問題2.1の（3）で確かめます。その値を$-p$と書くと
  $ sigma_(i j) = -p delta_(i j) $
  です（$delta_(i j)$は、$i = j$なら1、ちがえば0）。静止した水の中で1点を選ぶと、そこを通る面がどの向きでも水圧は同じです。

  このとき$f_i = -partial p slash partial x_i$、つまり体積あたりの力は$-nabla p$です。
]

#step(7, [静水圧の式])[
  静止した流体では圧力による力と重力がつり合います。鉛直上向きを$z$にとると
  $ -nabla p + rho bold(g) = bold(0), quad (dif p) / (dif z) = -rho g $
  です。密度が一様な水なら、深さ$h$での圧力は$p = p_0 + rho g h$（$p_0$は水面の気圧）です。深さ10~mでは$rho g h = 1.00 times 10^3 times 9.81 times 10$~Pa $approx 9.8 times 10^4$~Paで、圧力は約2気圧になります。
]

#readeq[
  - #strong[意味]：$t_i = sum_j sigma_(i j) n_j$は、面の向き（$j$）を入れると力（$i$）が出てくる関係です。応力テンソルは、ベクトルをベクトルにうつす行列です。
  - #strong[符号]：$sigma_(x x) > 0$は引っぱり、$< 0$は押し縮めです。圧力は押す向きなので、$sigma = -p I$（$I$は単位行列）とマイナスがつきます。
  - #strong[単位]：応力は単位面積あたりの力でPa（#box[N/m²]）です。#h(1.2pt)$partial sigma_(i j) slash partial x_j$は#box[N/m³]で、体積あたりの力です。
]

#stuck[
  #qa(
    [四面体のつり合いで、質量と重力を無視してよいのはなぜですか。],
    [四面体の大きさを$L$とすると、面の力は$L^2$、質量や重力は$L^3$に比例します。$L -> 0$では、$L^3$の項は$L^2$の項にくらべていくらでも小さくなるので、面の力だけがつり合わなければなりません。],
  )
  #qa(
    [$sigma_(x y)$と$sigma_(y x)$は、どちらの添字が面で、どちらが力ですか。],
    [この巻では、2~つめの添字が面の法線の向き、1~つめの添字が力の向きです。応力テンソルは対称なので、どちらで読んでも値は同じですが、四面体の議論ではこの約束を使っています。],
  )
]

#misread[
  「圧力は下向きの力なので、ベクトルである」は誤りです。静止した流体の圧力は、どの向きの面にも、その面に垂直に押す力を生む1~つの数（スカラー）です。

  向きをもつのは、面の向きが決まってはじめて決まる力$-p hat(bold(n))$のほうです。
]

#summary[面の力は応力テンソルで$bold(t) = sigma hat(bold(n))$と書け、$sigma$は対称で、主軸ではせん断応力が0です。\ 体積あたりの力は$sum_j partial sigma_(i j) slash partial x_j$で、静止した流体では$-nabla p$です。]

#exercise("E2-0", [仕切り板を押す水],kind:[例題])[
幅1.0~mの鉛直な板で水槽を仕切ります。左右の水深を3.0~mと2.0~mから、4.0~mと3.0~mに変えました。

静止した水が板を押す左右の力の差は何倍になりますか。両側の水面は同じ気圧にさらされています。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  平面の中の応力が、$sigma_(x x) = 30$~MPa、$sigma_(y y) = 10$~MPa、$sigma_(x y) = sigma_(y x) = 10$~MPaです（ほかの成分は0）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　法線が$hat(bold(n)) = (1, 1, 0) slash sqrt(2)$の面の応力ベクトルを求め、その面に垂直な成分と、面に沿った成分の大きさを求めなさい。],
    [(2)　主応力と、主軸が$x$#sym.wj;軸となす角を求めなさい。],
    [(3)　平面の中の2~つの主応力が$sigma_1 > sigma_2$のとき、主軸から$45 degree$傾いた面のせん断応力の大きさが$(sigma_1 - sigma_2) slash 2$になることを示しなさい。],
    [(4)　図2.1の正方形（1辺$a$、密度$rho$、奥行き1）で$sigma_(x y) != sigma_(y x)$なら、角加速度が$a -> 0$でどうなるかを、力のモーメントと慣性モーメント$rho a^4 slash 6$から示しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  棒を軸に沿って引き、$sigma_0 = 100$~MPaの引張応力を加えます。切り口の法線と軸のなす角を$theta$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$theta = 30 degree$と$60 degree$の面の$sigma_n$と$tau$を求めなさい。],
    [(2)　$theta = 30 degree$と$theta = 120 degree$（たがいに垂直な面）の$tau$の大きさをくらべなさい。],
    [(3)　直径10~mmの鋼の棒で$sigma_0 = 100$~MPaにするには、何Nの力で引けばよいですか。],
  )
]

#exercise("s2.3", [2.3])[
  静止した水（密度$1.00 times 10^3 "kg/m³"$、$g = 9.81 "m/s²"$）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　深さ4.0~mの水の底の圧力を求めなさい（水面の気圧$1.013 times 10^5$~Pa）。],
    [(2)　深さ$H$の水をせき止める幅$W$の鉛直な壁が、水から受ける力（気圧の分は除く）は$rho g W H^2 slash 2$であることを示し、$H = 4.0$~m、$W = 1.0$~mの値を求めなさい。],
    [(3)　水の中の物体（体積$V$）の表面にはたらく圧力の力の合計$-integral.surf_S p hat(bold(n)) dif S$を、ガウスの定理を各成分に使って求め、浮力が$rho g V$で上向きになることを示しなさい。],
  )
]

#deepdive[
  主応力の値と向きは、平面の中なら、中心$(sigma_1 + sigma_2) slash 2$、半径$(sigma_1 - sigma_2) slash 2$の円（モールの応力円）で図に表せ、どの向きの面の垂直応力とせん断応力も、円の上の点として読めます。

  金属がいつ降伏するかの目安には、いちばん大きいせん断応力$(sigma_"max" - sigma_"min") slash 2$が、材料ごとの値をこえることを使う考え（トレスカの条件）などがあります。

  動いている流体では、圧力のほかに、速度の勾配に比例するせん断応力（粘性の応力）が加わり、#box[第7節]でナビエ-ストークス方程式になります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([応力テンソルで、どんな向きの面にはたらく力も求められる], [ステップ1・2、定義（応力テンソル）、図2.1、#study-ref("read-2")[解説例「引っぱった棒の斜めの断面」]、図2.2、確認問題2.1（1）・2.2]),
  ([応力テンソルが対称なことを示し、主軸と主応力を求められる], [ステップ3・4、手が止まりやすいところ、確認問題2.1（2）〜（4）]),
  ([面の力を体積あたりの力に直し、静止した流体の圧力と静水圧の式を導ける], [ステップ5〜7、式を読む、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　完全流体の運動方程式])[
  体積あたりの力がわかったので、流体の粒子の運動方程式が書けます。粘りけのない流体では、圧力の勾配と重力が加速度を決めます。
]
]
