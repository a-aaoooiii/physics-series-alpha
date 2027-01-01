#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：光子のランダムな散乱（1歩の長さ ℓ、N = 49 歩）。出発点から終点までの距離は √N ℓ = 7ℓ。
// 点の列は、向きを一様に選んだ 49 歩の例（終点までの距離は 7.2 歩分）。
#let walk = ((0.00, 0.00), (0.06, 1.00), (0.89, 1.56), (1.86, 1.34), (2.74, 1.82), (3.24, 0.96), (3.27, -0.04), (2.28, 0.08), (1.74, 0.93), (2.29, 0.09), (2.74, 0.98), (1.76, 0.75), (2.74, 0.99), (2.51, 1.97), (3.51, 1.93), (4.51, 1.88), (5.10, 2.69), (4.20, 2.24), (3.22, 2.44), (2.81, 3.35), (3.22, 4.26), (2.23, 4.09), (3.10, 3.59), (3.57, 2.71), (2.63, 3.04), (1.65, 3.27), (2.62, 3.01), (2.68, 4.01), (2.49, 3.03), (3.32, 3.60), (2.41, 4.01), (3.31, 3.60), (2.67, 2.84), (1.80, 3.34), (2.07, 2.38), (2.64, 1.56), (1.67, 1.78), (2.18, 2.64), (2.45, 1.67), (3.40, 1.98), (3.48, 0.98), (4.46, 1.14), (5.09, 0.35), (4.56, -0.49), (5.53, -0.71), (6.23, -1.43), (7.14, -1.00), (6.86, -1.96), (5.99, -2.45), (6.93, -2.10))
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.42
  let P(p) = (p.at(0) * s, p.at(1) * s)
  line(..walk.map(P), stroke: (paint: c.blue, thickness: 0.6pt))
  for p in walk { circle(P(p), radius: 0.025, fill: c.blue, stroke: none) }
  // 終点までのまっすぐな距離
  line(P(walk.at(0)), P(walk.at(49)), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content(((P(walk.at(0)).at(0) + P(walk.at(49)).at(0)) / 2, (P(walk.at(0)).at(1) + P(walk.at(49)).at(1)) / 2 - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$sqrt(N) thin ell$])
  circle(P(walk.at(0)), radius: 0.07, fill: c.orange, stroke: none)
  content((P(walk.at(0)).at(0) - 0.12, P(walk.at(0)).at(1)), anchor: "east", lab(size: 8pt, fill: c.ink)[出発])
  circle(P(walk.at(49)), radius: 0.07, fill: c.purple, stroke: none)
  content((P(walk.at(49)).at(0) + 0.12, P(walk.at(49)).at(1) - 0.05), anchor: "west", lab(size: 8pt, fill: c.ink)[$N$歩のあと])
  // 1歩の長さ（最初の1歩）
  line(P(walk.at(0)), P(walk.at(1)), stroke: (paint: c.red, thickness: 1.2pt))
  content((P(walk.at(1)).at(0) + 0.1, (P(walk.at(0)).at(1) + P(walk.at(1)).at(1)) / 2), anchor: "west", lab(size: 8pt, fill: c.red)[$ell$])
})

