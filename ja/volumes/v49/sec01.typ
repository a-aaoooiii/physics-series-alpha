#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：ちりの数密度。左は粒子といっしょに動く系（間隔 d の格子、数密度 n0）。右は粒子が速さ v = 0.8
// （γ = 5/3）で右へ動いて見える系で、動く向きの間隔が d/γ = 0.6d に縮み、同じ広さの箱に γ 倍の粒子が入る。
#let fig11 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let d = 0.5
  let r = 0.065
  let g = 5 / 3
  rect((0, 0), (2.0, 2.0), stroke: 0.6pt + c.sub)
  for i in range(4) {
    for j in range(4) {
      circle((0.25 + i * d, 0.25 + j * d), radius: r, fill: c.blue, stroke: none)
    }
  }
  line((0.25, -0.18), (0.75, -0.18), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((0.5, -0.26), anchor: "north", lab(size: 8pt)[$d$])
  content((1.0, 2.15), anchor: "south", lab(size: 8pt)[粒子といっしょに動く系])
  content((1.0, -0.62), anchor: "north", lab(size: 8pt)[数密度$n_0$])
  let x0 = 3.6
  rect((x0, 0), (x0 + 2.0, 2.0), stroke: 0.6pt + c.sub)
  for i in range(7) {
    for j in range(4) {
      circle((x0 + 0.1 + i * d / g, 0.25 + j * d), radius: r, fill: c.orange, stroke: none)
    }
  }
  line((x0 + 0.1, -0.18), (x0 + 0.1 + d / g, -0.18), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((x0 + 0.1 + d / (2 * g), -0.26), anchor: "north", lab(size: 8pt)[$d slash gamma$])
  for j in (0.75, 1.25) {
    arr((x0 + 2.15, j), (x0 + 2.75, j), color: c.orange)
  }
  content((x0 + 2.8, 1.0), anchor: "west", lab(size: 8pt)[$v$])
  content((x0 + 1.0, 2.15), anchor: "south", lab(size: 8pt)[速さ$v$で動いて見える系])
  content((x0 + 1.0, -0.62), anchor: "north", lab(size: 8pt)[数密度$gamma n_0$])
})

