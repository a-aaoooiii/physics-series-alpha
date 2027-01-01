#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let wavy(a, b, n: 6, amp: 0.08, col: c.orange) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let L = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  let (ux, uy) = ((x1 - x0) / L, (y1 - y0) / L)
  let pts = range(0, n * 12 + 1).map(i => {
    let s = i / (n * 12)
    let w = amp * calc.sin(2 * calc.pi * n * s)
    (x0 + ux * L * s - uy * w, y0 + uy * L * s + ux * w)
  })
  cetz.draw.line(..pts, stroke: (paint: col, thickness: 0.8pt))
}
// フェルミ粒子の線（矢印つき）
#let fl(a, b, col: c.blue) = {
  cetz.draw.line(a, b, stroke: (paint: col, thickness: 0.8pt))
  let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let d = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let L = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  cetz.draw.line((m.at(0) - 0.08 * d.at(0) / L, m.at(1) - 0.08 * d.at(1) / L), (m.at(0) + 0.08 * d.at(0) / L, m.at(1) + 0.08 * d.at(1) / L), stroke: (paint: col, thickness: 0.8pt), mark: (end: "stealth", fill: col, scale: 0.45))
}

// 図10.1：ミュー粒子の崩壊（時間は左から右）。(a) W ボソンのやりとり、(b) 低いエネルギーでは1点の相互作用に縮む。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a) W のやりとり
  let A = (1.2, 0.3)
  let B = (2.6, -0.5)
  fl((0, 0.3), A, col: c.green)
  fl(A, (2.4, 1.2), col: c.green)
  wavy(A, B, n: 5)
  fl(B, (3.8, 0.2))
  fl((3.8, -1.2), B)
  for p in (A, B) { circle(p, radius: 0.05, fill: c.ink, stroke: none) }
  content((-0.05, 0.3), anchor: "east", lab(size: 8pt, fill: c.green)[$mu^-$])
  content((2.45, 1.2), anchor: "west", lab(size: 8pt, fill: c.green)[$nu_mu$])
  content((3.85, 0.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$e^-$])
  content((3.85, -1.2), anchor: "west", lab(size: 8pt, fill: c.blue)[$overline(nu)_e$])
  content((1.75, -0.35), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$W^-$])
  content((1.9, -1.75), lab(size: 8pt, fill: c.ink)[(a) W ボソンのやりとり])
  // 矢印
  line((4.7, -0.1), (5.5, -0.1), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((5.1, -0.25), anchor: "north", lab(size: 8pt, fill: c.sub)[$q^2 << M_"W"^2$])
  // (b) 点の相互作用
  let P = (7.4, -0.1)
  fl((6.2, 0.3), P, col: c.green)
  fl(P, (8.3, 1.0), col: c.green)
  fl(P, (8.8, 0.0))
  fl((8.6, -1.1), P)
  circle(P, radius: 0.07, fill: c.ink, stroke: none)
  content((6.15, 0.3), anchor: "east", lab(size: 8pt, fill: c.green)[$mu^-$])
  content((8.35, 1.0), anchor: "west", lab(size: 8pt, fill: c.green)[$nu_mu$])
  content((8.85, 0.0), anchor: "west", lab(size: 8pt, fill: c.blue)[$e^-$])
  content((8.65, -1.1), anchor: "west", lab(size: 8pt, fill: c.blue)[$overline(nu)_e$])
  content((7.3, -0.25), anchor: "north-east", lab(size: 8pt, fill: c.ink)[$G_"F"$])
  content((7.5, -1.75), lab(size: 8pt, fill: c.ink)[(b) 1点の相互作用])
})