// 図4.2：太陽の内部のつくり（模式図、半径の割合は実際に近い）。中心核（〜0.25 R）、放射層（0.25〜0.71 R）、対流層（0.71〜1 R）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.6
  arc((0, 0), start: 0deg, stop: 180deg, radius: R, mode: "PIE", anchor: "origin", fill: c.red-l, stroke: (paint: c.red, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: 180deg, radius: 0.71 * R, mode: "PIE", anchor: "origin", fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: 180deg, radius: 0.25 * R, mode: "PIE", anchor: "origin", fill: c.orange.lighten(55%), stroke: (paint: c.orange, thickness: 0.6pt))
  // 放射層の中のジグザグ（光子の散乱）
  let zz = range(0, 9).map(i => {
    let r = (0.30 + 0.045 * i) * R
    let th = 128deg + (if calc.rem(i, 2) == 0 { 6deg } else { -6deg })
    (r * calc.cos(th), r * calc.sin(th))
  })
  line(..zz, stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  // 対流層の中の渦（対流）
  for th in (115deg, 140deg, 165deg) {
    let r = 0.855 * R
    arc((r * calc.cos(th), r * calc.sin(th)), start: 20deg, stop: 320deg, radius: 0.17, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  }
  // 札
  let tag(th, rr, y, body, col) = {
    let p = (rr * R * calc.cos(th), rr * R * calc.sin(th))
    line(p, (R + 0.35, y), stroke: (paint: c.sub, thickness: 0.4pt))
    content((R + 0.42, y), anchor: "west", lab(size: 8pt, fill: col, body))
  }
  tag(40deg, 0.14, 0.55, [中心核（核融合、$r lt.tilde 0.25 R$）], c.orange)
  tag(45deg, 0.5, 1.45, [放射層（光子の拡散）], c.blue)
  tag(50deg, 0.87, 2.35, [対流層（$0.71 R lt.tilde r$）], c.red)
  line((-R - 0.1, 0), (R + 0.1, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[中心])
  content((R, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$R$])
})

#opener(no: 4, title: [星の中のエネルギー輸送], subtitle: [中心で生まれたエネルギーは、数えきれない散乱をくり返して、ゆっくり表面へしみ出す])

#goals(time: [80〜100分],
  [#strong[不透明度]から光子の平均自由行程を求め、ランダムな散乱で光子が太陽の外へ出るまでの時間を見積もれる],
  [光子の拡散から#strong[放射輸送]の式を導き、太陽の光度を桁で見積もり、光度が質量のほぼ3#sym.wj;乗に比例することを説明できる],
  [断熱変化の温度の勾配と比べて、対流が起こる条件を説明できる],
)

#prereq[#box[第2節]（静水圧平衡）、#box[第3節]（星の平均の温度）、#box[第15巻第9節]（拡散方程式）、#box[第36巻第8節]（平均自由行程と輸送係数）、#box[第28巻第6節]（トムソン散乱）、#box[第45巻第8・9節]（黒体放射のエネルギー密度）、#box[第32巻第4節]（断熱過程）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

太陽の中心で生まれたエネルギーは、半径#box[$7 times 10^8$~m]を通りぬけて表面から出ていきます。光の速さなら2~秒ほどの距離ですが、星の中のガスは光をまったく通さないほど不透明で、光子はすぐに電子やイオンにぶつかって向きを変えます。

エネルギーは、この散乱をくり返しながら、熱いほうから冷たいほうへ、拡散でしみ出していくのです。

この節では、その流れの速さが、星の温度の勾配と光度を決めることを見ます。光子では運びきれないところでは、ガスそのものがかき混ぜられる対流が、エネルギーを運びます。

#recall(src: [#box[第2・3節]、#box[第15巻第9節]、#box[第36巻第8節]、#box[第28巻第6節]、#box[第45巻第8・9節]、#box[第32巻第4節]])[
  - 拡散方程式（#box[第15巻第9節]、#box[第36巻第8節]）：数の密度$n$の流れの密度は$bold(j) = -D nabla n$（$D$は拡散係数）で、連続の式と合わせると$partial n slash partial t = D nabla^2 n$です。
  - 平均自由行程と輸送係数（#box[第36巻第8節]）：止まった標的（数の密度$n$、断面積$sigma$）の中を進む粒子の平均自由行程は$ell = 1 slash (n sigma)$です（分子どうしでは、相手も動くので$1 slash (sqrt(2) n sigma)$）。速さ$v$で飛び、$ell$ごとに向きを変える粒子の拡散係数は$D approx v ell slash 3$です。
  - トムソン散乱（#box[第28巻第6節]）：電子は電磁波を、振動数によらない断面積$sigma_"T" = (8 pi slash 3) r_e^2 approx 6.65 times 10^(-29) space "m"^2$で散乱します（$r_e$は古典電子半径）。
  - 黒体放射（#box[第45巻第8・9節]）：温度$T$の放射は、エネルギー密度$u$をもち、表面から流れの密度$sigma T^4$で出ていきます。
    $ u = (pi^2 k_"B"^4) / (15 ℏ^3 c^3) T^4, quad sigma = (pi^2 k_"B"^4) / (60 ℏ^3 c^2) $
    $u = a_"rad" T^4$と書くと、$a_"rad" = 4 sigma slash c$です（放射の定数）。
  - 断熱過程（#box[第32巻第4節]）：理想気体を熱の出入りなしに準静的に変化させると、$T V^(gamma - 1)$が一定です（単原子の気体で$gamma = 5 slash 3$）。
  - 静水圧平衡（#box[第2節]）：$dif P slash upright(d) r = -G M(r) rho slash r^2$で、表面では$P(R) = 0$です。
  - 星の平均の温度（#box[第3節]）：ビリアル定理から$overline(T) = (1 slash 5) mu m_p G M slash (k_"B" R)$で、太陽では約#box[$3 times 10^6$~K]です。
]

#part[光子の平均自由行程]

#step(1, [不透明度])[
  光子が散乱や吸収を受ける度合いを、ガスの単位質量あたりの断面積で表します。
]

#definition(title: [定義　不透明度])[
  密度$rho$のガスの中での光子の平均自由行程を
  $ ell = 1 / (kappa rho) $
  と書くとき、$kappa$（単位は$"m²/kg"$）を、ガスの#strong[不透明度]（opacity）と呼びます。ガス1~kgにふくまれる散乱や吸収の断面積の合計です。
]

