#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：クライン-ゴルドン方程式の平面波のエネルギー E = ±√(p² + m²)（m を単位）。
// 上の枝（青）と下の枝（赤）のあいだに、幅 2m のすき間がある。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.78
  let P(u, v) = (u * sx, v * sy)
  line(P(-3.3, 0), P(3.4, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -3.6), P(0, 3.7), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(3.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$p slash m$])
  content(P(0, 3.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$E slash m$])
  let up = range(0, 61).map(j => { let u = -3.2 + j * 6.4 / 60; P(u, calc.sqrt(1 + u * u)) })
  let dn = range(0, 61).map(j => { let u = -3.2 + j * 6.4 / 60; P(u, -calc.sqrt(1 + u * u)) })
  line(..up, stroke: 1.3pt + c.blue)
  line(..dn, stroke: 1.3pt + c.red)
  for v in (1, -1) {
    line(P(-0.08, v), P(0.08, v), stroke: 0.5pt + c.sub)
  }
  content(P(-0.12, 0.9), anchor: "north-east", lab(size: 7.5pt, fill: c.sub)[$1$])
  content(P(-0.12, -0.9), anchor: "south-east", lab(size: 7.5pt, fill: c.sub)[$-1$])
  line(P(0.35, 1), P(0.35, -1), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content(P(0.45, 0.4), anchor: "west", lab(size: 8pt)[すき間$2 m$])
  content(P(2.3, 2.85), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$E = +sqrt(p^2 + m^2)$])
  content(P(2.3, -2.85), anchor: "north-east", lab(size: 8pt, fill: c.red)[$E = -sqrt(p^2 + m^2)$])
})

// 図2.2：エネルギーの範囲。E ≥ m（青）と E ≤ −m（赤）に、続いた範囲がある。負のエネルギーに下限がないと、
// 粒子は光を出しながら、どこまでも低いエネルギーへ移れてしまう（矢印と波線）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 1.0), (3.0, 2.6), fill: c.blue-l, stroke: none)
  rect((0, -2.6), (3.0, -1.0), fill: c.red-l, stroke: none)
  line((0, 1.0), (3.0, 1.0), stroke: 0.8pt + c.blue)
  line((0, -1.0), (3.0, -1.0), stroke: 0.8pt + c.red)
  content((3.1, 1.0), anchor: "west", lab(size: 8pt, fill: c.blue)[$E = m$])
  content((3.1, -1.0), anchor: "west", lab(size: 8pt, fill: c.red)[$E = -m$])
  content((1.5, 2.2), anchor: "center", lab(size: 8pt, fill: c.blue)[正のエネルギー])
  content((1.5, -2.95), anchor: "center", lab(size: 8pt, fill: c.red)[負のエネルギー（下限がない）])
  line((1.5, 2.65), (1.5, 2.95), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
  let x0 = 0.8
  arr((x0, 1.25), (x0 + 0.25, -1.3), color: c.ink, w: 0.8pt, s: 0.45)
  arr((x0 + 0.3, -1.35), (x0 + 0.55, -1.9), color: c.ink, w: 0.8pt, s: 0.45)
  arr((x0 + 0.6, -1.95), (x0 + 0.85, -2.5), color: c.ink, w: 0.8pt, s: 0.45)
  let wig(a, b) = {
    let pts = range(0, 25).map(j => { let s = j / 24; (a.at(0) + (b.at(0) - a.at(0)) * s, a.at(1) + (b.at(1) - a.at(1)) * s + 0.07 * calc.sin(s * 6 * calc.pi)) })
    line(..pts, stroke: 0.7pt + c.orange)
  }
  wig((x0 + 0.15, 0.0), (x0 + 1.3, 0.25))
  wig((x0 + 0.45, -1.6), (x0 + 1.6, -1.35))
  wig((x0 + 0.75, -2.2), (x0 + 1.9, -1.95))
  content((x0 + 1.35, 0.35), anchor: "south-west", lab(size: 7.5pt, fill: c.orange)[光])
})

#opener(no: 2, title: [負のエネルギーの問題], subtitle: [エネルギーには下限がなく、密度は負になりうる])