// 図1.2：T^{μν} の成分の意味（左）と、完全流体の静止系の成分（右）。
// 左：00 はエネルギーの密度（青）、0j は運動量の密度（橙）、i0 はエネルギーの流れ（紫）、ij は運動量の流れ（緑）。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 0.9
  let h = 0.6
  let fills = (
    c.blue.transparentize(65%), c.orange.transparentize(70%), c.purple.transparentize(70%), c.green.transparentize(70%),
  )
  for i in range(4) {
    for j in range(4) {
      let f = if i == 0 and j == 0 { fills.at(0) } else if i == 0 { fills.at(1) } else if j == 0 { fills.at(2) } else { fills.at(3) }
      rect((j * w, -i * h), ((j + 1) * w, -(i + 1) * h), fill: f, stroke: 0.5pt + white)
      content(((j + 0.5) * w, -(i + 0.5) * h), lab(size: 8pt)[$T^(#i #j)$])
    }
  }
  content((2 * w, 0.25), anchor: "south", lab(size: 8pt)[成分の意味])
  let names = ([エネルギーの密度], [運動量の密度], [エネルギーの流れ], [運動量の流れ（対角は圧力）])
  for (k, nm) in names.enumerate() {
    let y = -4 * h - 0.45 - k * 0.42
    rect((0, y - 0.13), (0.3, y + 0.13), fill: fills.at(k), stroke: none)
    content((0.4, y), anchor: "west", lab(size: 8pt)[#nm])
  }
  let x0 = 5.4
  for i in range(4) {
    for j in range(4) {
      let body = if i == j and i == 0 { [$rho$] } else if i == j { [$p$] } else { [$0$] }
      let f = if i == j { c.blue.transparentize(80%) } else { c.gray-l }
      rect((x0 + j * w, -i * h), (x0 + (j + 1) * w, -(i + 1) * h), fill: f, stroke: 0.5pt + white)
      content((x0 + (j + 0.5) * w, -(i + 0.5) * h), lab(size: 8.5pt)[#body])
    }
  }
  content((x0 + 2 * w, 0.25), anchor: "south", lab(size: 8pt)[完全流体の静止系])
  content((x0 + 2 * w, -4 * h - 0.2), anchor: "north", lab(size: 8pt)[粘性も熱の流れもない])
})

#opener(no: 1, title: [物質のエネルギー運動量テンソル], subtitle: [エネルギーと運動量の密度と流れを、1~つにまとめる])

#goals(time: [70〜90分],
  [圧力のない粒子の集まり（ちり）について、数の流れ$N^mu$とエネルギー運動量テンソル$T^(mu nu) = rho_0 u^mu u^nu$を作り、成分の意味を説明できる],
  [静止系のエネルギーの密度$rho$と圧力$p$から、#strong[完全流体のエネルギー運動量テンソル]を作れる],
  [保存の式$nabla_mu T^(mu nu) = 0$から、ゆっくりした流れの連続の式と、圧力や重力による加速の式が出ることを確かめられる],
)

#prereq[#box[第29巻]#sym.wj;#box[第4節]（長さの縮み）、#box[第30巻]#sym.wj;#box[第2節]（4#sym.wj;元速度）、#box[第31巻]#sym.wj;#box[第8・9節]（エネルギー運動量テンソル）、#box[第47巻]#sym.wj;#box[第4・5・8節]（共変微分、共変発散、局所的に平らな座標）、#box[第48巻]#sym.wj;#box[第1・4・5節]（等価原理、時空の測地線方程式、ニュートン極限）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第48巻]では、時空の計量が与えられたとき、物体がどう動くか（測地線）を調べました。残る問いは、その計量を何が決めるのか、です。

ニュートンの重力では、質量密度$rho$と重力ポテンシャル$Phi$をポアソン方程式$nabla^2 Phi = 4 pi G rho$で結びました。#box[第48巻]#sym.wj;#box[第5節]の深追い注意で扱った式です。

同じ粒子の集まりでも、観測者に対して動いていれば、運動方向の長さが縮むため単位体積に入る粒子の数が増えます。粒子1つあたりのエネルギーも静止時より大きくなります。

観測者を変えたときにどの量がどう変わるかを追えるよう、エネルギーと運動量の密度と流れを1つのテンソルにまとめます。相対論ではこのテンソルが重力の源です。

#box[第31巻]で場について作ったエネルギー運動量テンソルを、この節では、星や宇宙を満たす物質について作ります。

#recall(src: [#box[第29巻]#sym.wj;#box[第4節]、#box[第30巻]#sym.wj;#box[第2節]、#box[第31巻]#sym.wj;#box[第8・9節]、#box[第47巻]#sym.wj;#box[第4・5・8節]、#box[第48巻]#sym.wj;#box[第1・4・5節]])[
  - 4#sym.wj;元速度（#box[第30巻]#sym.wj;#box[第2節]）：世界線の変位を固有時で割った$u^mu = upright(d) x^mu slash upright(d) tau$です（#box[第30巻]では$U^mu$と書きました）。この巻は#box[第48巻]と同じく$c = 1$で、速度$bold(v)$で動く物体では$u^mu = gamma (1, bold(v))$、$gamma = 1 slash sqrt(1 - v^2)$、$u_mu u^mu = -1$です。
  - 長さの縮み（#box[第29巻]#sym.wj;#box[第4節]）：速さ$v$で動く物体は、動く向きに$1 slash gamma$~倍に縮んで見えます。
  - エネルギー運動量テンソル（#box[第31巻]#sym.wj;#box[第8・9節]）：$T^(0 0)$はエネルギーの密度、$T^(0 i)$は$i$の向きの運動量の密度、$T^(i 0)$は$i$の向きのエネルギーの流れ、$T^(i j)$は運動量の流れです（$c = 1$）。慣性系では$partial_mu T^(mu nu) = 0$が、エネルギーと運動量の保存を表します。電磁場の$T^(mu nu)$は対称で、$T^mu""_mu = 0$でした。
  - 共変微分（#box[第47巻]#sym.wj;#box[第4・5節]）：テンソルには、上の添字ごとに$+Gamma$の項を足します。上の添字が2~つなら$nabla_lambda T^(mu nu) = partial_lambda T^(mu nu) + Gamma^mu_(lambda alpha) T^(alpha nu) + Gamma^nu_(lambda alpha) T^(mu alpha)$です。
  - 等価原理とニュートン極限（#box[第48巻]#sym.wj;#box[第1・5節]）：自由落下する系の狭い範囲では、特殊相対論が成り立ちます。また、重力が弱く時間によらないときの計量とクリストッフェル記号は、$g_(0 0) approx -(1 + 2 Phi)$、$Gamma^i_(0 0) approx partial_i Phi$です。
  - 局所的に平らな座標と測地線（#box[第47巻]#sym.wj;#box[第8節]、#box[第48巻]#sym.wj;#box[第4節]）：どの点Pでも、Pで計量が$eta_(mu nu)$になり、クリストッフェル記号が0になる座標（局所的に平らな座標）を作れます。自由落下する物体の世界線は、測地線方程式$upright(d) u^lambda slash upright(d) tau + Gamma^lambda_(alpha beta) u^alpha u^beta = 0$を満たします。
]

#part[ちりのエネルギー運動量テンソル]

#step(1, [粒子の数の流れ])[
  同じ質量$m$の粒子が、そろって同じ速度で動いている集まりを考えます。粒子どうしは力をおよぼし合わず、ばらばらに動く粒子もないとします。

  このような物質を、ちり（dust）と呼びます。粒子といっしょに動く系で、粒子の数密度（単位体積あたりの数）を$n_0$とします。

  粒子が速度$bold(v)$で動いて見える慣性系では、長さの縮みで、動く向きの粒子の間隔が$1 slash gamma$~倍になるので、数密度は$n = gamma n_0$です（図1.1）。

  単位時間に、$bold(v)$に垂直な単位面積を通りぬける粒子の数（数の流れ）は$n bold(v) = gamma n_0 bold(v)$です。2~つを並べると
  $ N^mu = (gamma n_0, gamma n_0 bold(v)) = n_0 u^mu $
  で、4#sym.wj;元ベクトルです。粒子の数が変わらないことは、#h(1.2pt)$partial_mu N^mu = partial n slash partial t + nabla dot (n bold(v)) = 0$（連続の式）と書けます。
]

#zu("1.1", fig11, [ちりの数密度。粒子といっしょに動く系で間隔$d$の粒子は、速さ$v$で動いて見える系では、動く向きの間隔が$d slash gamma$に縮み、数密度が$gamma$~倍になる（$v = 0.8$、$gamma = 5 slash 3$で描いた）。])

#step(2, [エネルギーと運動量の密度と流れ])[
  この系で、1~つの粒子のエネルギーは$gamma m$、運動量は$gamma m bold(v)$です。単位体積に$gamma n_0$~個あるので、エネルギーの密度と運動量の密度は
  $ T^(0 0) = gamma m times gamma n_0 = gamma^2 rho_0, quad T^(0 i) = gamma m v^i times gamma n_0 = gamma^2 rho_0 v^i $
  です。$rho_0 = m n_0$は、粒子といっしょに動く系でのエネルギーの密度です。運動量の流れ$T^(i j)$は、$i$の向きに垂直な単位面積を単位時間に通りぬける粒子（$gamma n_0 v^i$~個）が運ぶ、運動量の$j$#sym.wj;成分（1~つあたり$gamma m v^j$）なので
  $ T^(i j) = gamma n_0 v^i times gamma m v^j = gamma^2 rho_0 v^i v^j $
  です。エネルギーの流れ$T^(i 0)$も、同じように$gamma m times gamma n_0 v^i = gamma^2 rho_0 v^i$です。$u^mu = gamma (1, bold(v))$を使うと、16の成分が
  $ T^(mu nu) = rho_0 u^mu u^nu $
  の1~つの式にまとまります。$u^mu$は4#sym.wj;元ベクトルなので、$T^(mu nu)$は上の添字を2~つもつテンソルで、$mu$と$nu$について対称です。
]

#readeq[
  - #strong[$gamma^2$の意味]：$T^(0 0) = gamma^2 rho_0$の$gamma$の1~つは粒子1~つのエネルギーから、もう1~つは数密度から来ます。エネルギーの密度は観測者によって変わりますが、テンソル$T^(mu nu)$としてまとめれば、どの系でも同じ式で書けます。
  - #strong[変わらない量]：$u_mu u^mu = -1$を2~回使うと、$T^(mu nu) u_mu u_nu = rho_0 (u_mu u^mu)^2 = rho_0$です。粒子といっしょに動く観測者が測るエネルギーの密度は、どの系で計算しても$rho_0$です。
  - #strong[単位]：$c = 1$では、エネルギーの密度と質量の密度は同じものです。SIでは$T^(0 0) = gamma^2 rho_0 c^2$（$rho_0$は質量の密度）で、単位はJ/m³です。
  - #strong[確かめ]：$bold(v) = 0$なら、0でないのは$T^(0 0) = rho_0$だけです。止まったちりには、エネルギーの密度だけがあり、流れはありません。
]

#part[圧力のある流体]

#step(3, [静止系では、圧力は運動量の流れ])[
  気体のように、粒子がばらばらの向きに動いている物質を考えます。流体の小さな部分が平均として止まって見える系（その部分の静止系）で、運動量の流れ$T^(i j)$を求めます。

  1~つの粒子は運動量$bold(p)$を速度$bold(v)$で運ぶので、ステップ2と同じ考え方で、単位体積の中の粒子について足して
  $ T^(i j) = n chevron.l v^i p^j chevron.r $
  です（$n$は数密度、$chevron.l dots.c chevron.r$は粒子についての平均）。向きがばらばらなら、$i != j$の平均は0で、3~つの向きの平均は等しく、$chevron.l p^x v^x chevron.r = chevron.l p^y v^y chevron.r = chevron.l p^z v^z chevron.r = chevron.l bold(p) dot bold(v) chevron.r slash 3$です。したがって
  $ T^(i j) = p delta^(i j), quad p = 1 / 3 n chevron.l bold(p) dot bold(v) chevron.r $
  です。この$p$が圧力です。面の左側の流体は、右側の流体を単位面積あたり$p$の力で押します。

  力は運動量が移る割合なので、この面を通って、単位時間・単位面積あたり$p$の運動量が移っているのと同じことです。

  平均として流れがないので、運動量の密度とエネルギーの流れは0です。
]