#step(2, [電子による散乱])[
  完全に電離した水素では、陽子1~つに電子が1~つあり、電子の数の密度は$n_e = rho slash m_p$です。電子によるトムソン散乱だけを考えると、$ell = 1 slash (n_e sigma_"T") = m_p slash (sigma_"T" rho)$なので
  $ kappa_"es" = sigma_"T" / m_p = (6.65 times 10^(-29)) / (1.673 times 10^(-27)) "m²/kg" med approx 0.040 "m²/kg" $
  です。平均自由行程は、太陽の中心（$rho approx 1.5 times 10^5 space "kg/m"^3$）で約0.17~mm、平均の密度$overline(rho) = 3 M_dot.o slash (4 pi R_dot.o^3) approx 1.41 times 10^3 space "kg/m"^3$で約1.8~cmです。

  実際には、電子をまだもっている原子やイオンによる吸収も加わるので、不透明度はもっと大きく、平均自由行程はもっと短くなります。
]

#step(3, [ランダムな散乱で進む距離])[
  光子は、長さ$ell$の1歩ごとに、向きをばらばらに変えるとします。$N$歩のあとの位置は、1歩ずつのベクトル（どれも長さ$ell$）の和$bold(R)_N = bold(s)_1 + dots + bold(s)_N$です。2#sym.wj;乗の平均をとると
  $ chevron.l abs(bold(R)_N)^2 chevron.r = sum_i chevron.l abs(bold(s)_i)^2 chevron.r + sum_(i != j) chevron.l bold(s)_i dot bold(s)_j chevron.r = N ell^2 $
  です。ちがう歩の向きはたがいに関係がないので、$i != j$の項の平均は0になります。よって、$N$歩で進む距離は約$sqrt(N) thin ell$で、半径$R$を出るには$N approx (R slash ell)^2$~歩、時間にして
  $ t approx (N ell) / c = R^2 / (ell c) $
  かかります。まっすぐ進む時間$R slash c$の#box[$R slash ell$~倍]です。
]

#zu("4.1", fig41, [光子のランダムな散乱（$N = 49$~歩の例）。1歩の長さは$ell$でも、出発点から進んだ距離は約$sqrt(N) thin ell = 7 ell$にしかならない。])

#example("read-4",split:false,title: [光子は何年かけて太陽から出てくるか])[
  平均の密度での$ell approx 1.8$~cmを使うと、歩数は$N approx (6.957 times 10^8 slash 0.018)^2 approx 1.5 times 10^21$で、時間は
  $ t approx (6.957 times 10^8)^2 / (0.018 times 2.998 times 10^8) "s" med approx 9 times 10^10 "s" med approx 3 times 10^3 med "年" $
  です。まっすぐなら2.3~秒の距離に、数千年かかります。中心の値$ell approx 0.17$~mmを使うと約$3 times 10^5$~年です。

  密度も不透明度も場所で大きく変わるので、この見積もりの幅は広く、詳しい星の模型を使うと、数万年から十数万年ほどと見積もられています。
]

#part[放射によるエネルギーの流れ]

#step(4, [放射の拡散])[
  星の中の光子の気体は、エネルギー密度$u = a_"rad" T^4$をもちます。光子は速さ$c$で飛び、$ell$ごとに向きを変えるので、拡散係数は$D approx c ell slash 3 = c slash (3 kappa rho)$です。

  拡散方程式を使うと、外向きのエネルギー流束は
  $ F = -c / (3 kappa rho) (dif (a_"rad" T^4)) / (dif r) = -(4 a_"rad" c T^3) / (3 kappa rho) (dif T) / (dif r) $
  です。半径$r$の球面を通って1~秒あたりに出ていくエネルギー$L(r) = 4 pi r^2 F$を使って書きなおすと、次の式になります。
]

#definition(title: [定義　放射輸送])[
  光子が散乱と吸収をくり返しながら、熱いほうから冷たいほうへエネルギーを運ぶことを、#strong[放射輸送]（radiative transfer）と呼びます。拡散で運ぶときの温度の勾配は
  $ (dif T) / (dif r) = -(3 kappa rho L(r)) / (16 pi a_"rad" c r^2 T^3) $
  です。
]