#goals(time: [70〜90#sym.wj;分],
  [クライン-ゴルドン方程式の一般の解に負のエネルギーの解が必要なことと、エネルギーに下限がないと何が困るか（#strong[負エネルギー解の問題]）を説明できる],
  [クライン-ゴルドン方程式から、連続の式を満たす密度と流れを導き、密度が負になりうることを示せる],
  [2~つの問題が、時間について2#sym.wj;階の方程式であることから来ていることを説明できる],
)

#prereq[#box[第1節]（クライン-ゴルドン方程式）、#box[第38巻]#sym.wj;#box[第5・8節]（確率流、時間発展）、#box[第11巻]#sym.wj;#box[第3節]（はじめの形と速さで決まる弦の運動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]で、クライン-ゴルドン方程式には$E = -sqrt(p^2 + m^2)$の負のエネルギーの解もあることを見ました。また、シュレディンガー方程式の大事な性質は、#h(1.2pt)$|psi|^2$が確率密度で、確率の連続の式を満たすことでした。

クライン-ゴルドン方程式でも、1つの粒子がどこにいるかを確率で予測できるでしょうか。

負のエネルギーの解を捨ててよいか、保存する量の密度を確率密度と読めるかを順に調べます。#box[第3節]では、同じ2つの問いをディラック方程式について考えます。

#recall(src: [#box[第1節]、#box[第38巻]#sym.wj;#box[第5・8節]、#box[第11巻]#sym.wj;#box[第3節]])[
  - クライン-ゴルドン方程式（#box[第1節]）：自然単位系（$ℏ = c = 1$）で$(square - m^2) phi = 0$、$square = nabla^2 - partial_t^2$です。平面波$ee^(ii (bold(p) dot bold(x) - E t))$は、$E = plus.minus sqrt(p^2 + m^2)$のとき解です。
  - 確率流（#box[第38巻]#sym.wj;#box[第5節]）：シュレディンガー方程式の解では、確率密度$|psi|^2$と確率流$bold(j) = (ℏ slash m) op("Im") (psi^* nabla psi)$が、確率の連続の式$partial_t |psi|^2 + nabla dot bold(j) = 0$を満たします。
  - 時間発展（#box[第38巻]#sym.wj;#box[第8節]）：シュレディンガー方程式は時間について1#sym.wj;階なので、はじめの波動関数$psi(bold(x), 0)$だけで、のちの$psi$が決まります。
  - 弦の運動（#box[第11巻]#sym.wj;#box[第3節]）：時間について2#sym.wj;階の波動方程式では、はじめの形$u(x, 0)$と、はじめの速さ$partial_t u(x, 0)$の両方を決めて、はじめて運動が決まりました。
]

#part[負のエネルギーの解]

#step(1, [一般の解には、両方の符号が要る])[
  運動量$bold(p)$を決め、$E_p = sqrt(p^2 + m^2) > 0$と書きます。クライン-ゴルドン方程式の、運動量$bold(p)$の解は
  $ phi = (A ee^(-ii E_p t) + B ee^(ii E_p t)) ee^(ii bold(p) dot bold(x)) $
  です。$A$は正のエネルギーの波の振幅、$B$は負のエネルギーの波の振幅です。弦の運動と同じく、方程式は時間について2#sym.wj;階なので、初めの$phi$と$partial_t phi$を独立に指定できます。

  時刻0で$phi = phi_0 ee^(ii bold(p) dot bold(x))$、#h(1.2pt)$partial_t phi = dot(phi)_0 ee^(ii bold(p) dot bold(x))$とすると
  $ A + B = phi_0, quad -ii E_p (A - B) = dot(phi)_0 $
  です。第2式を$-ii E_p$で割ると$A-B$が求まります。第1式との和と差をとると
  $ A = 1 / 2 (phi_0 + (ii dot(phi)_0) / E_p), quad B = 1 / 2 (phi_0 - (ii dot(phi)_0) / E_p) $
  です。負のエネルギーの波が消えるのは、初期条件が$dot(phi)_0 = -ii E_p phi_0$を満たすときに限ります。

  したがって、負のエネルギーの解を捨てると、指定できる初期条件を制限してしまいます。
]