// 図10.2：コバルト60 の実験。(a) 実験：電子は原子核のスピン J と逆の向きに多く出る。(b) パリティ変換したもの：J は変わらず、電子の向きだけ逆になる（見られない）。
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(x0, up) = {
    circle((x0, 0), radius: 0.32, fill: c.blue.lighten(85%), stroke: (paint: c.blue, thickness: 0.6pt))
    content((x0, 0), lab(size: 8pt, fill: c.blue)[Co])
    line((x0, 0.34), (x0, 1.15), stroke: (paint: c.purple, thickness: 1.4pt), mark: (end: "stealth", fill: c.purple, scale: 0.6))
    content((x0 - 0.08, 1.2), anchor: "south-east", lab(size: 8pt, fill: c.purple)[$bold(J)$])
    // 電子の矢印：多い向きは長く3本、少ない向きは短く1本
    let many = if up { (65, 90, 115) } else { (245, 270, 295) }
    let few = if up { (270,) } else { (90,) }
    for a in many {
      let (cx, cy) = (calc.cos(a * 1deg), calc.sin(a * 1deg))
      let off = if a == 90 or a == 270 { 0.22 } else { 0.0 }
      line((x0 + 0.38 * cx + off, 0.38 * cy), (x0 + 1.25 * cx + off, 1.25 * cy), stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
    }
    for a in few {
      let (cx, cy) = (calc.cos(a * 1deg), calc.sin(a * 1deg))
      line((x0 + 0.38 * cx + 0.22, 0.38 * cy), (x0 + 0.75 * cx + 0.22, 0.75 * cy), stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
    }
  }
  panel(0, false)
  content((0.75, -1.15), anchor: "west", lab(size: 8pt, fill: c.green)[電子（多い）])
  content((0, -1.75), lab(size: 8pt, fill: c.ink)[(a) 実験：$bold(J)$と逆の向きに多い])
  line((2.0, 0), (3.2, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.6, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$hat(P)$])
  content((2.6, -0.17), anchor: "north", lab(size: 8pt, fill: c.sub)[$bold(p) -> -bold(p)$])
  panel(5.2, true)
  content((5.95, 1.15), anchor: "west", lab(size: 8pt, fill: c.green)[電子（多い）])
  content((5.2, -1.75), lab(size: 8pt, fill: c.ink)[(b) パリティ変換したもの（見られない）])
})

