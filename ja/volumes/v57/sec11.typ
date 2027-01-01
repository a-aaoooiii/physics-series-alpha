#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図11.1：メキシコの帽子の形のポテンシャル。(a) φ₂ = 0 の断面 V = (λ/4)(φ₁² − v²)² − λv⁴/4（v = 1、縦は λv⁴/4 を単位）。
// (b) 上から見た谷の底（半径 v の円）。h は谷を横切る向き、χ は谷にそう向き。
#let fig111 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 0.85
  let V(x) = (x * x - 1) * (x * x - 1) - 1
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a) 断面
  line((-1.75 * sx, 0), (1.85 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.35 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.87 * sx, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$phi_1$])
  content((0, 1.38 * sy), anchor: "south", lab(size: 7pt, fill: c.sub)[$V$])
  let pts = range(0, 121).map(i => { let x = -1.53 + 3.06 * i / 120; (x * sx, V(x) * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  for x in (-1, 1) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
  }
  content((-1 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-v$])
  content((1 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$v$])
  circle((1 * sx, -1 * sy + 0.11), radius: 0.11, fill: c.orange, stroke: none)
  // h の向き（谷を横切る）
  line((0.78 * sx, V(0.78) * sy + 0.22), (1.22 * sx, V(1.22) * sy + 0.22), stroke: (paint: c.purple, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.purple, scale: 0.4))
  content((1 * sx, -1 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.purple)[$h$：曲がっている])
  content((0.1, 0.42), anchor: "south-west", lab(size: 8pt, fill: c.ink)[頂上（$phi = 0$）])
  content((0, -1.9 * sy), lab(size: 7pt, fill: c.ink)[(a) $phi_2 = 0$の断面])
  // (b) 上から見た谷の底
  let cx = 5.6
  let r = 1.0
  line((cx - 1.45, 0), (cx + 1.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((cx, -1.25), (cx, 1.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((cx + 1.57, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$phi_1$])
  content((cx, 1.33), anchor: "south", lab(size: 7pt, fill: c.sub)[$phi_2$])
  circle((cx, 0), radius: r, stroke: (paint: c.blue, thickness: 1.0pt))
  circle((cx + r, 0), radius: 0.11, fill: c.orange, stroke: none)
  arc((cx + r * calc.cos(12deg), r * calc.sin(12deg)), start: 12deg, stop: 58deg, radius: r + 0.0, stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((cx + 0.72, 0.95), anchor: "south-west", lab(size: 8pt, fill: c.green)[$chi$：平ら])
  content((cx - 0.76, -0.8), anchor: "north-east", lab(size: 8pt, fill: c.blue)[谷の底])
  content((cx, -1.9 * sy), lab(size: 7pt, fill: c.ink)[(b) 上から見た谷の底（半径$v$）])
})

// 図11.2：ヒッグス場との結合 y = √2 m / v（v = 246.2~GeV）と、フェルミ粒子の質量（両対数）。
#let fig112 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.5
  let X(m) = (calc.log(m, base: 10) + 4) * sx
  let Y(y) = (calc.log(y, base: 10) + 6.5) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(2000) + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(20) + 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(2000) + 0.25, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$m$（GeV）])
  content((0, Y(20) + 0.15), anchor: "south", lab(size: 7pt, fill: c.sub)[$y$])
  for (m, s) in ((0.001, [$10^(-3)$]), (0.1, [$10^(-1)$]), (10, [10]), (1000, [$10^3$])) {
    line((X(m), -0.05), (X(m), 0.05), stroke: st)
    content((X(m), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  for (y, s) in ((1e-6, [$10^(-6)$]), (1e-4, [$10^(-4)$]), (1e-2, [$10^(-2)$]), (1, [1])) {
    line((-0.05, Y(y)), (0.05, Y(y)), stroke: st)
    content((-0.1, Y(y)), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  let k = 1.41421 / 246.2
  line((X(0.0001), Y(0.0001 * k)), (X(1500), Y(1500 * k)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((X(0.02), Y(0.02 * k) + 0.18), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$y = sqrt(2) m slash v$])
  let pts = (
    (0.000511, [e], c.blue, "north-west"),
    (0.10566, [$mu$], c.blue, "north-west"),
    (1.777, [$tau$], c.blue, "north-west"),
    (1.27, [c], c.orange, "south-east"),
    (4.18, [b], c.orange, "south-east"),
    (172.6, [t], c.orange, "south-east"),
  )
  for (m, s, col, an) in pts {
    circle((X(m), Y(m * k)), radius: 0.07, fill: col, stroke: none)
    let off = if an == "north-west" { (0.08, -0.1) } else { (-0.08, 0.1) }
    content((X(m) + off.at(0), Y(m * k) + off.at(1)), anchor: an, lab(size: 8pt, fill: col, s))
  }
  content((X(0.0002), Y(3)), anchor: "west", lab(size: 8pt, fill: c.blue)[● レプトン])
  content((X(0.0002), Y(0.6)), anchor: "west", lab(size: 8pt, fill: c.orange)[● クォーク])
})

#opener(no: 11, title: [ヒッグス機構], subtitle: [対称な法則のまま真空が対称性を破り、ゲージ粒子が質量をもつ])

#goals(time: [90〜110分],
  [メキシコの帽子の形のポテンシャルで、真空が対称性を自発的に破ることを示し、谷を横切る向きの粒子の質量と、谷にそう向きの質量0の#strong[南部-ゴールドストーン粒子]を導ける],
  [U（1）のゲージ場と結合させると、南部-ゴールドストーン粒子が消えて、ゲージ粒子が質量$q v$をもつこと（#strong[ヒッグス機構]）を導き、自由度の数で確かめられる],
  [ヒッグス場の真空の値$v$からW・Zボソンとフェルミ粒子の質量を求め、光子が質量0のまま残ることを説明できる],
)

#prereq[#box[第37巻第6節]（自発的対称性の破れ）、#box[第51巻第1・5節]（複素スカラー場、光子の2~つの偏り）、#box[第5節]（局所ゲージ不変性、光子の質量の項）、#box[第6節]の非可換ゲージ理論とSU（2）の生成子、#box[第10節]（W・Zボソン、電弱の関係）、#box[第4節]（電荷の式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第5節]で、ゲージ不変性は、ゲージ粒子の質量の項を許さないことを見ました。ところが、#box[第10節]のW・Zボソンは、陽子の100~倍ほども重く、それが弱い相互作用を弱くしています。

電子などのフェルミ粒子の質量も、Wが左巻きの成分とだけ結合するので、そのままではゲージ不変性と合いません。

法則のゲージ不変性を守ったまま、どうして質量が生まれるのでしょうか。答えは、#box[第37巻]で学んだ自発的対称性の破れにあります。

この節では、真空が対称性を破ると、ゲージ粒子が質量をもつこと（ヒッグス機構）を学びます。

#recall(src: [#box[第37巻第6節]、#box[第51巻第1節]、#box[第5・6・10・4節]])[
  - 自発的対称性の破れ（#box[第37巻第6節]）：エネルギー（法則）がもつ対称性を、実現する状態がもたないことです。イジング模型では、エネルギーは上下の反転で変わりませんが、$T < T_"c"$の状態は、自由エネルギーの2~つの谷$+m_0$と$-m_0$のどちらかを選んでいます。
  - 複素スカラー場（#box[第51巻第1節]）：ラグランジアン密度とエネルギー密度は
    $ cal(L) = -partial_mu phi^* partial^mu phi - m^2 phi^* phi, quad cal(H) = abs(dot(phi))^2 + abs(nabla phi)^2 + m^2 abs(phi)^2 $
    です。実のスカラー場では、#h(1.2pt)$-(1 slash 2) m^2 phi^2$の項が質量$m$の粒子を表しました。
  - 局所ゲージ不変性（#box[第5節]）：共変微分$D_mu = partial_mu - ii q A_mu$を使った$-(D_mu phi)^* (D^mu phi)$は、$phi -> ee^(ii q Lambda) phi$、$A_mu -> A_mu + partial_mu Lambda$で変わりません。質量$M$のベクトルの場を表す項$-(1 slash 2) M^2 A_mu A^mu$は、ゲージ変換で変わってしまいます。
  - 非可換ゲージ理論（#box[第6節]）：SU（2）では$D_mu = partial_mu - ii g A_mu^a T^a$で、生成子は$T^a = sigma_a slash 2$です。
  - W・Zボソン（#box[第10節]）：$G_"F" slash sqrt(2) = g^2 slash (8 M_"W"^2)$、$e = g sin theta_"W"$で、$M_"W" = 80.4$~GeV、$M_"Z" = 91.2$~GeVです。
  - 電荷の式（#box[第4節]）：ハドロンでは、ハイパーチャージ$Y = B + S$を使って、電荷は$Q = I_3 + Y slash 2$でした。この節の電弱理論でも同じ形の$Q = T^3 + Y slash 2$を使いますが、$T^3$はSU（2）の生成子$sigma_3 slash 2$の値、$Y$はU（1）の電荷（弱いハイパーチャージ）で、#box[第4節]の$I_3$・$Y$とは別の量です（ヒッグス場や電子では$B + S = 0$ですが、$Y$は0ではありません）。
]

#part[自発的対称性の破れ]

#step(1, [メキシコの帽子の形のポテンシャル])[
  複素スカラー場$phi = (phi_1 + ii phi_2) slash sqrt(2)$のラグランジアン密度を、#h(1.2pt)$-partial_mu phi^* partial^mu phi - V(phi)$とし、ポテンシャルを
  $ V(phi) = -mu^2 abs(phi)^2 + lambda abs(phi)^4 = -mu^2 / 2 (phi_1^2 + phi_2^2) + lambda / 4 (phi_1^2 + phi_2^2)^2 quad (mu^2 > 0, thin lambda > 0) $
  とします。#box[第51巻]の質量の項$-m^2 abs(phi)^2$の符号を逆にし、#h(1.2pt)$abs(phi)^4$の項を加えたものです。$V$は$abs(phi)$だけで決まるので、位相の変換$phi -> ee^(ii alpha) phi$で変わりません。

  エネルギーがいちばん低い状態（真空）では、場は場所によらず一定で、$V$が最小です。#h(1.2pt)$abs(phi)^2 = s$とおくと$V = -mu^2 s + lambda s^2$で、$upright(d) V slash upright(d) s = 0$から
  $ abs(phi)^2 = mu^2 / (2 lambda) = v^2 / 2, quad v = mu / sqrt(lambda) $
  です。$phi = 0$は山の頂上で、真空は半径$v$の円（$phi_1^2 + phi_2^2 = v^2$）のどこかにあります（図11.1）。どの点も同じエネルギーですが、真空は1~つの点を選びます。

  法則は位相の変換で変わらないのに、真空は変わってしまうので、対称性が自発的に破れています。#box[第37巻]のイジング模型では選べる谷が2~つでしたが、ここでは円の上に連続的に並んでいます。
]

#zu("11.1", fig111, [メキシコの帽子の形のポテンシャル。（a） $phi_2 = 0$の断面。$phi = 0$は山の頂上で、谷の底は$phi_1 = plus.minus v$。（b）上から見ると、谷の底は半径$v$の円。真空はその1#sym.wj;点（橙）を選ぶ。谷を横切る向き（$h$）には曲がっていて、谷にそう向き（$chi$）には平ら。])

#step(2, [谷を横切る向きと、谷にそう向き])[
  真空を$phi_1 = v$、$phi_2 = 0$に選び、そのまわりの小さなずれを$phi_1 = v + h$、$phi_2 = chi$と書きます。$phi_1^2 + phi_2^2 = v^2 + 2 v h + h^2 + chi^2$を$V$に入れて、$h$と$chi$の2#sym.wj;次までとると
  $ V approx -mu^2 / 2 (v^2 + 2 v h + h^2 + chi^2) + lambda / 4 (v^4 + 4 v^3 h + 6 v^2 h^2 + 2 v^2 chi^2) $
  です。$mu^2 = lambda v^2$を使うと、1#sym.wj;次の項は$-lambda v^3 h + lambda v^3 h = 0$で消え、2#sym.wj;次の項は
  $ V approx med "定数" + lambda v^2 h^2 + 0 dot chi^2 = med "定数" + 1 / 2 (2 lambda v^2) h^2 $
  です。運動の項は
  $ -1 / 2 partial_mu h thin partial^mu h - 1 / 2 partial_mu chi thin partial^mu chi $
  なので、$h$は質量$m_h = sqrt(2 lambda) v = sqrt(2) mu$の粒子、$chi$は質量0の粒子を表します。谷を横切る向きは曲がっているのでエネルギーがかかり、谷にそう向きは平らなので、いくらでも小さなエネルギーで動けます。
]

#definition(title: [定義　南部-ゴールドストーン粒子])[
  連続的な対称性が自発的に破れたとき、破れた対称性の向き（谷にそう向き）の場のゆらぎが表す、質量0の粒子を、#strong[南部-ゴールドストーン粒子]（Nambu-Goldstone boson）と呼びます。

  破れた対称性の生成子1~つごとに1~つ現れます（一般の場合は、この巻では示しません）。
]

#readeq[
  - #strong[意味]：谷にそってゆっくり回る場は、真空を別の真空に移すだけなので、エネルギーがかかりません。波長が長いほどエネルギーが0に近づく波が、質量0の粒子です。
  - #strong[例]：π中間子は陽子の7#sym.wj;分の1ほどの軽さですが、これは、強い相互作用のある近似的な対称性が自発的に破れてできた、近似的な南部-ゴールドストーン粒子だからです（この巻では示しません）。南部は、この考えを1960〜61~年に素粒子に持ちこみました。
]

#part[ヒッグス機構]

#step(3, [ゲージ場と結合させる])[
  次に、位相の変換を場所ごとに変えてもよいとし（#box[第5節]）、ゲージ場$A_mu$と結合させます。
  $ cal(L) = -1 / 4 F_(mu nu) F^(mu nu) - (D_mu phi)^* (D^mu phi) - V(phi), quad D_mu = partial_mu - ii q A_mu $
  は、局所ゲージ変換で変わりません。真空のまわりの場を、大きさと位相で$phi = (v + h(x)) ee^(ii theta(x)) slash sqrt(2)$と書きます。ゲージ変換$phi -> ee^(ii q Lambda) phi$で$Lambda = -theta slash q$を選ぶと、位相が消えて
  $ phi = (v + h) / sqrt(2) quad (h "は実数") $
  にできます。南部-ゴールドストーン粒子だった位相のゆらぎは、ゲージ変換で消せる見かけのものになったのです。

  このとき$D_mu phi = (partial_mu h - ii q A_mu (v + h)) slash sqrt(2)$なので
  $ (D_mu phi)^* (D^mu phi) = 1 / 2 partial_mu h thin partial^mu h + 1 / 2 q^2 (v + h)^2 A_mu A^mu $
  です。#h(1.2pt)$-(D_mu phi)^* (D^mu phi)$の中の$-(1 slash 2) q^2 v^2 A_mu A^mu$は、ちょうど質量$M = q v$のベクトルの場の項です。ラグランジアン密度はゲージ不変のまま、真空の値$v$によって、ゲージ粒子が質量をもちました。

  残りの$-q^2 v h A_mu A^mu - (1 slash 2) q^2 h^2 A_mu A^mu$は、$h$とゲージ粒子の結合です。
]

#step(4, [自由度の数])[
  はじめは、複素スカラー場の2~つ（$h$と$chi$）と、質量0のゲージ粒子の2~つの偏り（#box[第51巻]の光子の横波の2~つ）で、自由度は4~つでした。

  あとでは、実のスカラー場$h$の1~つと、質量をもつベクトル粒子の3~つの偏り（横の2~つと縦の1~つ。止まって見るとスピン1の3~つの向き）で、やはり4~つです。

  南部-ゴールドストーン粒子の自由度は消えたのではなく、ゲージ粒子の縦の偏りになりました。
]

#definition(title: [定義　ヒッグス機構])[
  局所ゲージ対称性が、スカラー場の真空の値によって自発的に破れると、南部-ゴールドストーン粒子が現れずに、その自由度を取りこんだゲージ粒子が質量をもちます。

  これを、#strong[ヒッグス機構]（Higgs mechanism）と呼びます。残ったスカラー場のゆらぎ$h$の粒子を、ヒッグス粒子と呼びます。
]