#step(2, [エネルギーに下限がない])[
  平面波のエネルギーは、$E >= m$と$E <= -m$の2~つの範囲にあり、そのあいだに幅$2 m$のすき間があります（図2.1）。

  負のエネルギーは、運動量が大きいほど低く、いくらでも低くなれます。もし粒子が電磁場と相互作用して光を出せるなら、正のエネルギーの粒子は、光を出してすき間の下へ移り、さらに光を出しながら、どこまでも低いエネルギーへ移っていけます（図2.2）。

  いちばん低いエネルギーの状態がないので、原子のような安定な状態が作れません。
]

#zu("2.1", fig21, [クライン-ゴルドン方程式の平面波のエネルギー（$m$を単位）。正のエネルギーの枝（青）と負のエネルギーの枝（赤）があり、あいだに幅$2 m$のすき間がある。])

#definition(title: [定義　負エネルギー解の問題])[
  クライン-ゴルドン方程式のように、相対論的な波動方程式の解に、エネルギーが$-m$以下の解がふくまれ、それを捨てられないとき、エネルギーには下限がなく、1~つの粒子の波動関数の方程式として読むと、安定な状態がなくなります。

  この困難を、#strong[負エネルギー解の問題]（negative-energy problem）と呼びます。
]

#zu("2.2", fig22, [エネルギーの範囲。$E >= m$（青）と$E <= -m$（赤）に、続いた範囲がある。負のエネルギーに下限がないと、粒子は光を出しながら、どこまでも低いエネルギーへ移れてしまう。])

#part[密度と流れ]

#step(3, [連続の式を作る])[
  シュレディンガー方程式のときと同じように、方程式に$phi^*$をかけたものから、その複素共役を引きます。

  $phi^* (square - m^2) phi - phi (square - m^2) phi^* = 0$で、$m^2$の項は打ち消し合い
  $ phi^* nabla^2 phi - phi nabla^2 phi^* - (phi^* partial_t^2 phi - phi partial_t^2 phi^*) = 0 $
  となります。空間微分と時間微分をそれぞれ積の微分にまとめると
  $ phi^* nabla^2 phi - phi nabla^2 phi^* = nabla dot (phi^* nabla phi - phi nabla phi^*), quad phi^* partial_t^2 phi - phi partial_t^2 phi^* = partial_t (phi^* partial_t phi - phi partial_t phi^*) $
  です。右辺を展開すると、両方の因子を1~回ずつ微分した項が打ち消し合います。この2つの等式を使うと
  $ partial_t (phi^* partial_t phi - phi partial_t phi^*) = nabla dot (phi^* nabla phi - phi nabla phi^*) $
  です。両辺に$ii slash (2 m) = -1 slash (2 m ii)$をかけると、次の定理の形になります。
]

#theorem(title: [定理　クライン-ゴルドン方程式の連続の式])[
  クライン-ゴルドン方程式の解で
  $ rho = ii / (2 m) (phi^* (partial phi) / (partial t) - phi (partial phi^*) / (partial t)), quad bold(j) = 1 / (2 m ii) (phi^* nabla phi - phi nabla phi^*) $
  とすると、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$が成り立ちます。
]

#readeq[
  - #strong[意味]：$bold(j) = (1 slash m) op("Im") (phi^* nabla phi)$は、シュレディンガー方程式の確率流と同じ形です（$ℏ = 1$）。ちがうのは$rho$で、#h(1.2pt)$|phi|^2$ではなく、時間微分をふくみます。
  - #strong[確かめ]：遅い粒子の解$phi = ee^(-ii m t) psi$では、#h(1.2pt)$partial_t phi approx -ii m phi$なので$rho approx |psi|^2$で、シュレディンガー方程式の確率密度に戻ります。
]