#stuck[
  #qa(
    [平均として止まっている流体で、なぜ運動量の「流れ」が0にならないのですか。],
    [左から右へ通る粒子は$+x$向きの運動量を右へ運びます。右から左へ通る粒子は$-x$向きの運動量を左へ運びますが、これも「$+x$向きの運動量を右へ移す」のと同じです。2~つは打ち消さずに足し合わさり、圧力になります。],
  )
]

#step(4, [どの系でも使える形にする])[
  静止系で$T^(0 0)=rho$、$T^(i j)=p delta^(i j)$、$T^(0 i)=0$を再現する式を探します。まず、4#sym.wj;元速度$u^mu=(1,0,0,0)$から作った行列を計量と並べると
  $ u^mu u^nu = "diag"(1, 0, 0, 0), quad eta^(mu nu) = "diag"(-1, 1, 1, 1) $
  です。空間成分を圧力$p$にそろえるために計量を$p$~倍します。時間成分は$-p$になるので、最初の行列で$rho+p$を補います。こうして
  $ T^(mu nu) = (rho + p) u^mu u^nu + p eta^(mu nu) $
  とおくと、$T^(0 0) = (rho + p) - p = rho$、$T^(i j) = p delta^(i j)$、$T^(0 i) = 0$で、静止系の成分に一致します。両辺ともテンソルなので、1~つの系で一致すれば、どの慣性系でも成り立ちます。

  曲がった時空でも、自由落下する系の狭い範囲では特殊相対論が成り立つ（等価原理）ので、$eta^(mu nu)$を$g^(mu nu)$に置きかえた式が、どの座標でも成り立ちます。
]