#part[標準模型のヒッグス場]

#step(5, [WとZの質量と、質量0の光子])[
  #box[第10節]の電弱理論SU（2）×U（1）には、ヒッグス場として、2~成分の複素スカラー場$Phi = (phi^+, phi^0)$が入っています。

  $Phi$はSU（2）の2~重項で、ハイパーチャージは$Y = 1$です。電荷の式$Q = T^3 + Y slash 2$から、電荷は上の成分が$+1$、下の成分が0です。

  共変微分は、SU（2）のゲージ場$W_mu^a$（結合$g$）とU（1）の$B_mu$（結合$g'$）で
  $ D_mu = partial_mu - ii g W_mu^a T^a - ii g' Y / 2 B_mu $
  です。真空は電荷0の下の成分に値をもち、$chevron.l Phi chevron.r = (0, v slash sqrt(2))$で、$T^a = sigma_a slash 2$から
  $ (g W_mu^a T^a + g' / 2 B_mu) mat(0; v slash sqrt(2)) = v / (2 sqrt(2)) mat(g (W_mu^1 - ii W_mu^2); -g W_mu^3 + g' B_mu) $
  なので、#h(1.2pt)$-(D_mu chevron.l Phi chevron.r)^dagger (D^mu chevron.l Phi chevron.r)$は
  $ -v^2 / 8 [g^2 (W_mu^1 W^(1 mu) + W_mu^2 W^(2 mu)) + (g W_mu^3 - g' B_mu)(g W^(3 mu) - g' B^mu)] $
  です。$W^1$、$W^2$の項は$-(1 slash 2) (g^2 v^2 slash 4) W_mu^1 W^(1 mu)$などで、Wボソンの質量は$M_"W" = g v slash 2$です。残りは、組み合わせ$Z_mu = (g W_mu^3 - g' B_mu) slash sqrt(g^2 + g'^2)$だけをふくみ
  $ M_"Z" = sqrt(g^2 + g'^2) v / 2 = M_"W" / (cos theta_"W"), quad cos theta_"W" = g / sqrt(g^2 + g'^2) $
  です。$Z$に直交する組み合わせ$A_mu = (g' W_mu^3 + g B_mu) slash sqrt(g^2 + g'^2)$には質量の項がなく、これが光子です。真空の$chevron.l Phi chevron.r$が電荷0なので、電荷のU（1）だけは破れずに残るのです。

  光子の結合の強さは$e = g g' slash sqrt(g^2 + g'^2) = g sin theta_"W"$になります（確認問題11.3）。$Phi$の4~つの実の成分のうち3~つは、ステップ3と同じくゲージ変換で消せて、電荷$plus.minus 1$の$W^plus.minus = (W^1 minus.plus ii W^2) slash sqrt(2)$と$Z$の縦の偏りになります。
]

