#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：点 P から点 Q へ、2つの道でベクトルを平行移動する（模式図）。道1（青）は先に x^k の向きに ε、
// 道2（橙）は先に x^l の向きに η。Q に着いたベクトル V1（青）と V2（橙）は、少しだけ向きが違う。
// 差は −R^i_jkl V^j ε η。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = (0, 0)
  let A = (3.4, 0.35)
  let C = (0.45, 2.1)
  let Q = (3.75, 2.5)
  line(P, A, Q, C, close: true, fill: c.blue-l, stroke: none)
  let seg(p1, p2, col) = {
    let m = ((p1.at(0) + p2.at(0)) / 2, (p1.at(1) + p2.at(1)) / 2)
    line(p1, p2, stroke: 1.3pt + col)
    line(p1, (m.at(0) + 0.06 * (p2.at(0) - p1.at(0)), m.at(1) + 0.06 * (p2.at(1) - p1.at(1))), stroke: 1.3pt + col, mark: (end: "stealth", fill: col, scale: 0.55))
  }
  seg(P, A, c.blue)
  seg(A, Q, c.blue)
  seg(P, C, c.orange)
  seg(C, Q, c.orange)
  for pt in (P, A, C, Q) { circle(pt, radius: 0.05, fill: c.ink, stroke: none) }
  content((P.at(0) - 0.08, P.at(1) - 0.08), anchor: "north-east", lab(size: 8pt)[P])
  content((Q.at(0) + 0.1, Q.at(1) - 0.05), anchor: "north-west", lab(size: 8pt)[Q])
  content((1.9, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.blue)[道1：先に$x^k$の向きに$epsilon$])
  content((0.12, 1.55), anchor: "east", lab(size: 7.5pt, fill: c.orange)[道2：先に$x^l$の向きに$eta$])
  // P のベクトル（緑）と、Q に着いたベクトル
  let L = 0.85
  let v0 = 62deg
  line(P, (P.at(0) + L * calc.cos(v0), P.at(1) + L * calc.sin(v0)), stroke: 1.4pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((P.at(0) + L * calc.cos(v0) + 0.06, P.at(1) + L * calc.sin(v0)), anchor: "west", lab(size: 7.5pt, fill: c.green)[$V$])
  let v1 = 74deg
  let v2 = 44deg
  let T1 = (Q.at(0) + L * calc.cos(v1), Q.at(1) + L * calc.sin(v1))
  let T2 = (Q.at(0) + L * calc.cos(v2), Q.at(1) + L * calc.sin(v2))
  line(Q, T1, stroke: 1.4pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line(Q, T2, stroke: 1.4pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line(T2, T1, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((T1.at(0) - 0.15, T1.at(1)), anchor: "east", lab(size: 7.5pt, fill: c.blue)[$V_1$])
  content((T2.at(0) + 0.1, T2.at(1)), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$V_2$])
  content((T2.at(0) + 0.3, T1.at(1) + 0.2), anchor: "west", lab(size: 7.5pt, fill: c.red)[差$V_1 - V_2$])
  line((T2.at(0) + 0.27, T1.at(1) + 0.18), ((T1.at(0) + T2.at(0)) / 2 + 0.03, (T1.at(1) + T2.at(1)) / 2 + 0.03), stroke: 0.4pt + c.red)
})

// 図7.2：3つの角が直角の球面三角形 N（北極）、A（赤道、経度 225°）、B（赤道、経度 315°）。正射影で、北極が手前に来るように 52° 傾けて、上から見下ろす。
// はじめ N で A の向き（緑）のベクトルを、N → A → B → N と平行移動すると、北極に戻ったベクトル（橙）は B の向きを向き、90° 回っている。
// 途中のベクトル（緑）：経線の上では経線に沿った向き、赤道の上では南向き。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.75
  let tilt = 52deg
  let proj(t, p) = {
    let X = a * calc.sin(t) * calc.cos(p)
    let Y = a * calc.sin(t) * calc.sin(p)
    let Z = a * calc.cos(t)
    (X, Y * calc.sin(tilt) + Z * calc.cos(tilt), Y * calc.cos(tilt) - Z * calc.sin(tilt))
  }
  let pt(t, p) = { let q = proj(t, p); (q.at(0), q.at(1)) }
  let pv(v) = (v.at(0), v.at(1) * calc.sin(tilt) + v.at(2) * calc.cos(tilt))
  circle((0, 0), radius: a, stroke: 0.8pt + c.ink)
  // 赤道：手前は実線、奥は破線
  let eq = range(0, 73).map(k => proj(90deg, k * 5deg))
  for k in range(0, 72) {
    let p1 = eq.at(k)
    let p2 = eq.at(k + 1)
    if p1.at(2) <= 0.001 and p2.at(2) <= 0.001 {
      line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: 0.5pt + c.sub)
    } else {
      line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: (paint: c.line, thickness: 0.4pt, dash: "dashed"))
    }
  }
  let pA = 225deg
  let pB = 315deg
  let tri = ()
  for k in range(0, 19) { tri.push(pt(k * 5deg, pA)) }
  for k in range(1, 19) { tri.push(pt(90deg, pA + k * 5deg)) }
  for k in range(1, 18) { tri.push(pt(90deg - k * 5deg, pB)) }
  line(..tri, close: true, fill: c.blue.transparentize(82%), stroke: 1.2pt + c.blue)
  let eth(t, p) = (calc.cos(t) * calc.cos(p), calc.cos(t) * calc.sin(p), -calc.sin(t))
  let L = 0.6
  let arr(t, p, v, col, dash: none) = {
    let s = pt(t, p)
    let d = pv(v)
    line(s, (s.at(0) + L * d.at(0), s.at(1) + L * d.at(1)), stroke: (paint: col, thickness: 1.3pt, dash: dash), mark: (end: "stealth", fill: col, scale: 0.45, stroke: (paint: col, thickness: 1.3pt, dash: none)))
  }
  arr(45deg, pA, eth(45deg, pA), c.green)
  arr(90deg, pA, eth(90deg, pA), c.green)
  arr(90deg, 270deg, eth(90deg, 270deg), c.green)
  arr(90deg, pB, eth(90deg, pB), c.green)
  arr(45deg, pB, eth(45deg, pB), c.green)
  let L = 0.8
  arr(0deg, pA, eth(0deg, pA), c.green)
  arr(0deg, pB, eth(0deg, pB), c.orange, dash: "dashed")
  // 北極での 90° の角（地面の上の円弧を射影）
  let arcpts = range(0, 19).map(k => {
    let p = pA + k * 5deg
    pv((0.32 * calc.cos(p), 0.32 * calc.sin(p), 0))
  })
  let N = pt(0deg, 0deg)
  line(..arcpts.map(q => (N.at(0) + q.at(0), N.at(1) + q.at(1))), stroke: 0.6pt + c.red)
  content((N.at(0), N.at(1) - 0.36), anchor: "north", lab(size: 7.5pt, fill: c.red)[$90 degree$])
  circle(N, radius: 0.05, fill: c.ink, stroke: none)
  content((N.at(0), N.at(1) + 0.12), anchor: "south", box(fill: white, inset: (x: 1.5pt, y: 1pt), lab(size: 8pt)[N（北極）]))
  let Ap = pt(90deg, pA)
  let Bp = pt(90deg, pB)
  content((Ap.at(0) + 0.14, Ap.at(1) + 0.08), anchor: "south-west", lab(size: 8pt)[A])
  content((Bp.at(0) - 0.14, Bp.at(1) + 0.08), anchor: "south-east", lab(size: 8pt)[B])
  content((a + 0.2, 0.75), anchor: "west", lab(size: 7.5pt, fill: c.green)[はじめのベクトルと途中])
  content((a + 0.2, 0.35), anchor: "west", lab(size: 7.5pt, fill: c.orange)[1周して戻ったベクトル（破線）])
})