#definition(title: [定義　完全流体のエネルギー運動量テンソル])[
  静止系でエネルギーの密度が$rho$、圧力が向きによらず$p$で、粘性（流れをずらす向きの力）も熱の流れもない流体を、完全流体（perfect fluid）と呼びます。そのエネルギー運動量テンソル
  $ T^(mu nu) = (rho + p) u^mu u^nu + p g^(mu nu) $
  を、#strong[完全流体のエネルギー運動量テンソル]（energy-momentum tensor of a perfect fluid）と呼びます。$p = 0$がちりです。
]

#zu("1.2", fig12, [左：エネルギー運動量テンソルの成分の意味（$c = 1$では$T^(0 i) = T^(i 0)$）。右：完全流体の静止系では、対角にエネルギーの密度$rho$と圧力$p$が並び、ほかは0になる。])

#readeq[
  - #strong[成分の意味]：静止系では、図1.2の右のように対角だけが残ります。$rho$は粒子の静止エネルギーだけでなく、ばらばらな運動のエネルギーもふくみます。
  - #strong[トレース]：$u_mu u^mu = -1$、$g_(mu nu) g^(mu nu) = 4$から、$T^mu""_mu = g_(mu nu) T^(mu nu) = -(rho + p) + 4 p = -rho + 3 p$です。どの系でも同じ値です。
  - #strong[単位]：SIでは、$rho$はエネルギーの密度（J/m³）で、圧力の単位Pa（= N/m²）もJ/m³と同じです。$c = 1$の$p slash rho$は単位のない数で、物質がどれだけ「相対論的」かを表します。
  - #strong[確かめ]：運動量の密度は$T^(0 i) = (rho + p) gamma^2 v^i$です。ゆっくり動くとき（$v << 1$）は$gamma approx 1$なので、$(rho + p) v^i$になります。$p << rho$のふつうの物質では$rho v^i$で、ニュートン力学の「質量の密度$times$速度」に戻ります。
]