#readeq[
  - #strong[意味]：半径$r$を通して$L(r)$のエネルギーを運ぶには、これだけの温度の勾配が必要です。
  - #strong[符号]：$L(r) > 0$なら$dif T slash upright(d) r < 0$で、温度は外へ向かって下がります。
  - #strong[不透明度]：$kappa$が大きいほど、同じ$L$を運ぶのに急な勾配が必要です。光を通しにくいガスほど、温度の差をつけないとエネルギーが流れません。
]

#step(5, [太陽の光度を見積もる])[
  ステップ4の$F$の1~つめの形を、桁の見積もりにします。平均の温度$overline(T)$と平均の密度$overline(rho)$を使い、$dif (a_"rad" T^4) slash upright(d) r$を$-a_"rad" overline(T)^4 slash R$（外へ向かって下がるので負）、$rho$を$overline(rho)$でおきかえ、$a_"rad" c = 4 sigma$を使うと
  $ L approx 4 pi R^2 times c / (3 kappa overline(rho)) (a_"rad" overline(T)^4) / R = (16 pi sigma) / 3 (R overline(T)^4) / (kappa overline(rho)) $
  です。#box[$overline(T) = 3 times 10^6$~K]、$kappa = 0.040 "m²/kg"$、$overline(rho) = 1.41 times 10^3 space "kg/m"^3$を入れると
  $ L approx (16 pi times 5.670 times 10^(-8)) / 3 times (6.957 times 10^8 times (3 times 10^6)^4) / (0.040 times 1.41 times 10^3) "W" med approx 1 times 10^27 "W" $
  で、実際の光度#box[$3.8 times 10^26$~W]と桁で合います。温度の勾配は一様ではなく、不透明度も電子による散乱だけの値より大きいので、この一致は桁の目安です。

  光度と質量の関係も出ます。#box[第3節]の$overline(T) prop M slash R$と$overline(rho) prop M slash R^3$を入れると
  $ L prop (R overline(T)^4) / (kappa overline(rho)) prop R (M^4 slash R^4) / (kappa M slash R^3) = M^3 / kappa $
  です。半径によらず、光度は質量のほぼ3#sym.wj;乗に比例します。#box[第6節]で見るように、主系列では重い星ほど明るく光ります。
]

#part[対流]

#step(6, [対流が起こる条件])[
  ガスのかたまりが、まわりより少し上（外側）へずれたとします。かたまりは、圧力をまわりとそろえたまま、熱が伝わるひまもなく膨らみます。

  $P V = N k_"B" T$と$T V^(gamma - 1) =$一定から$V$を消すと$T prop P^((gamma - 1) slash gamma)$です。したがってガスの温度は
  $ ((dif ln T) / (dif ln P))_"断熱" = (gamma - 1) / gamma = 2 / 5 $
  の割合で、圧力とともに下がります。まわりの温度が、これより急に下がっている（$dif ln T slash upright(d) ln P > 2 slash 5$）と、かたまりはまわりより熱く、同じ圧力なら密度が小さいので、浮力でさらに上がり続けます。

  逆向きにずれたかたまりも、下がり続けます。こうしてガスがかき混ぜられ、熱いガスそのものが外へエネルギーを運ぶのが、対流（convection）です。

  放射輸送で必要な勾配が急になるのは、不透明度$kappa$や$L(r) slash M(r)$が大きいところです（確認問題4.3）。

  太陽では、温度が下がって電子をもつ原子やイオンが増える外側の層で不透明度が急に大きくなり、半径の約0.71~倍から外が対流層になっています（図4.2）。

  表面の粒のような模様（粒状斑）は、対流のセルの頭です。
]

#zu("4.2", fig42, [太陽の内部のつくり（模式図）。中心核で生まれたエネルギーは、放射層では光子の拡散で、対流層ではガスのかき混ぜで外へ運ばれる。])

#stuck[
  #qa(
    [光子は光の速さで飛ぶのに、なぜ何千年もかかるのですか。],
    [1歩ごとに向きがばらばらに変わるので、$N$歩で$sqrt(N) thin ell$しか進まないからです。太陽の半径を出るのに必要な歩数は$10^21$ほどで、その長い道のりを光の速さで進むのに、数千年以上かかります。],
  )
  #qa(
    [中心で生まれた光子が、そのまま表面から出てくるのですか。],
    [いいえ。光子は吸収と放出もくり返すので、エネルギーを運ぶ光子は何度も入れかわります。中心（約#box[$1.6 times 10^7$~K]）の放射はX線ですが、表面（約5800~K）から出るのは、ほとんどが可視光と赤外線です。],
  )
]