#opener(no: 7, title: [曲率], subtitle: [1~周して戻ると、ベクトルが回る])

#goals(time: [90〜110~分],
  [小さな四角を1~周する平行移動のずれから、#strong[リーマン曲率テンソル]を導ける],
  [共変微分の順番を入れかえた差が、リーマン曲率テンソルで表されることを示せる],
  [球面と平面で曲率テンソルを計算し、2~次元の面の#strong[ガウス曲率]を求められる],
)

#prereq[#box[第3節]（曲がりの大きさ）、#box[第4節]（共変微分、球面のクリストッフェル記号）、#box[第6節]（平行移動、測地線）、#box[第2巻]#sym.wj;#box[第4節]（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第6節]で、球面の緯線に沿ってベクトルを1~周平行移動すると、もとの向きに戻らないことを見ました。

回る角は、緯線が囲む面積に$1 slash a^2$をかけたものでした。平面では、どんな道を回っても、ベクトルはもとに戻ります。

1~周したときのずれは、面の中に住む人が、その面の曲がりを測る方法です。この節では、小さな閉じた道を1~周したときのずれを、クリストッフェル記号だけで書き表し、曲がりを表すテンソルを作ります。

#recall(src: [#box[第2巻]#sym.wj;#box[第4節]、#box[第3・4・6節]])[
  - テイラー展開（#box[第2巻]#sym.wj;#box[第4節]）：$f(x + epsilon) = f(x) + epsilon f'(x) + (epsilon^2 slash 2) f''(x) + dots.c$です。
  - 平行移動（#box[第6節]）：曲線$x^i (s)$に沿って、$upright(d) V^i slash upright(d) s = -Gamma^i_(k j) (upright(d) x^k slash upright(d) s) V^j$を満たすように運びます。2~つのベクトルのなす角は変わりません。緯線を東へ1~周すると、ベクトルは外から見て反時計回りに、北極側の面積$times 1 slash a^2$だけ回ります（東西南北に対しては時計回りに$2 pi cos theta_0$）。
  - 測地線（#box[第6節]）：接ベクトルを平行移動する曲線で、球面では大円です。
  - 共変微分（#box[第4節]）：$nabla_j V^i = partial_j V^i + Gamma^i_(j m) V^m$で、テンソルには上の添字ごとに$+Gamma$の項、下の添字ごとに$-Gamma$の項を足します。スカラーでは$nabla_j f = partial_j f$、計量では$nabla_k g_(i j) = 0$です。$Gamma^i_(k j) = Gamma^i_(j k)$です。
  - 球面（#box[第4節]）：$Gamma^theta_(phi phi) = -sin theta cos theta$、$Gamma^phi_(theta phi) = Gamma^phi_(phi theta) = cos theta slash sin theta$、ほかは0です。
  - 曲がりの大きさ（#box[第3節]）：$lim_(rho -> 0) (3 slash pi)(2 pi rho - C) slash rho^3$（$C$は面に沿った半径$rho$の円の周）で、球面では$1 slash a^2$、平面と円柱では0です。
]