#example("read-1",split:false,title: [いろいろな物質の$p slash rho$])[
  光よりずっと遅い粒子では、1~つの粒子の$bold(p) dot bold(v)$は$m v^2$で、エネルギーの密度はほぼ静止エネルギーの$rho approx n m$です。

  ステップ3の式から、$p slash rho approx chevron.l v^2 chevron.r slash 3$です。室温の空気の分子は$chevron.l v^2 chevron.r approx (500 "m/s")^2$なので、$c = 3.0 times 10^8$~#box[m/s]で割って
  $ p / rho approx (5.0 times 10^2)^2 / (3 times (3.0 times 10^8)^2) approx 9 times 10^(-13) $
  です。太陽の中心（質量の密度$1.5 times 10^5 space "kg/m"^3$、圧力$2.5 times 10^16$~Pa）でも
  $ p / rho = (2.5 times 10^16) / (1.5 times 10^5 times (3.0 times 10^8)^2) approx 1.9 times 10^(-6) $
  です。一方、光の粒子（光子）では$|bold(p)| = $エネルギー、#h(1.2pt)$|bold(v)| = 1$なので、$bold(p) dot bold(v)$はエネルギーそのもので、$p = rho slash 3$です。

  光の気体では$T^mu""_mu=-rho+3 p=0$となり、電磁場のトレースと一致します。ふつうの物質では、テンソルの大きさを見積もるときに圧力を無視してちりとみなせます。ただし、ステップ5で見るように圧力差による力は残ります。初期の宇宙を満たす光や中性子星の中心では、圧力自体も$rho$と同程度です。
]

#part[保存の式]