// 図10.3：ニュートリノのヘリシティと、P・C・CP。青は運動量、紫はスピン。
#let fig103 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cell(x0, y0, anti, pright, sright, name, ok) = {
    let col = if ok { c.green } else { c.sub }
    rect((x0 - 1.4, y0 - 0.55), (x0 + 1.4, y0 + 0.75), radius: 0.08, stroke: (paint: col, thickness: 0.6pt, dash: if ok { none } else { "dashed" }))
    circle((x0, y0), radius: 0.16, fill: if anti { c.orange.lighten(70%) } else { c.blue.lighten(70%) }, stroke: none)
    let pd = if pright { 1 } else { -1 }
    let sd = if sright { 1 } else { -1 }
    line((x0 + 0.2 * pd, y0 + 0.02), (x0 + 0.95 * pd, y0 + 0.02), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
    line((x0 - 0.3 * sd, y0 - 0.3), (x0 + 0.3 * sd, y0 - 0.3), stroke: (paint: c.purple, thickness: 1.3pt), mark: (end: "stealth", fill: c.purple, scale: 0.5))
    content((x0, y0 + 0.42), lab(size: 8pt, fill: col, name))
  }
  cell(0, 0, false, true, false, [$nu$・左巻き（ある）], true)
  cell(4.2, 0, false, false, false, [$nu$・右巻き（ない）], false)
  cell(0, -2.2, true, true, false, [$overline(nu)$・左巻き（ない）], false)
  cell(4.2, -2.2, true, false, false, [$overline(nu)$・右巻き（ある）], true)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((1.5, 0.1), (2.7, 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.1, 0.26), anchor: "south", lab(size: 8pt, fill: c.sub)[$hat(P)$])
  line((0, -0.65), (0, -1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((0.08, -1.0), anchor: "west", lab(size: 8pt, fill: c.sub)[$hat(C)$])
  line((1.3, -0.65), (2.9, -1.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((2.25, -0.95), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$hat(C) hat(P)$])
  content((6.0, 0.1), anchor: "west", lab(size: 8pt, fill: c.blue)[運動量])
  content((6.0, -0.32), anchor: "west", lab(size: 8pt, fill: c.purple)[スピン])
})

#opener(no: 10, title: [弱い相互作用], subtitle: [左と右を区別して、パリティを破る力を、W・Zボソンで読む])

#goals(time: [90〜110分],
  [低いエネルギーの#strong[弱い相互作用]を4~つの粒子の点の相互作用で表してミュー粒子の寿命を見積もり、それがWボソンのやりとりを低いエネルギーで見たものであることを説明できる],
  [コバルト60の実験と#strong[ヘリシティ]から、弱い相互作用がパリティと荷電共役を破ることを説明し、左巻きの成分のヘリシティの割合を求めて、$pi^+ -> e^+ nu_e$がおさえられるわけを説明できる],
  [フェルミ定数、微細構造定数、弱混合角から#strong[W・Zボソン]の質量を求め、中性カレントとW・Zボソンの発見を説明できる],
)

#prereq[#box[第56巻第8節]（β崩壊、ニュートリノ）、#box[第1節]（レプトン、4~つの相互作用）、#box[第2節]（崩壊幅、2体の崩壊）、#box[第3節]（パリティ変換、荷電共役）、#box[第7節]（伝搬関数）、#box[第8節]（結合定数）、#box[第50巻第3・4節]（ガンマ行列、ディラックスピノル）、#box[第30巻第3節]（エネルギー運動量関係）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

β崩壊やミュー粒子の崩壊は、強い力や電磁気の力による崩壊より何けたも遅く、#box[第1節]で見たように、低いエネルギーでの強さは$10^(-5)$ほどしかありません。

この力は、ほかの力にはない性質をもっています。鏡に映した世界と、もとの世界を区別するのです。

この節では、弱い相互作用を、4~つの粒子が1#sym.wj;点で作用する形で表して寿命を見積もり、それを伝えるWボソンが、左巻きの成分とだけ結合し、パリティを破ることを学びます。

最後に、W・Zボソンの質量を、測れる定数から求めます。

#recall(src: [#box[第56巻第8節]、#box[第1・2・3・7・8節]、#box[第50巻第3・4節]、#box[第30巻第3節]])[
  - β崩壊とニュートリノ（#box[第56巻第8節]）：原子核の外の中性子は$n -> p + e^- + overline(nu)_e$と、約880~秒の寿命で崩れます。フェルミの理論では、崩壊定数は、使えるエネルギー$Q$のおよそ5#sym.wj;乗に比例します。
  - レプトンと4~つの相互作用（#box[第1節]）：レプトンは電子・ミュー粒子・タウ粒子と、3~種類のニュートリノです。弱い相互作用はW#super[±]・Zボソンが伝え、低いエネルギーでの強さは$G_"F" m_p^2 approx 1.0 times 10^(-5)$ほどです。
  - 崩壊幅と2体の崩壊（#box[第2節]）：寿命は$tau = 1 slash Gamma$（$ℏ = 1$）で、秒に直すには$ℏ = 6.582 times 10^(-25)$~#box[GeV·s]を使います。止まった質量$M$の粒子が質量$m_1$と$m_2$の2~つに崩れるとき、粒子1のエネルギーは$E_1 = (M^2 + m_1^2 - m_2^2) slash (2 M)$です。
  - パリティ変換と荷電共役（#box[第3節]）：パリティ変換$hat(P)$では、運動量は向きが逆になり、スピンは変わりません。$hat(C)$は、運動量とスピンをそのままにして、粒子を反粒子に入れかえます。
  - 伝搬関数と結合定数（#box[第7・8節]）：質量$M$の粒子のやりとりの振幅は、結合の2#sym.wj;乗と伝搬関数$1 slash (q^2 + M^2)$の積に比例します。電磁気の結合定数は$e$で、$alpha = e^2 slash (4 pi)$です。
  - ガンマ行列とディラックスピノル（#box[第50巻第3・4節]）：ディラック表示では$gamma^0 = beta = "diag"(I, -I)$、$gamma^i = beta alpha_i$で、$alpha_i$は非対角のブロックに$sigma_i$を置いた行列です。正のエネルギーの解のスピノルは
    $ u = sqrt(E + m) mat(phi; (bold(sigma) dot bold(p)) phi slash (E + m)) $
    です（$phi$は2~成分の列ベクトル）。
  - エネルギー運動量関係（#box[第30巻第3節]）：$E^2 = p^2 + m^2$で、粒子の速さは$v = p slash E$です（$c = 1$）。
]

#part[点の相互作用とミュー粒子]

#step(1, [4~つの粒子が1#sym.wj;点で作用する])[
  1934~年、フェルミは、β崩壊$n -> p + e^- + overline(nu)_e$を、中性子・陽子・電子・ニュートリノの4~つの粒子が、1~つの点で作用する相互作用として表しました。

  電磁気では、電子2~本と光子1~本が1~つの頂点で結合し、その強さは単位のない$e$でした（#box[第8節]）。

  フェルミの理論の頂点は4~本の線をつなぎ、その強さはフェルミ定数（Fermi constant）
  $ G_"F" = 1.166 times 10^(-5) space "GeV"^(-2) $
  で表されます。$G_"F"$は単位をもつので、相互作用の強さは、かかわるエネルギー$E$をかけた単位のない数$G_"F" E^2$で決まり、エネルギーが低いほど弱くなります。

  陽子の質量でくらべた$G_"F" m_p^2 approx 1.0 times 10^(-5)$が、#box[第1節]の強さでした。
]

#definition(title: [定義　弱い相互作用])[
  β崩壊やミュー粒子の崩壊のように、ニュートリノがかかわったり、クォークやレプトンの種類が変わったりする反応を起こす相互作用を、#strong[弱い相互作用]（weak interaction）と呼びます。

  すべてのクォークとレプトンにはたらき、Wボソンの質量よりずっと低いエネルギーでは、フェルミ定数$G_"F"$の強さの、4~つの粒子の点の相互作用で表せます。
]