#part[小さな四角を1~周する]

#step(1, [座標線に沿って運ぶ])[
  座標$x^k$だけを$epsilon$増やす短い道で、ベクトルを平行移動します。$s = x^k$にとると、$upright(d) x^m slash upright(d) s$は$m = k$で1、ほかで0です。

  $i$#sym.wj;行$j$#sym.wj;列の成分が$Gamma^i_(k j)$の行列を$Gamma_k$と書き、$V^i$を縦に並べたものを$V$とすると、平行移動の方程式は
  $ (dif V) / (dif x^k) = -Gamma_k V $
  です。$Gamma_k$も場所によるので、もう1回微分すると$upright(d)^2 V slash upright(d) (x^k)^2 = -(partial_k Gamma_k) V + Gamma_k Gamma_k V$です。テイラー展開で、道の終わりのベクトルは
  $ V(x^k + epsilon) = (1 - epsilon Gamma_k + epsilon^2 / 2 (-partial_k Gamma_k + Gamma_k Gamma_k)) V + dots.c $
  です（右辺の$Gamma_k$と$V$は出発点の値で、$1$は単位行列）。
]

#step(2, [2~つの道で同じ点へ運ぶ])[
  点Pから、$x^k$の向きに$epsilon$、$x^l$の向きに$eta$だけ進んだ点Qへ、2~つの道でベクトルを運びます（図7.1）。

  道1は、先に$x^k$の向きに進み、次に$x^l$の向きに進みます。2~つめの区間の出発点では$x^k$が$epsilon$ずれているので、行列は$Gamma_l + epsilon partial_k Gamma_l$です。ステップ1を2~回使うと
  $ V_1 = (1 - eta (Gamma_l + epsilon partial_k Gamma_l))(1 - epsilon Gamma_k) V = (1 - epsilon Gamma_k - eta Gamma_l + epsilon eta (-partial_k Gamma_l + Gamma_l Gamma_k)) V $
  です（$epsilon^2$、$eta^2$の項と、もっと小さい項は書いていません）。道2は、先に$x^l$の向きに進むので、$k$と$l$、$epsilon$と$eta$を入れかえて
  $ V_2 = (1 - eta Gamma_l - epsilon Gamma_k + epsilon eta (-partial_l Gamma_k + Gamma_k Gamma_l)) V $
  です。$epsilon^2$の項は、道1ではPで、道2では$eta$ずれた点で計算したものですが、違いは$epsilon^2 eta$の大きさで、無視できます（$eta^2$の項も同じ）。差をとると、1~次の項は消えて
  $ V_1 - V_2 = -epsilon eta (partial_k Gamma_l - partial_l Gamma_k + Gamma_k Gamma_l - Gamma_l Gamma_k) V $
  が残ります。道1でQへ運び、道2を逆にたどってPへ戻ると、四角を1~周したことになります。

  逆にたどると$V_2$はもとの$V$に戻るので、1~周の変化は$V_1 - V_2$です（差は$epsilon eta$の大きさなので、戻るあいだの変化は、もっと小さい項になります）。

  行列の積の成分は$(Gamma_k Gamma_l)^i""_j = Gamma^i_(k m) Gamma^m_(l j)$です。
]