#step(4, [密度は負になりうる])[
  平面波$phi = N ee^(ii (bold(p) dot bold(x) - E t))$では$partial_t phi = -ii E phi$なので
  $ rho = ii / (2 m) (-ii E - ii E) |N|^2 = E / m |N|^2, quad bold(j) = bold(p) / m |N|^2 $
  です。正のエネルギーでは$rho > 0$ですが、負のエネルギーでは$rho < 0$です。また、時刻0の$phi$と$partial_t phi$は自由に選べるので、$rho = -(1 slash m) op("Im") (phi^* partial_t phi)$は、場所ごとに正にも負にもなります。

  確率密度はどの点でも0以上でなければなりません。$rho$はこの条件を満たしません。
]

#example("read-2",split:false,title: [止まった粒子の重ね合わせ])[
  $bold(p) = 0$の正と負のエネルギーの解を重ねた
  $ phi = a ee^(-ii m t) + b ee^(ii m t) $
  を考えます。#h(1.2pt)$partial_t phi = -ii m a ee^(-ii m t) + ii m b ee^(ii m t)$を入れて計算すると、$ee^(plus.minus 2 ii m t)$で振動する項は$phi^* partial_t phi$と$phi partial_t phi^*$で同じなので引き算で消え
  $ rho = ii / (2 m) (-2 ii m |a|^2 + 2 ii m |b|^2) = |a|^2 - |b|^2 $
  です。負のエネルギーの波の振幅の方が大きければ、つまり$abs(b)>abs(a)$なら、$rho$は負になります。
]

#part[問題の根っこ]

#step(5, [時間について2#sym.wj;階であること])[
  2~つの問題は、どちらも方程式が時間について2#sym.wj;階であることから来ています。$E^2 = p^2 + m^2$を方程式にしたので、$E$の2~つの符号が両方出てきます。

  また、$phi$と$partial_t phi$を別々に選べるので、$rho$の符号も決まりません。シュレディンガー方程式は時間について1#sym.wj;階で、$psi(bold(x), 0)$だけで時間発展が決まり、#h(1.2pt)$|psi|^2 >= 0$が確率密度になりました。

  そこで、1928年にディラックは、時間について1#sym.wj;階で、しかも各成分が$E^2 = p^2 + m^2$を満たす方程式を探しました。それが#box[第3節]のディラック方程式です。
]

#stuck[
  #qa(
    [正のエネルギーの解だけで始めれば、負のエネルギーの解は出てこないのではありませんか。],
    [力を受けない粒子なら、そのとおりで、正のエネルギーだけの解は、ずっと正のエネルギーのままです。しかし、質量やポテンシャルが急に変わったり、場所によって急に変わる強いポテンシャルがあったりすると、正と負のエネルギーの解がまざります（確認問題2.3では、質量が急に変わる模型で見ます）。],
  )
]

#misread[
  「$rho$が負になるのは、負のエネルギーの解を使ったからで、正のエネルギーの解だけを使えば確率密度として読める」というのは誤りです。

  正のエネルギーの平面波だけを重ねても、$rho$が負になる場所が出ます。たとえば1~次元の$phi = 1.5 ee^(-ii m t) - ee^(ii (p x - 2 m t))$（$p = sqrt(3) m$、$E_p = 2 m$）では、時刻0の$x = 0$で$phi = 0.5$、#h(1.2pt)$partial_t phi = 0.5 ii m$なので、$rho = -0.25$です。

  $rho$をどう読めばよいかは、深追い注意に書きました。
]

#summary[負のエネルギーの解は捨てられず、エネルギーには下限がありません。\ 連続の式の$rho$は時間微分をふくみ、負にもなるので、確率密度とは読めません。]

#exercise("E2-0", [密度が消える初期条件],kind:[例題])[
自然単位系で、質量$m>0$の自由なクライン-ゴルドン場に初期条件$phi(x,0)=ee^(ii m x)$、#h(1.2pt)$partial_t phi(x,0)=0$を与えます。正負のエネルギーの成分に分け、時刻0の密度と流れを求めてください。流れが初めて0になる時刻はいつですか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  負のエネルギーの解を調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1~次元で、時刻0に$phi = ee^(ii p x)$、#h(1.2pt)$partial_t phi = 0$とします。正と負のエネルギーの部分の係数$A$、$B$を求めなさい。],
    [(2)　時刻0に$phi = ee^(ii p x)$で、$B = 0$（正のエネルギーだけ）にするには、#h(1.2pt)$partial_t phi$をどう選べばよいですか。],
    [(3)　電子（$m = 0.511$~MeV）で、正と負のエネルギーの範囲のすき間の幅は何~MeVですか。それは、波長がいくらの光の光子のエネルギーですか（$h c = 1240$~#box[MeV·fm]）。このような光を出して負のエネルギーへ移れるとすると、原子の中の電子はどうなりますか。],
  )
]