#step(2, [ミュー粒子の寿命])[
  ミュー粒子は、ほぼ100%が$mu^- -> e^- + overline(nu)_e + nu_mu$と崩れます。かかわるのはレプトンだけで、強い力の影響がないので、フェルミの理論をそのまま試せます。

  振幅は$G_"F"$に比例するので、崩壊幅は$G_"F"^2$に比例します。電子の質量を無視すると、ほかにエネルギーの尺度はミュー粒子の質量$m_mu$しかありません。

  $Gamma$の単位はGeV、$G_"F"^2$の単位はGeV#super[−4]なので、$Gamma$は$G_"F"^2 m_mu^5$に数をかけた形しかありえません。

  数の因子まで計算すると（3~つの粒子の状態の数を積分します。この巻では導きません）
  $ Gamma = (G_"F"^2 m_mu^5) / (192 pi^3) $
  です。$m_mu = 0.10566$~GeVを入れると
  $ Gamma = ((1.166 times 10^(-5))^2 times 0.10566^5) / (192 pi^3) "GeV" med approx 3.01 times 10^(-19) "GeV" $
  $ tau = ℏ / Gamma approx (6.582 times 10^(-25) "GeV·s") / (3.01 times 10^(-19) "GeV") approx 2.19 times 10^(-6) "s" $
  で、測った寿命$2.197 times 10^(-6)$~sとよく合います。#box[第56巻]で崩壊定数が$Q$の5#sym.wj;乗に比例したのも、#box[第2節]の確認問題でタウ粒子の寿命を質量の5#sym.wj;乗の比で見積もったのも、同じ理由です。
]

#step(3, [点の相互作用はWボソンのやりとり])[
  #box[第7節]で、質量$M$の粒子のやりとりの振幅は$g^2 slash (q^2 + M^2)$に比例しました。β崩壊やミュー粒子の崩壊で運ばれる4#sym.wj;元運動量は、大きくても0.1~GeVほどで、Wボソンの質量$M_"W" = 80.4$~GeVよりずっと小さいので
  $ g^2 / (q^2 + M_"W"^2) approx g^2 / M_"W"^2 $
  と、運動量によらない定数になります。運動量によらないことは、場所で見ると、やりとりが1#sym.wj;点で起こることです（到達距離$1 slash M_"W" approx 2.5 times 10^(-3)$~fmは、ほとんど0です）。

  フェルミの点の相互作用は、Wボソンのやりとりを、低いエネルギーで見たものだったのです（図10.1）。

  Wとの結合の約束（この巻では導きません）まで入れると
  $ G_"F" / sqrt(2) = g^2 / (8 M_"W"^2) $
  です。
]

#zu("10.1", fig101, [ミュー粒子の崩壊（時間は左から右）。（a）ミュー粒子がW#super[−]を出してミューニュートリノになり、W#super[−]が電子と反ニュートリノになる。（b）運ばれる運動量が$M_"W"$よりずっと小さいと、Wの線が縮んで、4~本の線が1#sym.wj;点で作用する形になる。])

#readeq[
  - #strong[弱いのは重いから]：$M_"W" = 80.4$~GeVを入れると
    $ g^2 = 4 sqrt(2) G_"F" M_"W"^2 approx 0.43, quad g approx 0.65 $
    で、低いエネルギーの$e = sqrt(4 pi slash 137) approx 0.30$の約2~倍です。結合はむしろ大きく、$G_"F"$が小さいのは、$M_"W"$が大きいからです（#box[第1節]のよくある誤解）。
  - #strong[単位]：$g$は単位のない数で、$g^2 slash M_"W"^2$は$G_"F"$と同じGeV#super[−2]です。
]

#part[パリティの破れとヘリシティ]