#zu("7.1", fig71, [点Pから点Qへ、2~つの道でベクトル$V$を平行移動する。道1（青）と道2（橙）で着いたベクトルは、少しだけ違う。道1で行き、道2を逆にたどって戻ると、四角を1~周して、ベクトルはこの差だけ変わる。])

#definition(title: [定義　リーマン曲率テンソル])[
  $ R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j) $
  を、#strong[リーマン曲率テンソル]（Riemann curvature tensor）と呼びます。

  $x^k$の向きに$epsilon$、$x^l$の向きに$eta$の小さな四角を、$x^k$の向きから1~周すると、平行移動したベクトルは$delta V^i = -R^i""_(j k l) V^j epsilon eta$だけ変わります。
]

#part[共変微分の順番を入れかえる]

#step(3, [2~回の共変微分の差])[
  ベクトルの場$V^i$を2~回共変微分します。#h(1.2pt)$nabla_l V^i$は$(1, 1)$#sym.wj;型のテンソルなので、もう1回の共変微分では、上の添字$i$に$+Gamma$、下の添字$l$に$-Gamma$の項がつきます。
  $ nabla_k nabla_l V^i = partial_k (partial_l V^i + Gamma^i_(l j) V^j) + Gamma^i_(k m) (partial_l V^m + Gamma^m_(l j) V^j) - Gamma^m_(k l) nabla_m V^i $
  第1~項を積の微分で開くと
  $ nabla_k nabla_l V^i = partial_k partial_l V^i + (partial_k Gamma^i_(l j)) V^j + Gamma^i_(l j) partial_k V^j + Gamma^i_(k m) partial_l V^m + Gamma^i_(k m) Gamma^m_(l j) V^j - Gamma^m_(k l) nabla_m V^i $
  です。$k$と$l$を入れかえたものを引きます。#h(1.2pt)$partial_k partial_l V^i$は入れかえても同じなので消えます。3~つめと4~つめの項の和も、入れかえると$Gamma^i_(k j) partial_l V^j + Gamma^i_(l m) partial_k V^m$で、和の文字$j$と$m$の名前を取りかえれば同じなので消えます。

  最後の項も$Gamma^m_(k l) = Gamma^m_(l k)$なので消えます。残るのは2~つめと5~つめの項で、定義の式そのものです。
]

#theorem(title: [定理　共変微分の順番と曲率])[
  どんなベクトルの場$V^i$についても
  $ nabla_k nabla_l V^i - nabla_l nabla_k V^i = R^i""_(j k l) V^j $
  が成り立ちます。リーマン曲率テンソルは$(1, 3)$#sym.wj;型のテンソルです。
]