#step(6, [真空の値とヒッグス粒子])[
  $M_"W" = g v slash 2$を#box[第10節]の$G_"F" slash sqrt(2) = g^2 slash (8 M_"W"^2)$に入れると、$g$が消えて
  $ G_"F" / sqrt(2) = 1 / (2 v^2), quad v = (sqrt(2) G_"F")^(-1 slash 2) $
  です。真空の値は、フェルミ定数だけで決まります。残った1~つのゆらぎ$h$がヒッグス粒子で、質量は$m_h = sqrt(2 lambda) v$です。

  $lambda$はほかの量から決まらないので、質量は予言できませんでしたが、2012~年、CERNの大型ハドロン衝突型加速器（LHC）の2~つの実験が、125~GeVほどの新しい粒子を見つけ、ヒッグス粒子であることが確かめられました（今の値は125.2~GeV）。

  2~つの光子や、Zボソンの対（片方は#box[第7節]の仮想粒子）を経た4~つのレプトンに崩れる事象が手がかりでした。
]

#pagebreak(weak:true)
#step(7, [フェルミ粒子の質量])[
  電子の質量の項は、左巻きの成分と右巻きの成分を結びつけます（#box[第10節]ステップ7で、質量があると左巻きの成分に2~つのヘリシティがまざったのは、このためです）。

  左巻きの成分はSU（2）の2~重項として変わり、右巻きの成分は変わらないので、そのままの質量の項はゲージ不変ではありません。

  そこで、ヒッグス場$Phi$を間にはさんで、左巻きの成分と右巻きの成分を結びつける、ゲージ不変な結合（湯川結合）を考えます。

  結合の強さを$y_f$とすると、$Phi$が真空の値をとったとき、フェルミ粒子は質量
  $ m_f = y_f v / sqrt(2) $
  をもちます（結合の形は、この巻では示しません）。ヒッグス粒子とフェルミ粒子の結合は$y_f slash sqrt(2) = m_f slash v$で、重い粒子ほど強く結合します（図11.2）。
]