#step(4, [コバルト60の実験])[
  1956~年、リーとヤンは、強い力と電磁気の力ではパリティの保存がよく確かめられているのに、弱い相互作用では確かめられていないことに気づき、確かめる実験を提案しました。

  同じ年の末、ウーたちは、コバルト60の原子核のスピンを、約0.003~Kの低い温度で磁場の向きにそろえ、β崩壊$""^60"Co" -> ""^60"Ni"^* + e^- + overline(nu)_e$で出る電子の向きを数えました（発表は1957~年）。

  電子は、原子核のスピン$bold(J)$と逆の向きに多く出ました（図10.2）。

  パリティ変換では、電子の運動量$bold(p)$は向きが逆になり、スピン$bold(J)$は変わらないので、$bold(J) dot bold(p)$は符号を変えます。

  パリティが保存するなら、ある過程と、それをパリティ変換した過程は同じ確率で起こるので、電子が$bold(J)$と同じ向きに出る数と、逆の向きに出る数は等しくなるはずです。

  実験では等しくなかったので、弱い相互作用はパリティを保存しません。
]

#zu("10.2", fig102, [コバルト60の実験。（a）電子は、原子核のスピン$bold(J)$と逆の向きに多く出る。（b）パリティ変換すると、$bold(J)$は変わらず電子の運動量だけが逆になり、$bold(J)$の向きに多く出る（見られない）。])

#step(5, [運動の向きのスピン])[
  運動している粒子で、運動の向きのスピンの成分を考えます（#box[第50巻第4節]の手が止まりやすいところで、名前だけ出てきた量です）。

  パリティ変換では、運動量は逆になり、スピンは変わらないので、この成分は符号を変えます。
]

#definition(title: [定義　ヘリシティ])[
  粒子のスピン$bold(S)$の、運動量の向き$hat(bold(p)) = bold(p) slash abs(bold(p))$の成分$h = bold(S) dot hat(bold(p))$を、#strong[ヘリシティ]（helicity）と呼びます。

  スピン$1 slash 2$の粒子では$h = plus.minus 1 slash 2$で、$h = +1 slash 2$を右巻き、$h = -1 slash 2$を左巻きと呼びます。
]

#step(6, [ニュートリノは左巻き])[
  質量のある粒子では、それより速く動く慣性系から見ると運動量の向きが逆になるので、ヘリシティは見る人によって変わります。

  質量0の粒子は光の速さで動き、追いこせないので、ヘリシティはどの慣性系でも同じです。スピン$1 slash 2$のニュートリノは質量がとても小さく（#box[第56巻第8節]）、ほぼこの場合です。

  ゴールドハーバーたちは、ユウロピウム152の電子捕獲で出るニュートリノのヘリシティを測り、#h(1.2pt)$-1 slash 2$（左巻き）であることを1958~年に発表しました。

  反ニュートリノは$+1 slash 2$（右巻き）です。左巻きのニュートリノをパリティ変換すると右巻きのニュートリノに、$hat(C)$をほどこすと左巻きの反ニュートリノになりますが、どちらも見つかっていません。

  両方を続けた$hat(C) hat(P)$（CP変換）では右巻きの反ニュートリノになり、これは自然界にあります（図10.3）。

  Wボソンのやりとりは、パリティと荷電共役をそれぞれ最大に破りますが、CP変換ではほぼ変わりません。
]

#zu("10.3", fig103, [ニュートリノのヘリシティと、$hat(P)$・$hat(C)$・$hat(C) hat(P)$。青の矢印は運動量、紫の矢印はスピン。$hat(P)$は運動量だけを、$hat(C)$は粒子と反粒子だけを入れかえる。自然界にあるのは、左巻きのニュートリノと右巻きの反ニュートリノ（実線の枠）だけ。])