#step(5, [平らな時空で、ゆっくりした流れ])[
  慣性系の保存の式$partial_mu T^(mu nu) = 0$に、完全流体の$T^(mu nu)$を入れます。流れがゆっくりで（$v << 1$）、圧力が小さい（$p << rho$）とき、それぞれの成分でいちばん大きな項を残すと
  $ T^(0 0) approx rho, quad T^(0 i) = T^(i 0) approx rho v^i, quad T^(i j) approx rho v^i v^j + p delta^(i j) $
  です。$nu = 0$の式は
  $ (partial rho) / (partial t) + partial_j (rho v^j) = 0 $
  で、質量の連続の式です。$nu = i$の式は
  $ partial_t (rho v^i) + partial_j (rho v^j v^i) + partial_i p = 0 $
  です。積の微分で左の2~項をばらすと、$v^i (partial_t rho + partial_j (rho v^j)) + rho (partial_t v^i + v^j partial_j v^i)$で、前半は連続の式から0です。残りは
  $ rho (partial_t v^i + v^j partial_j v^i) = -partial_i p $
  です。かっこの中は、流れに乗って動く流体の小さな部分の加速度です。時間$upright(d) t$のあいだに、その部分は$bold(v) upright(d) t$だけ動くので、速度の変化が
  $ bold(v)(t + upright(d) t, bold(x) + bold(v) upright(d) t) - bold(v)(t, bold(x)) approx (partial_t bold(v) + (bold(v) dot nabla) bold(v)) upright(d) t $
  になるからです。この式は、単位体積あたりの「質量$times$加速度$=$圧力の差による力」です。
]

#step(6, [曲がった時空の保存の式])[
  曲がった時空では、1~つの点Pの局所的に平らな座標（Pで自由落下する系にあたります）で考えます。

  Pでは$Gamma = 0$なので$nabla_mu T^(mu nu) = partial_mu T^(mu nu)$で、特殊相対論の保存の式から0です。#h(1.2pt)$nabla_mu T^(mu nu)$はテンソルなので、Pの1~つの座標で0なら、どの座標でも0です。Pはどの点でもよいので、どこでも0です。
]

#theorem(title: [定理　曲がった時空の保存の式])[
  重力の中の物質のエネルギー運動量テンソルは
  $ nabla_mu T^(mu nu) = partial_mu T^(mu nu) + Gamma^mu_(mu lambda) T^(lambda nu) + Gamma^nu_(mu lambda) T^(mu lambda) = 0 $
  を満たします。
]

#example("read-2",split:false,title: [重力の中で止まっている水])[
  時間によらない弱い重力の中で、止まっている流体を考えます。$nu = i$の式で、$T^(0 0) approx rho$にかかる$Gamma^i_(0 0) T^(0 0) approx rho partial_i Phi$が新しく加わる主な項です（ほかの$Gamma$の項は$p partial_i Phi$のように小さな量の積です）。流体は止まっているので、ステップ5の加速度は0で
  $ partial_i p = -rho partial_i Phi $
  です。圧力の差が、重力とつり合います。水の中で上向きに$z$をとると、SIでは$Phi = g z slash c^2$、$rho$は（質量の密度）$times c^2$なので、$upright(d) p slash upright(d) z = -rho_"水" g$です。

  深さ10~mでは、圧力が$1.0 times 10^3 times 9.8 times 10 approx 9.8 times 10^4$~Pa、ほぼ1気圧ふえます。
]

#misread[
  「観測者が測るエネルギーの密度は、どの観測者でも同じ」は誤りです。動いて見える系で測る$T^(0 0)$は、$gamma^2 rho_0$のように変わります。

  どの系で計算しても同じなのは、流体の静止系で測った値$rho = T^(mu nu) u_mu u_nu$（$u^mu$は流体の4#sym.wj;元速度）です。
]

#summary[物質のエネルギーと運動量の密度と流れは、テンソル$T^(mu nu)$にまとまります。\ 保存の式$nabla_mu T^(mu nu) = 0$は、重力の中の流れの運動方程式をふくみます。]

#exercise("E1-0", [逆向きに流れるちり],kind:[例題])[
同じ静止エネルギー密度$rho_0$のちりが2組あります。互いに衝突せず、観測者から見て$x$#sym.wj;方向に速度$+0.6$と$-0.6$で流れています。