#zu("11.2", fig112, [ヒッグス場との結合$y_f = sqrt(2) m_f slash v$とフェルミ粒子の質量（両対数、$v = 246.2$~GeV）。結合は質量に比例し、トップクォークでは約1、電子では$3 times 10^(-6)$ほど。LHCで測られた結合（t、b、τ など）は、この直線に合っている。])

#example("read-11",split:false,title: [真空の値と、結合の大きさ])[
  $G_"F" = 1.166 times 10^(-5)$~GeV#super[−2]から
  $ v = (sqrt(2) times 1.166 times 10^(-5) space "GeV"^(-2))^(-1 slash 2) approx (1.649 times 10^(-5))^(-1 slash 2) "GeV" med approx 246 "GeV" $
  です（$G_"F"$をもっと細かく$1.16638 times 10^(-5)$~GeV#super[−2]とすると246.2~GeVで、以下はこの値を使います）。

  $M_"W" = g v slash 2$から$g = 2 times 80.4 slash 246.2 approx 0.653$で、#box[第10節]の値と合います。ヒッグス粒子の質量125.2~GeVからは
  $ lambda = m_h^2 / (2 v^2) = 125.2^2 / (2 times 246.2^2) approx 0.13 $
  です。トップクォーク（172.6~GeV）の結合は$y_t = sqrt(2) times 172.6 slash 246.2 approx 0.99$で、ほぼ1です。電子（0.511~MeV）では$y_e approx 2.9 times 10^(-6)$で、なぜこれほど値が散らばっているかは、わかっていません。
]