#step(7, [左巻きの成分だけにはたらく])[
  実験をまとめると、Wボソンは、ディラックの場$psi$のうち
  $ psi_"L" = (1 - gamma^5) / 2 psi, quad gamma^5 = ii gamma^0 gamma^1 gamma^2 gamma^3 $
  の部分とだけ結合します（1958~年に、ファインマンとゲルマン、スダルシャンとマーシャクが提案した形です。実験から決まった形で、この巻では理論から導きません）。

  この部分を、左巻きの成分と呼びます。ディラック表示では
  $ gamma^5 = mat(0, I; I, 0) $
  で（確認問題10.2）、$(gamma^5)^2 = I$なので、$(1 - gamma^5) slash 2$は2~回かけても変わりません。名前のわけを、#box[第50巻]のスピノルで確かめます。

  ヘリシティ$h$のスピノルは、$phi$を$(bold(sigma) dot hat(bold(p))) phi = 2 h phi$にとると（$bold(S) = bold(sigma) slash 2$です）、$p = abs(bold(p))$として
  $ u_h = sqrt(E + m) mat(phi; (2 h p) / (E + m) phi), quad (1 - gamma^5) / 2 u_h = sqrt(E + m) / 2 (1 - (2 h p) / (E + m)) mat(phi; -phi) $
  です（$gamma^5$は上と下の2~成分を入れかえます）。質量0なら$E = p$で、かっこの中は$h = -1 slash 2$で2、$h = +1 slash 2$で0です。

  質量0の粒子では、左巻きの成分はヘリシティ$-1 slash 2$の状態そのものです。

  質量$m$の粒子では、$phi^dagger phi = 1$とすると、この成分の2#sym.wj;乗の大きさは
  $ abs((1 - gamma^5) / 2 u_h)^2 = (E + m - 2 h p)^2 / (2 (E + m)) $
  です。$p^2 = (E - m)(E + m)$を使うと、2~つのヘリシティの和と差は
  $ ((E + m + p)^2 + (E + m - p)^2) / (2 (E + m)) = 2 E, quad ((E + m + p)^2 - (E + m - p)^2) / (2 (E + m)) = 2 p $
  なので、ヘリシティ$-1 slash 2$の割合は$(2 E + 2 p) slash (4 E) = (1 + v) slash 2$、#h(1.2pt)$+1 slash 2$の割合は$(1 - v) slash 2$です。
]

#theorem(title: [定理　左巻きの成分のヘリシティ])[
  速さ$v$の粒子の左巻きの成分は、ヘリシティ$-1 slash 2$を$(1 + v) slash 2$、#h(1.2pt)$+1 slash 2$を$(1 - v) slash 2$の割合でふくみます。Wボソンがつくる反粒子では、CP変換で結びつくので、ヘリシティの符号が入れかわります（質量0なら右巻きだけ）。
]

#example("read-10",split:false,title: [π#super[+]が電子に崩れにくいわけ])[
  止まった$pi^+$（スピン0）は、99.99%が$mu^+ + nu_mu$に崩れ、$e^+ + nu_e$に崩れるのは$1.23 times 10^(-4)$の割合だけです。

  電子のほうが軽く、使えるエネルギーは大きいのに、なぜでしょうか。

  2~つの粒子は逆向きに出て、運動の軸のまわりの軌道角運動量は0なので、2~つのスピンの軸の成分の和は0です。

  ニュートリノは左巻きなので、荷電レプトン$l^+$のスピンは、$l^+$自身の運動の向きと逆で、$l^+$も左巻きでなければなりません。

  定理から、Wがつくる反粒子が左巻きになる割合は$(1 - v) slash 2$で、#box[第2節]の2体の崩壊の式（$m_nu = 0$）から
  $ 1 - v = 1 - (m_pi^2 - m_l^2) / (m_pi^2 + m_l^2) = (2 m_l^2) / (m_pi^2 + m_l^2) $
  です。電子では$m_e^2$に比例して、とても小さくなります。この因子と、2~つの粒子の状態の数をすべて計算すると（この巻では導きません）、崩壊幅は$m_l^2 (m_pi^2 - m_l^2)^2$に比例し、比は
  $ Gamma(e^+ nu_e) / Gamma(mu^+ nu_mu) = (m_e / m_mu)^2 ((m_pi^2 - m_e^2) / (m_pi^2 - m_mu^2))^2 = (0.511 / 105.66)^2 times (19479.5 / 8315.7)^2 approx 1.28 times 10^(-4) $
  です（$m_pi = 139.57$~MeV）。測定値との4%ほどの差は、光を出す過程などの補正で説明されます。
]

#part[W・Zボソン]