$c=1$とします。全体の$T^(0 0)$、$T^(0 x)$、$T^(x x)$を求め、この系で圧力が等方的かどうかを調べてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  ちりの成分を計算します（$c = 1$）。静止系で数密度$n_0$、エネルギーの密度$rho_0$のちりが、$x$の向きに速さ0.6で動いて見える系を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$N^0$、$N^1$、$T^(0 0)$、$T^(0 1)$、$T^(1 1)$を求めなさい。],
    [(2)　（1）の成分を使って、$T^(mu nu) u_mu u_nu = rho_0$を確かめなさい。],
    [(3)　この系で$T^mu""_mu$を計算し、静止系の値$-rho_0$と同じであることを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  完全流体を、動いて見える系で調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　静止系で$rho$、$p$の完全流体が、$x$の向きに速さ$v$で動いて見える系で、$T^(0 0)$、$T^(0 1)$、$T^(1 1)$、$T^(2 2)$を求めなさい。],
    [(2)　光の気体（$p = rho slash 3$）が速さ0.6で動いて見えるとき、$T^(0 0)$は静止系の$rho$の何倍ですか。],
    [(3)　ばらばらな向きの単位ベクトル$bold(e)$について、$chevron.l e_x^2 chevron.r = 1 slash 3$である理由を説明しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  保存の式を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ちり（$T^(mu nu) = rho_0 u^mu u^nu$）で、#h(1.2pt)$partial_mu (rho_0 u^mu) = 0$を使い、平らな時空の$partial_mu T^(mu nu) = 0$から$u^mu partial_mu u^nu = 0$を導きなさい。粒子はどう動きますか。],
    [(2)　曲がった時空で、同じように$nabla_mu T^(mu nu) = 0$から$u^mu nabla_mu u^nu = 0$が出ます。これが測地線方程式であることを示しなさい（$u^mu partial_mu = upright(d) slash upright(d) tau$）。],
    [(3)　弱く時間によらない重力の中を、流体がゆっくり動きます。保存の式で$nu=i$とし、次の運動方程式を導きなさい。
      $ rho (partial_t v^i + v^j partial_j v^i) = -partial_i p - rho partial_i Phi $
      クリストッフェル記号を含む項のうち、$Gamma^i_(0 0) T^(0 0)$だけを残します。],
  )
]

#deepdive[
  局所的な保存則$nabla_mu T^(mu nu)=0$から、宇宙全体で物質のエネルギーが一定だと結論できるでしょうか。ベクトルの場合と比べます。$g$を計量の行列式とすると、ベクトルの共変発散は
  $ nabla_mu V^mu = frac(1,sqrt(abs(g))) partial_mu (sqrt(abs(g)) V^mu) $
  です。これが0なら、閉じた境界を通る正味の流れは0です。ところがテンソルにはもう1つ添字があるため、
  $ nabla_mu T^(mu nu)=frac(1,sqrt(abs(g))) partial_mu (sqrt(abs(g)) T^(mu nu)) + Gamma^nu_(mu lambda) T^(mu lambda) $
  となります。右辺の最後の項が残るので、物質だけを取り出して全体のエネルギーが一定とはいえません。

  膨張する宇宙で光のエネルギーが減っていくこと（#box[第9節]）は、その例です。圧力が$rho$と同じ程度になる中性子星そのものは、#box[第58巻]#sym.wj;#box[第7節]「白色矮星と中性子星」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ちりの数の流れ$N^mu$と$T^(mu nu)$を作り、成分の意味を説明できる], [ステップ1・2、図1.1、式を読む（ステップ2のあと）、確認問題1.1]),
  ([静止系の成分から、完全流体のエネルギー運動量テンソルを作れる], [ステップ3・4、手が止まりやすいところ、定義（完全流体のエネルギー運動量テンソル）、図1.2、#study-ref("read-1")[解説例「いろいろな物質の$p slash rho$」]、確認問題1.2]),
  ([保存の式から、連続の式と、圧力や重力による加速の式を導ける], [ステップ5・6、定理（曲がった時空の保存の式）、#study-ref("read-2")[解説例「重力の中で止まっている水」]、確認問題1.3]),
)

#nextsec([第2節　アインシュタイン方程式])[
  この節の$T^(mu nu)$を源にして、時空の曲がり方を決める方程式を作ります。保存の式$nabla_mu T^(mu nu) = 0$と、#box[第47巻]の縮約したビアンキの恒等式が、方程式の形をほとんど決めてしまいます。
]
]