#readeq[
  - #strong[テンソルになる]：クリストッフェル記号はテンソルではありませんが、$R^i""_(j k l)$はテンソルです。左辺はテンソルの差で、どんな$V^i$でも成り立つからです。
  - #strong[平らなら0]：平面を直交座標で書くと$Gamma$はすべて0なので、$R^i""_(j k l)$もすべて0です。テンソルなので、極座標でも、どの座標でも0です。逆に、$R$が0でない面では、どう座標を選んでも、すべての点で同時に$Gamma$を0にはできません。
  - #strong[添字の役割]：$k$、$l$は四角の2~つの向きで、入れかえると符号が変わります（1~周の向きが逆になる）。$j$は運ぶベクトル、$i$は変化の成分です。
]

#part[2~次元の面の曲率]

#step(4, [球面で計算する])[
  球面で、定義の$i = theta$、$j = phi$、$k = theta$、$l = phi$とおきます。
  $ R^theta""_(phi theta phi) = partial_theta Gamma^theta_(phi phi) - partial_phi Gamma^theta_(theta phi) + Gamma^theta_(theta m) Gamma^m_(phi phi) - Gamma^theta_(phi m) Gamma^m_(theta phi) $
  第1~項は$partial_theta (-sin theta cos theta) = sin^2 theta - cos^2 theta$です。$Gamma^theta_(theta theta) = Gamma^theta_(theta phi) = 0$なので、第2・3~項は0です。第4~項は$m = phi$だけが残り、$Gamma^theta_(phi phi) Gamma^phi_(phi theta) = -sin theta cos theta times cos theta slash sin theta = -cos^2 theta$です。合わせて
  $ R^theta""_(phi theta phi) = sin^2 theta - cos^2 theta + cos^2 theta = sin^2 theta $
  です。東向きのベクトル（$V^theta = 0$）で、$theta$、$phi$の順に四角を回ると、$delta V^theta = -sin^2 theta V^phi epsilon eta$です。長さのある成分（南向き$a V^theta$、東向き$w = a sin theta V^phi$）で書くと、南向きの成分が$-sin theta thin w thin epsilon eta$だけ増え、つまり北向きの成分ができます。

  ベクトルは東から北へ、角$sin theta thin epsilon eta$だけ回ります。四角の面積は$a epsilon times a sin theta thin eta$なので、回る角は面積$times 1 slash a^2$です。

  四角は南、東、北、西の順に、外から見て反時計回りに回り、ベクトルも反時計回りに回ります。#box[第6節]の緯線と同じ関係です。
]

#step(5, [2~次元では、成分は1~つ])[
  下の添字にそろえた$R_(i j k l) = g_(i m) R^m""_(j k l)$を考えます。後ろの2~つ$k$、$l$を入れかえると、定義から符号が変わります。

  前の2~つ$i$、$j$を入れかえても符号が変わります。スカラー$f = g_(i j) U^i U^j$（$U^i$は好きなベクトルの場）で確かめます。

  スカラーでは$nabla_k nabla_l f = partial_k partial_l f - Gamma^m_(k l) partial_m f$は$k$、$l$について対称なので、順番を入れかえた差は0です。一方、積の微分では、#h(1.2pt)$nabla_k A nabla_l B$のような交差した項は入れかえても同じなので差で消え、#h(1.2pt)$nabla g = 0$なので$g$はそのまま通ります。定理から
  $ 0 = g_(i j) (R^i""_(m k l) U^m) U^j + g_(i j) U^i (R^j""_(m k l) U^m) = 2 R_(j m k l) U^j U^m $
  です。どんな$U$でも0なので、$R_(j m k l)$は、$j$と$m$を入れかえると符号が変わります。2~次元（添字は1と2）では、$i != j$、$k != l$でなければ0なので、0でない成分は$R_(1 2 1 2) = -R_(2 1 1 2) = -R_(1 2 2 1) = R_(2 1 2 1)$だけです。
]