#step(8, [電弱の統一とWの質量])[
  1961〜68~年に、グラショウ、ワインバーグ、サラムは、電磁相互作用と弱い相互作用を、SU（2）×U（1）という群の1~つの非可換ゲージ理論（電弱理論）にまとめました。

  そこでは、電荷$e$とWの結合$g$が、弱混合角（ワインバーグ角）$theta_"W"$で
  $ e = g sin theta_"W" $
  と結びつきます。ステップ3の式に$g^2 = 4 pi alpha slash sin^2 theta_"W"$を入れると
  $ M_"W"^2 = (sqrt(2) g^2) / (8 G_"F") = (pi alpha) / (sqrt(2) G_"F" sin^2 theta_"W") $
  です。$sin^2 theta_"W"$は、ニュートリノの散乱などから約0.23と測られました。$alpha$は、Wの質量のあたりのエネルギーでの値$1 slash 128$（#box[第9節]ステップ3）を使い、$sin^2 theta_"W" = 0.231$とすると
  $ M_"W" = sqrt((pi slash 128) / (sqrt(2) times 1.166 times 10^(-5))) "GeV" / sqrt(0.231) approx (38.58 "GeV") / 0.4806 approx 80.3 "GeV" $
  です。測った値は80.4~GeVです。
]

#definition(title: [定義　W・Zボソン])[
  弱い相互作用を伝える、スピン1のゲージ粒子を、#strong[W・Zボソン]（W and Z bosons）と呼びます。

  電荷$plus.minus 1$のW#super[+]・W#super[−]（質量80.4~GeV）は電荷の変わる反応（β崩壊など）を、電荷0のZ（質量91.2~GeV）は電荷の変わらない反応を伝えます。
]

#step(9, [中性カレントと発見])[
  電弱理論は、電荷0のZボソンも予言し、その質量は$M_"Z" = M_"W" slash cos theta_"W"$です（#box[第11節]で、ヒッグス機構から導きます）。

  $sin^2 theta_"W" = 0.231$では$cos theta_"W" = 0.877$で、$M_"Z" approx 80.3 slash 0.877 approx 91.6$~GeVです（測った値は91.2~GeV）。Zのやりとりでは電荷が変わらないので、ニュートリノがニュートリノのまま、電子や原子核とはね返ります（中性カレント）。

  Wとちがって、Zは、電荷をもつクォークやレプトンでは右巻きの成分とも結合します。ただし、左巻きと強さがちがうので、パリティはやはり破れます。

  1973~年、CERNの泡箱ガルガメルで、ニュートリノがミュー粒子を出さずに反応する事象が見つかり、中性カレントが確かめられました。

  1983~年には、CERNの陽子と反陽子の衝突で、WとZそのものが、予言どおりの質量で見つかりました。

  Zが1~種類のニュートリノの対に崩れる部分幅は、$Gamma = G_"F" M_"Z"^3 slash (12 sqrt(2) pi) approx 166$~MeVです（この巻では導きません。高い次の補正を入れると167~MeV）。

  #box[第2節]では、167~MeVを使って、ニュートリノの種類が3~つであることを確かめました。
]

#readeq[
  - #strong[$g^2 slash e^2 = 1 slash sin^2 theta_"W" approx 4.3$]：#box[第7節]の#study-ref("read-7")[解説例「低いエネルギーで弱い力が弱く見えるわけ」]で使った比です。$q$が$M_"W"$と同じくらいの高いエネルギーでは、伝搬関数のおさえがなくなり、弱い相互作用は電磁相互作用と同じほどの強さになります。
  - #strong[1~つの理論の2~つの顔]：低いエネルギーで弱く見えることも、パリティを破ることも、Wが重いことと、左巻きの成分とだけ結合することから来ています。
]

#stuck[
  #qa(
    [ニュートリノにも小さな質量があるなら（#box[第12節]）、右巻きのニュートリノもできるのですか。],
    [できますが、割合は$(1 - v) slash 2 approx m^2 slash (4 E^2)$で、$m = 1$~eV、$E = 1$~MeVなら$10^(-13)$ほどです。測れないほど小さいので、ふつうは左巻きだけと考えてかまいません。],
  )
  #qa(
    [$G_"F" slash sqrt(2)$や$8$の因子は、どこから来るのですか。],
    [Wとレプトンの結合を$g slash (2 sqrt(2))$と書く約束と、$(1 - gamma^5)$の因子の数え方から来ます。この巻では導きませんが、大事なのは$G_"F"$が$g^2 slash M_"W"^2$に比例することです。],
  )
]

#misread[
  「π#super[+]が電子に崩れにくいのは、使えるエネルギーが小さいから」は誤りです。電子のほうが軽いので、使えるエネルギーはむしろ大きくなります。

  崩れにくいのは、電子がほぼ光の速さで出るため、角運動量の保存が求める左巻きの陽電子が、Wからほとんどつくられないからです。
]

#summary[弱い相互作用は、Wボソンのやりとりで、低いエネルギーでは点の相互作用です。\ パリティと荷電共役を破り、Wは左巻きの成分とだけ結合します。]