#readeq[
  - #strong[1~つの$v$がすべてを決める]：W・Zボソンの質量も、フェルミ粒子の質量も、真空の値$v = 246$~GeVに、それぞれの結合をかけたものです。
  - #strong[光子が残るわけ]：真空の値をもつ成分が電荷0なので、電荷のU（1）の変換では真空が変わらず、その対称性は破れません。
]

#stuck[
  #qa(
    [真空が円の上の1#sym.wj;点を選ぶとき、どの点を選んだかで物理は変わりますか。],
    [変わりません。どの点も位相の変換で移り合うので、どれを選んでも同じ物理になります。#box[第37巻]のイジング模型で、#h(1.2pt)$+m_0$と$-m_0$のどちらの状態でも同じ性質をもつのと同じです。],
  )
  #qa(
    [ヒッグス場が、すべての質量の源なのですか。],
    [いいえ。陽子の質量のほとんどは、クォークの質量ではなく、閉じ込められたクォークとグルーオンのエネルギーです（#box[第9節]）。ニュートリノの小さな質量の起源も、まだわかっていません（#box[第12節]）。],
  )
]

#misread[
  「ヒッグス粒子が、W・Zボソンに質量を与える」は誤りです。質量を与えるのは、ヒッグス場が真空でもつ値$v$です。

  ヒッグス粒子は、その値のまわりのゆらぎ$h$で、$v$があることの証拠として見つかりました。
]