#definition(title: [定義　ガウス曲率])[
  2~次元の面で、$g = g_(1 1) g_(2 2) - g_(1 2)^2$として
  $ K = R_(1 2 1 2) / g $
  を、#strong[ガウス曲率]（Gaussian curvature）と呼びます。座標を取りかえると、$g$は$1 slash J^2$~倍になります（#box[第5節]。$J = det(partial x'^i slash partial x^j)$）。

  $R_(1 2 1 2)$も、反対称な組$(1, 2)$ごとに、2~つの$partial x slash partial x'$の積の和が行列式$det(partial x slash partial x') = 1 slash J$になるので、$1 slash J^2$~倍です。$K$は座標によらないスカラーです。

  面積$S$を囲む小さな閉じた曲線に沿ってベクトルを1周運ぶと、進んだ向きを正として角$K S$だけ回ります（$K < 0$なら逆向き）。
]

#readeq[
  - #strong[球面]：$R_(theta phi theta phi) = g_(theta theta) R^theta""_(phi theta phi) = a^2 sin^2 theta$、$g = a^4 sin^2 theta$なので$K = 1 slash a^2$です。#box[第3節]で円周の長さから求めた曲がりの大きさと同じです。
  - #strong[回る角]：点Pで$g_(i j) = delta_(i j)$になるように座標を1~次式で取りかえると、四角の面積は$epsilon eta$で、定義（リーマン曲率テンソル）から$delta V^1 = -K V^2 epsilon eta$、$delta V^2 = K V^1 epsilon eta$です。これは角$K epsilon eta$の回転です。
  - #strong[大きな領域]：小さな四角に分けると、となりあう四角の共通の辺は逆向きに2~回通ります。2~次元の回転の角は足し合わせられるので、ふちを1~周して回る角は、$K$を面積で積分したものです。
]

#example("read-7",split:false,title: [3~つの角が直角の三角形])[
  球面の北極Nから経線に沿って赤道の点Aへ、赤道に沿って経度$90 degree$先の点Bへ、経線に沿ってNへ戻る三角形を考えます（図7.2）。

  3~つの辺はどれも大円で、測地線です。NでAの向きを向いたベクトルを運ぶと、NからAへは進む向きのまま、AからBへは赤道に垂直な南向きのまま、BからNへは進む向きと逆向きのまま運ばれます（測地線に沿った平行移動では、進む向きとの角が変わらないからです）。

  Nに戻ると、ベクトルはBの向きを向いていて、$90 degree$~回っています。三角形の面積は球面の$1 slash 8$の$pi a^2 slash 2$なので、$K times$面積$= pi slash 2$で、たしかに$90 degree$です。

  平面の三角形の角の和は$180 degree$ですが、この三角形は$270 degree$で、余りの$90 degree$が回る角と一致します。
]

#zu("7.2", fig72, [3~つの角が直角の球面の三角形NAB（青）。NでAの向きのベクトル（緑）を、N→A→B→Nと平行移動すると、戻ったベクトル（橙の破線）は$90 degree$~回っている。三角形の面積$pi a^2 slash 2$に$K = 1 slash a^2$をかけた角。])

#stuck[
  #qa(
    [クリストッフェル記号はテンソルではないのに、そこから作った$R$がテンソルなのはなぜですか。],
    [$Gamma$の、座標の取りかえで余分に出る項が、定義の組み合わせでは打ち消し合います。直接確かめるのは長い計算なので、ステップ3を使います。左辺は$(1, 2)$#sym.wj;型のテンソルとして変わり、右辺の$V^j$は$V^j = (partial x^j slash partial x'^n) V'^n$と変わります。両辺がどんな$V'^n$でも等しいことから、係数の$R^i""_(j k l)$は、下の添字$j$にも$partial x^j slash partial x'^n$がかかる$(1, 3)$#sym.wj;型のテンソルとして変わります。],
  )
]

#misread[
  「曲率テンソルが0でないのは、面が外から見て曲がっているときだ」は誤りです。円柱は外から見ると曲がっていますが、計量は平面と同じで、$R$はすべて0です（確認問題7.1(3)）。

  曲率テンソルは、面の中に住む人が、平行移動や円周の長さで測れる曲がりだけを表します。
]