#exercise("E10-0", [逆向きのヘリシティを数える],kind:[例題])[
速さの等しい電子を、ヘリシティの正負で同数ずつ用意します。左巻きの成分だけを選ぶと、正のヘリシティの電子の数は負のヘリシティの電子の数の9#sym.wj;分の1でした。ほかの条件が同じなら、速さは光速の何倍ですか。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  フェルミの理論を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　自然単位系で、$Gamma = G_"F"^2 m_mu^5 slash (192 pi^3)$の両辺の単位がそろっていることを確かめなさい。],
    [(2)　ミュー粒子の寿命を測った値$2.197 times 10^(-6)$~sと$m_mu = 0.10566$~GeVから、フェルミ定数を求めなさい。],
    [(3)　運ばれる4#sym.wj;元運動量の大きさが$q = 1$~GeVのとき、Wの伝搬関数$1 slash (q^2 + M_"W"^2)$は、点の相互作用の$1 slash M_"W"^2$から#box[#set text(cjk-latin-spacing: none);何%]ずれますか（$M_"W" = 80.4$~GeV）。],
  )
]

#exercise("s10.2", [10.2])[
  ヘリシティと左巻きの成分を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ディラック表示で$gamma^5 = ii gamma^0 gamma^1 gamma^2 gamma^3$を求め、$(gamma^5)^2 = I$を確かめなさい。],
    [(2)　β崩壊で出た運動エネルギー1.0~MeVの電子について、左巻きの成分にふくまれるヘリシティ$-1 slash 2$と$+1 slash 2$の割合を求めなさい。],
    [(3)　止まった$pi^+$が$mu^+ + nu_mu$に崩れるとき、$mu^+$の速さ$v$と$1 - v$を求め、$e^+ + nu_e$の場合の$1 - v$とくらべなさい（$m_pi = 139.57$~MeV、$m_mu = 105.66$~MeV、$m_e = 0.511$~MeV）。],
    [(4)　右巻きの反ニュートリノに$hat(P)$、$hat(C)$、$hat(C) hat(P)$をほどこすと、それぞれどんな状態になりますか。自然界にあるかどうかから、弱い相互作用が破る対称性を答えなさい。],
  )
]

#exercise("s10.3", [10.3])[
  W・Zボソンの質量と結合を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ8で、$alpha$を低いエネルギーの値$1 slash 137.0$にすると、$M_"W"$はいくらになりますか。測った値80.4~GeVとくらべ、どちらの$alpha$を使うべきか説明しなさい。],
    [(2)　$g = 0.65$と、Wの質量のあたりの$alpha = 1 slash 128$から、$sin^2 theta_"W"$を求めなさい。],
    [(3)　$nu_mu + e^- -> nu_mu + e^-$の散乱が、Wのやりとりでは起こらず、Zのやりとりでしか起こらないわけを、頂点で電荷が変わるかどうかから説明しなさい。],
  )
]

#deepdive[
  CP変換での対称性も、完全ではありません。1964~年、クローニンとフィッチは、電荷0のK中間子の崩壊で、CPがわずかに破れていることを見つけました。

  1973~年、小林と益川は、クォークが3#sym.wj;世代あれば、Wとの結合の混ざり方の中にCPを破る位相が入りうることを示し、のちに第3#sym.wj;世代のクォークが見つかって、2008~年のノーベル物理学賞を受けました。

  宇宙に反物質がほとんどないことを説明するには、CPの破れが必要ですが、標準模型のCPの破れだけでは足りないと考えられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([フェルミの点の相互作用でミュー粒子の寿命を見積もり、Wのやりとりとの関係を説明できる], [ステップ1〜3、定義（弱い相互作用）、図10.1、確認問題10.1]),
  ([パリティと荷電共役の破れを説明し、左巻きの成分のヘリシティの割合から、π#super[+]の崩壊の比を説明できる], [ステップ4〜7、定義（ヘリシティ）、定理、図10.2・10.3、#study-ref("read-10")[解説例「π#super[+]が電子に崩れにくいわけ」]、確認問題10.2]),
  ([W・Zボソンの質量を定数から求め、中性カレントと発見を説明できる], [ステップ8・9、定義（W・Zボソン）、確認問題10.3]),
)

#nextsec([第11節　ヒッグス機構])[
  ゲージ粒子は質量0のはずなのに、W・Zボソンは重いのはなぜかを、対称性の自発的な破れとヒッグス機構で学びます。
]
]