#summary[真空が対称性を破ると、谷にそう向きに質量0の粒子が現れます。\ ゲージ場があると、その自由度を取りこんでゲージ粒子が質量をもちます。]

#part[確認問題]

#exercise("s11.1", [11.1])[
  メキシコの帽子の形のポテンシャル$V = -mu^2 abs(phi)^2 + lambda abs(phi)^4$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$mu^2 > 0$のとき、$phi = 0$が$V$の極大であることを、#h(1.2pt)$abs(phi)^2 = s$の関数として確かめなさい。$mu^2 < 0$ではどうなりますか。],
    [(2)　$h$の3#sym.wj;次の項を求め、$h$どうしの結合の強さが$lambda v$に比例することを示しなさい。],
    [(3)　$m_h = 125.2$~GeV、$v = 246.2$~GeVから、$lambda$と$mu$を求めなさい。],
  )
]

#exercise("s11.2", [11.2])[
  ヒッグス機構を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$phi = (v + h) slash sqrt(2)$（$h$は実数）のとき、$D_mu phi$を求め、$(D_mu phi)^* (D^mu phi)$がステップ3の式になることを示しなさい。],
    [(2)　位相を消すゲージ変換$Lambda = -theta slash q$で、ゲージ場$A_mu$はどう変わりますか。変換のあとの$A_mu$を、もとの$A_mu$と$theta$で書きなさい。],
    [(3)　ゲージ場がなく、位相の変換が場所によらない（大域的な）対称性だけだったとすると、真空のまわりの粒子は何で、それぞれの質量はいくらですか。ゲージ場がある場合と、粒子と自由度の数をくらべなさい。],
  )
]

