#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.2：平均の密度 ρ（kg/m³）と、その密度の物質の中の曲率半径 r_c = c/√(4πGρ)（黒の線と塗った点）、
// 天体の半径（白い点）。太陽 1.41e3（r_c 2.76e11、R 6.96e8）、地球 5.5e3（1.40e11、6.37e6）、
// 白色矮星（シリウスB）2.48e9（2.08e8、5.8e6）、中性子星 3.85e17（1.67e4、1.2e4）。両対数。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.5
  let sy = 0.42
  let y0 = 3
  let P(lx, ly) = (lx * sx, (ly - y0) * sy)
  line(P(0, 3), P(19.3, 3), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line(P(0, 3), P(0, 13.6), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content(P(19.4, 3), anchor: "west", lab(size: 8pt)[密度 kg/m³])
  content(P(0, 13.7), anchor: "south", lab(size: 8pt)[長さ m])
  for e in (0, 3, 6, 9, 12, 15, 18) {
    line(P(e, 3), (e * sx, -0.08), stroke: 0.5pt + c.sub)
    content((e * sx, -0.12), anchor: "north", lab(size: 7.5pt)[$10^(#e)$])
  }
  for e in (3, 5, 7, 9, 11, 13) {
    line(P(0, e), (-0.08, (e - y0) * sy), stroke: 0.5pt + c.sub)
    content((-0.12, (e - y0) * sy), anchor: "east", lab(size: 7.5pt)[$10^(#e)$])
  }
  let lc = calc.log(1.036e13, base: 10)
  line(P(0, lc), P(19, lc - 9.5), stroke: 1.2pt + c.ink)
  content(P(6.2, lc - 3.1 + 0.35), anchor: "south-west", lab(size: 8pt)[曲率半径$c slash sqrt(4 pi G rho)$])
  let objs = (
    ([太陽], 1.41e3, 6.96e8, "east"), ([地球], 5.5e3, 6.37e6, "west"),
    ([白色矮星], 2.48e9, 5.8e6, "east"), ([中性子星], 3.85e17, 1.2e4, "east"),
  )
  for (nm, rho, R, side) in objs {
    let lx = calc.log(rho, base: 10)
    let lr = lc - lx / 2
    let lR = calc.log(R, base: 10)
    line(P(lx, lr), P(lx, lR), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    circle(P(lx, lR), radius: 0.08, fill: white, stroke: 0.8pt + c.blue)
    circle(P(lx, lr), radius: 0.07, fill: c.ink, stroke: none)
    let dx = if side == "east" { -0.15 } else { 0.15 }
    if lx > 15 {
      content((lx * sx - 0.1, (lR - y0) * sy - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.blue)[#nm])
    } else {
      content((lx * sx + dx, (lR - y0) * sy), anchor: side, lab(size: 8pt, fill: c.blue)[#nm])
    }
  }
  circle((12.2 * sx, (12.6 - y0) * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((12.5 * sx, (12.6 - y0) * sy), anchor: "west", lab(size: 8pt)[物質の中の曲率半径])
  circle((12.2 * sx, (11.8 - y0) * sy), radius: 0.08, fill: white, stroke: 0.8pt + c.blue)
  content((12.5 * sx, (11.8 - y0) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[天体の半径])
})

// 図2.1：方程式の形が決まる道すじ。物質の側（保存の式）と曲率の側（ビアンキの恒等式）が、
// 発散が0のテンソルどうしとして結ばれ、比例定数をニュートン極限で決める。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(pos, w, body, col) = {
    let (x, y) = pos
    rect((x - w / 2, y - 0.32), (x + w / 2, y + 0.32), fill: col, stroke: 0.6pt + c.line, radius: 0.08)
    content((x, y), lab(size: 8pt, body))
  }
  bx((1.3, 1.1), 2.4, [物質$T^(mu nu)$], c.orange-l)
  bx((1.3, -0.1), 2.4, [曲率$R^(mu nu)$、$g^(mu nu) R$], c.blue-l)
  bx((5.2, 1.1), 2.6, [$nabla_mu T^(mu nu) = 0$], c.orange-l)
  bx((5.2, -0.1), 2.6, [$nabla_mu G^(mu nu) = 0$], c.blue-l)
  bx((9.0, 0.5), 2.6, [$G^(mu nu) = kappa T^(mu nu)$], c.green-l)
  bx((12.9, 0.5), 2.0, [$kappa = 8 pi G$], c.green-l)
  arr((2.6, 1.1), (3.8, 1.1), color: c.orange)
  arr((2.6, -0.1), (3.8, -0.1), color: c.blue)
  content((3.2, 1.2), anchor: "south", lab(size: 7.5pt, fill: c.sub)[第1節])
  content((3.2, 0.0), anchor: "south", lab(size: 7.5pt, fill: c.sub)[ビアンキ])
  arr((6.6, 1.0), (7.6, 0.62), color: c.green)
  arr((6.6, 0.0), (7.6, 0.38), color: c.green)
  arr((10.4, 0.5), (11.8, 0.5), color: c.green)
  content((11.1, 0.6), anchor: "south", lab(size: 7.5pt, fill: c.sub)[ニュートン])
})

#opener(no: 2, title: [アインシュタイン方程式], subtitle: [物質が、時空の曲がり方を決める])

#goals(time: [80〜100分],
  [保存の式と縮約したビアンキの恒等式から、物質と結ぶ曲率のテンソルが#strong[アインシュタインテンソル]に決まることを説明できる],
  [ニュートン極限で比例定数を決め、#strong[アインシュタイン方程式] $G_(mu nu) = 8 pi G T_(mu nu)$を導ける],
  [トレースを逆にした形から、真空では$R_(mu nu) = 0$になることと、圧力も重力の源になることを示し、物質の中の曲率の大きさを見積もれる],
)

#prereq[#box[第1節]（完全流体のエネルギー運動量テンソル、保存の式）、#box[第17巻]#sym.wj;#box[第9節]（ポアソン方程式）、#box[第47巻]#sym.wj;#box[第8節]（リッチテンソル、スカラー曲率、縮約したビアンキの恒等式）、#box[第48巻]#sym.wj;#box[第5節]（ニュートン極限、潮汐力と曲率）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]で、物質の量をエネルギー運動量テンソル$T^(mu nu)$にまとめました。この節では、$T^(mu nu)$が時空の計量をどう決めるかを表す方程式を作ります。

手がかりはニュートンの重力の式$nabla^2 Phi=4 pi G rho$です。左辺はポテンシャルの2~階微分です。#box[第48巻]のニュートン極限で見たように、ポテンシャルは計量の時間成分$g_(0 0)$に現れます。

相対論では、右辺の密度に代えて$T^(mu nu)$を使います。左辺にも同じ数の添字が必要です。計量の2~階微分を含む曲率から、どのテンソルを選べばよいでしょうか。

この問いをたどって、アインシュタインが1915~年に導いた方程式を組み立てます。

#recall(src: [#box[第1節]、#box[第17巻]#sym.wj;#box[第9節]、#box[第47巻]#sym.wj;#box[第8節]、#box[第48巻]#sym.wj;#box[第5節]])[
  - 保存の式（#box[第1節]）：物質のエネルギー運動量テンソルは対称なテンソルで、保存の式$nabla_mu T^(mu nu) = 0$を満たします。完全流体では
    $ T^(mu nu) = (rho + p) u^mu u^nu + p g^(mu nu) $
    で、トレースは$T = T^mu""_mu = -rho + 3 p$です。
  - ポアソン方程式（#box[第17巻]#sym.wj;#box[第9節]）：電荷の密度$rho_"e"$の静電ポテンシャルは$nabla^2 phi = -rho_"e" slash epsilon_0$を満たしました。クーロンの法則の$1 slash (4 pi epsilon_0)$を万有引力の$-G$（引力なので符号が逆）に、電荷を質量に置きかえると、重力のポテンシャルは$nabla^2 Phi = 4 pi G rho$を満たします（$rho$は質量の密度）。
  - リッチテンソルとスカラー曲率（#box[第47巻]#sym.wj;#box[第8節]）：曲率テンソルを縮約したリッチテンソル$R_(nu beta) = R^mu""_(nu mu beta)$は対称で、スカラー曲率は$R = g^(nu beta) R_(nu beta)$です。どんな計量でも、縮約したビアンキの恒等式
    $ nabla_mu (R^(mu nu) - 1 / 2 g^(mu nu) R) = 0 $
    が成り立ちます。計量の共変微分は0（#h(1.2pt)$nabla g = 0$）です。
  - 潮汐力と曲率（#box[第48巻]#sym.wj;#box[第5節]）：重力が弱く時間によらないとき、$R^i""_(0 j 0) = partial_i partial_j Phi$でした。$R^0""_(0 0 0) = 0$（後ろの2~つの添字について反対称）なので、縮約すると$R_(0 0) = R^i""_(0 i 0) = nabla^2 Phi$です。
]

#part[方程式の形を決める]

#step(1, [左辺に置けるもの])[
  ポアソン方程式にならって、方程式を「曲率からできるテンソル$= kappa T^(mu nu)$」の形にします（$kappa$は定数）。

  左辺は、$T^(mu nu)$と同じく上の添字を2~つもつ対称なテンソルで、計量とその1~階・2~階微分からでき、2~階微分については1~次（ポアソン方程式の$nabla^2$と同じ）でなければなりません。

  このようなテンソルは、リッチテンソル$R^(mu nu)$と、スカラー曲率に計量をかけた$g^(mu nu) R$の組み合わせだけです（この巻では証明しません。微分をふくまない$g^(mu nu)$そのものも置けますが、深追い注意で扱います）。そこで
  $ a R^(mu nu) + b g^(mu nu) R = kappa T^(mu nu) $
  とおきます（$a$、$b$は定数）。
]

#step(2, [保存の式と両立させる])[
  両辺の共変発散をとります。右辺は、保存の式から0です。左辺は、縮約したビアンキの恒等式から$nabla_mu R^(mu nu) = (1 slash 2) nabla^nu R$（#h(1.2pt)$nabla^nu = g^(nu lambda) nabla_lambda$）で、#h(1.2pt)$nabla g = 0$なので
  $ a nabla_mu R^(mu nu) + b g^(mu nu) nabla_mu R = (a / 2 + b) nabla^nu R $
  です。もし$a slash 2 + b != 0$なら、#h(1.2pt)$nabla^nu R = 0$で、$R$は時空のどこでも同じ値でなければなりません。ところが、方程式のトレース（$g_(mu nu)$をかけて足したもの、$g_(mu nu) g^(mu nu) = 4$）は$(a + 4 b) R = kappa T$なので、$T = -rho + 3 p$もどこでも同じ値になってしまいます。

  たとえば圧力を無視できる星では、内部で$T approx -rho$、外の真空で$T=0$です。この違いを許すには$b=-a slash 2$が必要です。左辺は$a (R^(mu nu)-(1 slash 2)g^(mu nu)R)$となります。

  $a$は$kappa$にまとめて、$a = 1$とします。
]

#definition(title: [定義　アインシュタインテンソル])[
  リッチテンソルとスカラー曲率から作った対称なテンソル
  $ G^(mu nu) = R^(mu nu) - 1 / 2 g^(mu nu) R $
  を、#strong[アインシュタインテンソル]（Einstein tensor）と呼びます。どんな計量でも$nabla_mu G^(mu nu) = 0$です。
]

#zu("2.1", fig21, [方程式の形が決まる道すじ。物質の側の保存の式と、曲率の側のビアンキの恒等式が、発散が0のテンソルどうしとして結ばれ、比例定数はニュートン極限で決まる。])

#stuck[
  #qa(
    [ポアソン方程式に近い$R^(mu nu) = kappa T^(mu nu)$では、なぜいけないのですか。],
    [ステップ2で$a = 1$、$b = 0$の場合です。両辺の発散をとると$(1 slash 2) nabla^nu R = 0$なので$R$は一定、トレースから$T$も一定になり、密度が場所によって違う物質を扱えません。#h(1.2pt)$-(1 slash 2) g^(mu nu) R$の項は、保存の式と両立させるために必要です。],
  )
]

#part[比例定数を決める]

#step(3, [トレースを逆にした形])[
  添字を下げると、アインシュタイン方程式は
  $ R_(mu nu) - 1 / 2 g_(mu nu) R = kappa T_(mu nu) $
  です。両辺を$g^(mu nu)$で縮約します。時空は4~次元なので$g^(mu nu) g_(mu nu)=4$です。左辺の第2~項は$-2R$となり、
  $ R - 2 R = -R = kappa T, quad "つまり" quad R = -kappa T $
  です。これをもとの式に戻すと
  $ R_(mu nu) = kappa (T_(mu nu) - 1 / 2 g_(mu nu) T) $
  です。リッチテンソルが物質から直接決まる形です（かっこの中のトレースは$-T$で、もとの$T$と符号が逆なので、トレースを逆にした形と呼びます）。
]

#step(4, [ニュートン極限])[
  重力が弱く時間によらず、物質がゆっくり動き、圧力が小さいとします。#box[第1節]のとおり、いちばん大きいのは$T^(0 0) approx rho$です。

  添字を下げるときは$g_(0 0) approx -1$を2~回かけるので$T_(0 0) approx rho$で、トレースは$T approx -rho$です。ステップ3の式の$(0 0)$#sym.wj;成分は
  $ R_(0 0) = kappa (rho - 1 / 2 (-1)(-rho)) = kappa / 2 rho $
  です。左辺は「思い出そう」の$R_(0 0) = nabla^2 Phi$なので、#h(1.2pt)$nabla^2 Phi = (kappa slash 2) rho$です。これがニュートンの$nabla^2 Phi = 4 pi G rho$と一致するのは、$kappa = 8 pi G$のときです。
]

#definition(title: [定義　アインシュタイン方程式])[
  時空の計量と物質のエネルギー運動量テンソルを結ぶ
  $ G_(mu nu) = R_(mu nu) - 1 / 2 g_(mu nu) R = 8 pi G T_(mu nu) $
  を、#strong[アインシュタイン方程式]（Einstein equation）と呼びます（$c = 1$。SIでは右辺は$8 pi G T_(mu nu) slash c^4$）。

  トレースを逆にした形$R_(mu nu) = 8 pi G (T_(mu nu) - (1 slash 2) g_(mu nu) T)$と同じ内容です。
]

#readeq[
  - #strong[意味]：左辺は計量とその微分だけで決まる時空の曲がり、右辺は物質です。物質が時空の曲がり方を決め、時空の曲がり方が物質の動き方（測地線）を決めます。
  - #strong[符号]：#box[第48巻]の間隔の式は$upright(d)^2 xi^i slash upright(d) t^2 = -R^i""_(0 j 0) xi^j$でした。右辺の係数の対角成分の和は$-R_(0 0) = -4 pi G rho$で、負です。正のエネルギーは、近くを落ちる物体の間隔を、平均として縮める向き（引力）にはたらきます。
  - #strong[単位]：SIの比例定数は$8 pi G slash c^4 approx 2.1 times 10^(-43)$~#box[m/J]です。$1 space "J/m"^3$のエネルギーの密度がつくる曲率（単位1/m²）は、$10^(-43)$程度です。時空はとても「硬い」のです。
  - #strong[確かめ]：ステップ4のとおり、弱い重力ではニュートンの重力に戻ります。
]

#part[真空と圧力]

#step(5, [真空のアインシュタイン方程式])[
  物質のない場所では$T_(mu nu) = 0$で、トレースも0なので、ステップ3の式は
  $ R_(mu nu) = 0 $
  です。星や地球の外の時空を決めるのは、この式です。$R_(mu nu)$は対称なので、成分は10~個あります。縮約したビアンキの恒等式（4~つの式）が自動的に成り立つので、独立な式は6~個です。

  計量の成分も10~個ですが、4~つ分は座標の選び方（4~つの関数）で変えられるので、式で決める成分も6~個で、数が合います。
]

#example("read-3",split:false,title: [圧力も重力の源になる])[
  止まっている完全流体の中で、$g_(0 0) approx -1$とし、$T_(0 0) = rho$、$T = -rho + 3 p$を入れると
  $ R_(0 0) = 8 pi G (rho - 1 / 2 (-1)(-rho + 3 p)) = 8 pi G (rho + (-rho + 3 p) / 2) = 4 pi G (rho + 3 p) $
  です。静止系の$R_(0 0)$を決めるのは$rho+3p$です。#box[第1節]の#study-ref("read-1")[解説例「いろいろな物質の$p slash rho$」]で見たように、ふつうの物質では$p << rho$なので、この和を$rho$で近似できます。

  光の気体では$p=rho slash 3$なので、$rho+3p=2 rho$です。同じエネルギー密度のちりと比べて、静止系の$R_(0 0)$は2~倍です。圧力差は物質を押しますが、圧力そのものも重力の源になります。
]

#example("read-4",split:false,title: [物質の中の曲率の大きさ])[
  密度$rho$の物質の中の曲率$R_(0 0) = 4 pi G rho slash c^2$（SI）から、曲率半径の目安$r_"c" = c slash sqrt(4 pi G rho)$を作ります。水（$rho = 1.0 times 10^3 space "kg/m"^3$）では
  $ r_"c" = (3.0 times 10^8) / sqrt(4 pi times 6.67 times 10^(-11) times 1.0 times 10^3) approx 3.3 times 10^11 "m" $
  で、太陽と地球の距離の2~倍ほどです。中性子星の平均の密度$3.9 times 10^17 space "kg/m"^3$では$r_"c" approx 1.7 times 10^4$~mで、星の半径（約12~km）と同じ程度になります（図2.2）。

  一様な球では$(R slash r_"c")^2 = 3 G M slash (R c^2)$で、星の表面での$|Phi| = G M slash (R c^2)$（#box[第48巻]#sym.wj;#box[第5節]）の3~倍です。
]