#misread[
  「太陽の光は、中心の核融合で生まれた光が、8分ほどで地球に届いたもの」は正しくありません。8分（約500~秒）は、表面から地球までの時間です。

  中心で生まれたエネルギーが表面まで出てくるのには、数万年から十数万年ほどかかります。
]

#summary[光子は$ell = 1 slash (kappa rho)$ごとに散乱され、半径$R$を約$R^2 slash (ell c)$で出ます。\ 放射輸送から$L prop M^3 slash kappa$。勾配が断熱変化より急なら対流になります。]

#exercise("E4-0", [散乱の回数と所要時間],kind:[例題])[
厚さと密度が同じ2つの層で、一方の不透明度が他方の3~倍です。光子はどちらの層でも何度も散乱します。不透明度の大きい層を横切るのに必要な散乱の回数と時間は、それぞれ何倍ですか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  不透明度と光子の拡散を調べます（$sigma_"T" = 6.65 times 10^(-29) space "m"^2$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　完全に電離したヘリウム（原子核の質量$4 m_p$、電子2~つ）の、電子による散乱の不透明度を求め、水素の値と比べなさい。],
    [(2)　ステップ3の$chevron.l abs(bold(R)_N)^2 chevron.r = N ell^2$を、$N = 2$の場合に、2~つの歩のなす角を$theta$とし、$cos theta$の平均から確かめなさい。],
    [(3)　不透明度を1~#box[m²/kg]、密度を平均の密度$1.41 times 10^3$~#box[kg/m³]として平均自由行程を求め、光子が太陽の半径を拡散で進む時間を年で求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  放射輸送の式を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4の$F$と$L(r) = 4 pi r^2 F$から、定義の温度の勾配の式を導きなさい。],
    [(2)　思い出そうの$u$と$sigma$の式から、放射の定数が$a_"rad" = 4 sigma slash c$になることを確かめなさい。また、$sigma = 5.670 times 10^(-8)$~#box[W/(m²·K⁴)]として、その値を求めなさい。],
    [(3)　ステップ5と同じ置きかえで、不透明度が$kappa prop rho T^(-7 slash 2)$の形のときの光度が、$M$と$R$のどんな累乗に比例するかを求めなさい。],
  )
]

#exercise("s4.3", [4.3])[
  対流が起こる条件を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ6の$T prop P^((gamma - 1) slash gamma)$を、$P V = N k_"B" T$と$T V^(gamma - 1) =$一定から導きなさい。],
    [(2)　放射で運ぶときの$dif ln T slash upright(d) ln P$が、$3 kappa L(r) P slash (16 pi a_"rad" c G M(r) T^4)$になることを、放射輸送の勾配と静水圧平衡の式から示しなさい。],
    [(3)　（2）を使って、不透明度の大きな層や、中心の近くで光度$L(r)$が急に増える星で、対流が起こりやすいわけを説明しなさい。],
  )
]

#deepdive[
  電子をまだもつ原子やイオンによる吸収の不透明度は、およそ$kappa prop rho T^(-7 slash 2)$の形になり（クラマースの不透明度）、温度の低い外側の層ほど大きくなります。

  太陽の表面近くでは、水素原子に電子がもう1~つついた負のイオン$"H"^-$が、可視光をよく吸収します。

  対流層の底の深さは、太陽の表面の振動を調べる方法（日震学）で、半径の約0.71~倍と測られています。

  太陽よりずっと重い星では、中心で生まれるエネルギーが中心のごく近くに集中するので、逆に中心の近くが対流でかき混ぜられています（#box[第5節]「星のエネルギー源」のCNOサイクル）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([不透明度から平均自由行程を求め、光子が太陽から出るまでの時間を見積もれる], [ステップ1〜3、定義（不透明度）、図4.1、#study-ref("read-4")[解説例「光子は何年かけて太陽から出てくるか」]、確認問題4.1]),
  ([放射輸送の式を導き、光度を見積もり、光度が質量のほぼ3#sym.wj;乗に比例することを説明できる], [ステップ4・5、定義（放射輸送）、式を読む、確認問題4.2]),
  ([対流が起こる条件を説明できる], [ステップ6、図4.2、確認問題4.3]),
)

#nextsec([第5節　星のエネルギー源])[
  中心でエネルギーを生んでいる核融合が、なぜ1000#sym.wj;万Kほどで起こるのかを、トンネル効果で学びます。
]
]