#exercise("s2.2", [2.2])[
  密度と流れを調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　クライン-ゴルドン方程式から、#h(1.2pt)$partial_t rho + nabla dot bold(j) = 0$を導きなさい。],
    [(2)　平面波$N ee^(ii (bold(p) dot bold(x) - E t))$の$rho$と$bold(j)$を求め、$bold(j) slash rho$が、正のエネルギーのとき粒子の速度$bold(p) slash E$になることを示しなさい。],
    [(3)　(2)で$E < 0$のとき、$rho$と$bold(j)$の符号を答えなさい。$bold(p)$が$+x$の向きのとき、$bold(j)$はどちらを向きますか。],
  )
]

#exercise("s2.3", [2.3])[
  方程式の質量が急に変わると、正と負のエネルギーの解がまざることを、模型で確かめます（自然単位系、$bold(p) = 0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻$t < 0$では質量$m$で$phi = ee^(-ii m t)$だったものが、時刻0に質量が$m'$に急に変わります。$phi$と$partial_t phi$が時刻0でつながるとして、$t > 0$の$phi = A ee^(-ii m' t) + B ee^(ii m' t)$の$A$、$B$を求めなさい。],
    [(2)　$m' = 2 m$のとき、$A$、$B$を求めなさい。],
    [(3)　$Q = ii (phi^* partial_t phi - phi partial_t phi^*)$が、時刻0の前後で同じ値であることを確かめなさい。],
    [(4)　時間について1#sym.wj;階の方程式$ii partial_t psi = M psi$で、$M$が時刻0に$m$から$m'$に変わるとき、$t < 0$の$psi = ee^(-ii m t)$につながる$t > 0$の解を求めなさい。(1)とのちがいを、方程式の時間についての階数から説明しなさい。],
  )
]

#deepdive[
  1929年、クラインは、#box[第3節]のディラック方程式で、粒子のエネルギーより$m$以上高い段のポテンシャルに電子を当てると、段の向こうへ波が減らずに伝わるという奇妙な結果を見つけました（クラインのパラドックス）。

  クライン-ゴルドン方程式で高さ$V$の段にエネルギー$E$の粒子を当てると、段の向こうでは$E-V < -m$のときに負のエネルギーの波が伝わります。右へ進む波の流れが負になるため、流れの保存を満たすには反射する割合が1を超えます。のちに、この現象は強いポテンシャルによる粒子と反粒子の対生成で説明されました。

  1934年にパウリとワイスコップは、クライン-ゴルドン方程式を1~粒子の方程式ではなく場の方程式として扱い、$rho$を電荷の密度と読みかえて、この節の問題を解決しました。これは#box[第51巻]で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([負のエネルギーの解が捨てられないことと、エネルギーに下限がないと困る理由を説明できる], [ステップ1・2、図2.1・2.2、定義（負エネルギー解の問題）、手が止まりやすいところ、確認問題2.1・2.3]),
  ([連続の式を満たす密度と流れを導き、密度が負になりうることを示せる], [ステップ3・4、定理（クライン-ゴルドン方程式の連続の式）、式を読む（定理のあと）、#study-ref("read-2")[解説例「止まった粒子の重ね合わせ」]、よくある誤解、確認問題2.2]),
  ([2~つの問題が、時間について2#sym.wj;階の方程式であることから来ていることを説明できる], [ステップ5、確認問題2.3]),
)

#nextsec([第3節　ディラック方程式])[
  時間について1#sym.wj;階で、どの成分も$E^2 = p^2 + m^2$を満たす方程式を探します。そのためには、係数を行列にする必要があり、波動関数は4~つの成分をもちます。
]
]