#summary[小さな四角を1~周する平行移動のずれが、リーマン曲率テンソルです。\ 2~次元の成分は1~つで、ガウス曲率が、1~周で回る角を面積あたりで表します。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  曲率テンソルの性質と、平らな面を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定義から、$R^i""_(j l k) = -R^i""_(j k l)$を確かめなさい。また、この式が、座標線に沿う小さな四角で、先に進む向きを$x^k$から$x^l$に変えて1周したときの変化と合うことを説明しなさい。],
    [(2)　平面の極座標（$Gamma^r_(phi phi) = -r$、$Gamma^phi_(r phi) = Gamma^phi_(phi r) = 1 slash r$、ほかは0）で、$R^r""_(phi r phi)$を計算し、0になることを確かめなさい。],
    [(3)　円柱$dif s^2 = b^2 dif phi^2 + dif z^2$のリーマン曲率テンソルがすべて0になることを示し、この結果と小さな円の周の長さとの関係を、円柱を切り開いて説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  半径$a$の球面で、北極からの角を$theta$、経度を$phi$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R^phi""_(theta phi theta)$を計算して1になることを示し、$R_(phi theta phi theta) = R_(theta phi theta phi) = a^2 sin^2 theta$を確かめなさい。],
    [(2)　曲率テンソルの反対称性を使って、$R_(theta phi phi theta)$と$R_(phi theta theta phi)$を求めなさい。],
    [(3)　地球を半径6371~kmの球とし、1辺が約100~kmの小さな正方形を1~周すると、ベクトルが回る角は何秒角ですか。],
    [(4)　ベクトルの場$V^theta = 0$、$V^phi = 1$で$nabla_theta nabla_phi V^theta - nabla_phi nabla_theta V^theta$を計算し、結果が$R^theta""_(phi theta phi) V^phi$に等しいことを確かめなさい。],
  )
]

#exercise("s7.3", [7.3])[
  曲率が負の面を調べます。上半平面（$y > 0$）に、計量$dif s^2 = (dif x^2 + dif y^2) slash y^2$を入れます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　0でないクリストッフェル記号が$Gamma^x_(x y) = Gamma^x_(y x) = -1 slash y$、$Gamma^y_(x x) = 1 slash y$、$Gamma^y_(y y) = -1 slash y$になることを、計量から確かめなさい。],
    [(2)　$R^x""_(y x y)$を計算し、$K = -1$を示しなさい。],
    [(3)　この面で小さな閉じた曲線を反時計回りに1~周すると、ベクトルはどちら向きに回りますか。球面とくらべなさい。],
  )
]

#deepdive[
  $n$~次元の曲率テンソルの独立な成分は$n^2 (n^2 - 1) slash 12$~個（2~次元で1、3~次元で6、4~次元で20）です。前の2~つの添字と後ろの2~つの添字を入れかえても同じ（$R_(i j k l) = R_(k l i j)$）ことなど、ほかの性質は#box[第8節]で導きます。

  三角形の角の和と曲率の関係は、ガウス-ボネの定理として曲面全体に広げられます（このシリーズでは扱いません）。

  時空の曲がりと物質の関係は、#box[第49巻]#sym.wj;#box[第2節]「アインシュタイン方程式」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([小さな四角を1~周する平行移動から、リーマン曲率テンソルを導ける], [ステップ1・2、図7.1、定義（リーマン曲率テンソル）、確認問題7.1(1)]),
  ([共変微分の順番を入れかえた差が、曲率テンソルになることを示せる], [ステップ3、定理（共変微分の順番と曲率）、式を読む（ステップ3のあと）、手が止まりやすいところ、確認問題7.2(4)]),
  ([球面・平面・上半平面で曲率を計算し、ガウス曲率を求められる], [ステップ4・5、定義（ガウス曲率）、式を読む（定義のあと）、#study-ref("read-7")[解説例「3~つの角が直角の三角形」]、図7.2、よくある誤解、確認問題7.1(2)(3)・7.2(1)〜(3)・7.3]),
)

#nextsec([第8節　リッチテンソル])[
  リーマン曲率テンソルの添字を縮約して、リッチテンソルとスカラー曲率を作ります。曲率テンソルの対称性と、共変微分についての恒等式（ビアンキの恒等式）を、各点で平らに見える座標を使って導きます。
]
]