#zu("2.2", fig22, [物質の平均の密度と、その中の曲率半径$c slash sqrt(4 pi G rho)$（黒）、天体の半径（青の白丸）。点線が長いほど重力は弱い。中性子星では、曲率半径が星の大きさと同じ程度になる。])

#misread[
  「物質のない場所では、時空は平ら」は誤りです。真空で0になるのはリッチテンソル$R_(mu nu)$だけで、曲率テンソル$R^mu""_(nu alpha beta)$は0とはかぎりません。

  地球の外でも、#box[第48巻]の潮汐力（$R^i""_(0 j 0) = partial_i partial_j Phi != 0$）があります。ニュートン極限の真空で決まるのは、その対角成分の和$R_(0 0) = nabla^2 Phi = 0$のほうです。
]

#summary[保存の式と両立する曲率は$G_(mu nu) = R_(mu nu) - (1 slash 2) g_(mu nu) R$で、$G_(mu nu) = 8 pi G T_(mu nu)$です。\ 真空では$R_(mu nu) = 0$で、重力の源は$rho$だけでなく$rho + 3 p$です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  トレースを逆にした形を使います（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$G_(mu nu) = kappa T_(mu nu)$から、$R = -kappa T$と、$R_(mu nu) = kappa (T_(mu nu) - (1 slash 2) g_(mu nu) T)$を導き、ニュートン極限の$(0 0)$#sym.wj;成分から$kappa = 8 pi G$を決めなさい。],
    [(2)　光の気体だけがある時空（$p = rho slash 3$）では、スカラー曲率$R$が0になることを示しなさい。],
    [(3)　止まっている完全流体の中で、$g_(i j) approx delta_(i j)$として、空間の成分$R_(i j)$を$rho$と$p$で表しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  方程式の形を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla_mu R^(mu nu) = (1 slash 2) nabla^nu R$を使い、#h(1.2pt)$nabla_mu (a R^(mu nu) + b g^(mu nu) R) = (a slash 2 + b) nabla^nu R$を確かめなさい。],
    [(2)　2~次元では$R_(mu nu) = K g_(mu nu)$、$R = 2 K$でした。2~次元の時空でアインシュタイン方程式を考えると、物質についてどんなことが言えますか。],
    [(3)　対称な$4 times 4$のテンソルの独立な成分が10~個であることを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  大きさを見積もります（$G = 6.67 times 10^(-11) "N" dot "m"^2"/kg"^2$、$c = 3.0 times 10^8$~#box[m/s]）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$8 pi G slash c^4$を、#box[m/J]の単位で求めなさい。],
    [(2)　地球の平均の密度$5.5 times 10^3 space "kg/m"^3$で、曲率半径の目安$c slash sqrt(4 pi G rho)$を求めなさい。],
    [(3)　曲率半径が1~mになる密度は、何#box[kg/m³]ですか。],
  )
]

#deepdive[
  ステップ1で外した$g^(mu nu)$も、#h(1.2pt)$nabla g = 0$なので発散は0で、$G_(mu nu) + Lambda g_(mu nu) = 8 pi G T_(mu nu)$（$Lambda$は定数）も、保存の式と両立します。

  $Lambda$を宇宙定数、$Lambda g_(mu nu)$を宇宙項と呼びます。太陽系では宇宙項の影響はごく小さいものの、宇宙全体の膨張を考えるときには無視できません。#box[第9節]の深追い注意で扱います。

  #box[第58巻]#sym.wj;#box[第12節]「暗黒物質と暗黒エネルギー」で、観測と結びつけて扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([保存の式と縮約したビアンキの恒等式から、アインシュタインテンソルの形が決まることを説明できる], [ステップ1・2、定義（アインシュタインテンソル）、図2.1、手が止まりやすいところ、確認問題2.2]),
  ([ニュートン極限で比例定数を決め、アインシュタイン方程式を導ける], [ステップ3・4、定義（アインシュタイン方程式）、式を読む、確認問題2.1(1)]),
  ([真空では$R_(mu nu) = 0$になることと、圧力も重力の源になることを示し、物質の中の曲率の大きさを見積もれる], [ステップ5、#study-ref("read-3")[解説例「圧力も重力の源になる」]、#study-ref("read-4")[解説例「物質の中の曲率の大きさ」]、図2.2、よくある誤解、確認問題2.1(2)(3)・2.3]),
)

#nextsec([第3節　シュヴァルツシルト解])[
  真空のアインシュタイン方程式$R_(mu nu) = 0$を、球対称で時間によらない時空で解き、#box[第48巻]で使ったシュヴァルツシルト計量を導きます。
]
]