#exercise("s11.3", [11.3])[
  標準模型のヒッグス場を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の$Z_mu$と$A_mu$の式を逆に解くと
    $ W_mu^3 = cos theta_"W" Z_mu + sin theta_"W" A_mu, quad B_mu = -sin theta_"W" Z_mu + cos theta_"W" A_mu $
    です（$sin theta_"W" = g' slash sqrt(g^2 + g'^2)$）。これを共変微分の$g W_mu^3 T^3 + g' (Y slash 2) B_mu$に入れ、$A_mu$の係数が$e (T^3 + Y slash 2)$、$e = g sin theta_"W"$になることを示しなさい。また、真空の値をもつ下の成分の$T^3 + Y slash 2$を求め、光子が質量をもたないわけを説明しなさい。],
    [(2)　$g = 0.653$、$g' = 0.358$、$v = 246.2$~GeVから、$M_"Z"$と$cos theta_"W"$を求めなさい。],
    [(3)　bクォーク（4.18~GeV）と τ（1.777~GeV）の、ヒッグス場との結合$y_f$を求め、その比を答えなさい。],
  )
]

#deepdive[
  ゲージ粒子が質量をもつしくみは、超伝導体の中で先に見つかっていました。超伝導体の中では、磁場は表面から$lambda_"L"$ほどの深さ（侵入長）までしか入りこめません（#box[第54巻第5節]「ロンドン方程式」。この巻の前提ではないので、読んでいなくてもかまいません）。

  これは、光子が質量$M = 1 slash lambda_"L"$をもったのと同じことです（$lambda_"L" = 50$~nmなら$M approx 4$~eV）。1962~年、アンダーソンはこの対応を指摘し、1964~年に、アングレールとブルー、ヒッグス、グラルニクとハーゲンとキッブルが、相対論的な場の理論でのしくみを示しました。

  アングレールとヒッグスは、ヒッグス粒子の発見を受けて、2013~年のノーベル物理学賞を受けました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([メキシコの帽子の形のポテンシャルで、対称性の破れと、ヒッグス粒子と南部-ゴールドストーン粒子の質量を導ける], [ステップ1・2、定義（南部-ゴールドストーン粒子）、図11.1、確認問題11.1]),
  ([ゲージ場と結合させて、ゲージ粒子が質量$q v$をもつことを導き、自由度の数で確かめられる], [ステップ3・4、定義（ヒッグス機構）、確認問題11.2]),
  ([真空の値からW・Zボソンとフェルミ粒子の質量を求め、光子が質量0で残ることを説明できる], [ステップ5〜7、図11.2、#study-ref("read-11")[解説例「真空の値と、結合の大きさ」]、確認問題11.3]),
)

#nextsec([第12節　標準模型とその先])[
  ここまでの部品を組み合わせた標準模型の全体を見わたし、ニュートリノ振動など、標準模型をこえる手がかりを学びます。
]
]
