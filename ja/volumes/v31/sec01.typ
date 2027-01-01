#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：電流の流れる導線を2つの慣性系で見る。(a)導線の系：陽イオン（橙）は止まり、電子（青）は右へ動く。
// 間隔は同じで、導線は電気的に中性。(b)電子の系：陽イオンが左へ動いて間隔が縮み、電子は止まって間隔が広がる。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let row(y0, xs-plus, xs-minus, title, arrows) = {
    rect((0, y0 - 0.35), (7.2, y0 + 0.35), stroke: 0.6pt + c.sub, fill: c.gray-l)
    for x in xs-plus { content((x, y0 + 0.13), lab(size: 8pt, fill: c.orange)[$+$]) }
    for x in xs-minus { content((x, y0 - 0.15), lab(size: 8pt, fill: c.blue)[$-$]) }
    content((-0.15, y0), anchor: "east", lab(size: 8pt, fill: c.sub, title))
  }
  // (a)導線の系：どちらも間隔0.8
  row(1.6, range(9).map(k => 0.4 + 0.8 * k), range(9).map(k => 0.4 + 0.8 * k), [(a)導線の系], none)
  arr((7.4, 1.45), (8.1, 1.45), color: c.blue, w: 1.0pt)
  content((8.15, 1.45), anchor: "west", lab(size: 8pt, fill: c.blue)[電子])
  // (b)電子の系：陽イオンの間隔0.8/γ、電子の間隔0.8γ（γ = 1.4として誇張）
  let g = 1.4
  row(0, range(12).map(k => 0.3 + 0.8 / g * k), range(7).map(k => 0.25 + 0.8 * g * k), [(b)電子の系], none)
  arr((8.1, 0.15), (7.4, 0.15), color: c.orange, w: 1.0pt)
  content((8.15, 0.15), anchor: "west", lab(size: 8pt, fill: c.orange)[陽イオン])
})

#opener(no: 1, title: [4元電流], subtitle: [電荷密度と電流密度は、1つの4元ベクトルの成分])

#goals(time: [80〜100分],
  [電荷が慣性系によらないことと長さの縮みから、電荷密度と電流密度を#strong[4元電流] $J^mu = (c rho, bold(J))$にまとめられる],
  [連鎖律を使って、微分$partial \/ partial x^mu$が下つき添字の量として変わることを示し、#strong[4元勾配] $partial_mu$を使える],
  [連続の式を$partial_mu J^mu = 0$と書き、電荷の保存がどの慣性系でも成り立つことを説明できる],
)

#prereq[第30巻第1・2節（4元ベクトル、添字の上げ下げ、和の規約、4元速度）、第29巻第3・#box[4節]（ローレンツ変換、長さの縮み）、第15巻第9節と第21巻第1節（連続の式）、第4巻第7節（多変数の連鎖律）]

#part[なぜこれが必要？]

第29巻では、マクスウェル方程式に現れる光速$c$を手がかりに、光速不変の原理を学びました。

慣性系を変えたとき、電荷密度や電流密度が変わっても、方程式は同じ形を保つでしょうか。

第30巻で力学に使った4元ベクトルを、今度は電磁気学に使います。

まず、導線と一緒に静止している人と、導線の中の電子と一緒に動く人が測る電荷密度を比べましょう。

#recall(src: [第30巻第1・2節、第29巻第3・4節、第15巻第9節、第21巻第1節、第4巻第7節])[
  - 4元ベクトルと4元速度（第30巻第1・2節）：$U^mu=gamma_u (c,bold(u))$は4元ベクトルです。一般に4元ベクトルは、慣性系を変えると$A'^mu = Lambda^mu""_nu A^nu$と変わる量です。上と下に1回ずつ現れた添字は和をとります。下つき添字の成分$A_mu = eta_(mu nu) A^nu$は、時間成分の符号だけが変わり
    $ A'_0 = gamma (A_0 + beta A_1), quad A'_1 = gamma (A_1 + beta A_0) $
    と変わります。
  - ローレンツ変換と長さの縮み（第29巻第3・4節）：変換は
    $ c t' = gamma (c t - beta x), quad x' = gamma (x - beta c t) $
    です。止まって見える系で長さ$L_0$の物体は、速さ$u$で動いて見える系では、運動の向きに$L_0 \/ gamma_u$に縮みます（$gamma_u = 1 \/ sqrt(1 - u^2 \/ c^2)$）。
  - 連続の式（第15巻第9節、第21巻第1節）：電荷は生まれたり消えたりしないので、電荷密度$rho$と電流密度$bold(J)$は
    $ (partial rho) / (partial t) + op("div") bold(J) = 0 $
    を満たします。
  - 多変数の連鎖律（第4巻第7節）：$f(x, t)$の$x$、$t$が、さらに$x'$、$t'$の関数のとき
    $ (partial f) / (partial t') = (partial x) / (partial t') (partial f) / (partial x) + (partial t) / (partial t') (partial f) / (partial t) $
    です。
]

#part[4元電流]

#step(1, [動く電荷の密度])[
  同じ速度$bold(u)$で動く電荷の集まりを考えます。電荷が止まって見える系での電荷密度を$rho_0$とします。

  電荷の量は、どの慣性系で数えても同じです（原子が、中の電子の動きの速さによらず電気的に中性であることなどから確かめられています）。

  一方、電荷を含む体積は、運動の向きに$1 \/ gamma_u$に縮みます。そのため、電荷が速度$bold(u)$で動いて見える系では、電荷密度と電流密度は
  $ rho = gamma_u rho_0, quad bold(J) = rho bold(u) = gamma_u rho_0 bold(u) $
  です。これを並べると
  $ (c rho, bold(J)) = rho_0 gamma_u (c, bold(u)) = rho_0 U^mu $
  となります。右辺は、電荷の静止系で測った密度$rho_0$と4元速度$U^mu=gamma_u (c,bold(u))$の積です。$rho_0$は不変なので、この積は4元速度と同じように変換されます。
]

#definition(title: [定義　4元電流])[
  電荷密度$rho$と電流密度$bold(J)$を並べた4元ベクトル
  $ J^mu = (c rho, J_x, J_y, J_z) $
  を、#strong[4元電流]（four-current）と呼びます。
]

#readeq[
  - #strong[いくつかの種類の電荷]：陽イオンと電子のように、速さの違う電荷が混ざっていても、それぞれの4元電流の和は4元ベクトルなので、全体の$J^mu$も4元ベクトルです。
  - #strong[密度は変わる]：電荷の量は慣性系によりませんが、電荷密度$rho$は慣性系によって変わります。4元電流の時間成分$c rho$は、変換するときに電流密度と混ざるからです。
  - #strong[不変な組み合わせ]：同じ速度で動く1種類の電荷では$J_mu J^mu = -(c rho_0)^2$です。どの慣性系でも、止まって見える系の電荷密度がわかります。
  - #strong[単位と確かめ]：$c rho$の単位は#box[(m/s)(C/m³)] = A/m²で、$bold(J)$と同じです。$u -> 0$では$gamma_u -> 1$で、止まった電荷の$(c rho_0, 0, 0, 0)$に戻ります。
]

#example("read-1",split:false,title: [電流が流れる導線を、電子と一緒に動く系で見る])[
  導線の中で、陽イオンが止まり、電子が速さ$u$で$+x$の向きに動いています。導線の系では、陽イオンの電荷密度を$rho_+$、電子の電荷密度を$-rho_+$として、導線は電気的に中性です（$rho = 0$）。

  電流密度は$J_x = -rho_+ u$で、4元電流は$(0, -rho_+ u, 0, 0)$です。電子と一緒に動く系（$beta = u \/ c$）へ変換すると
  $ c rho' = gamma (c rho - beta J_x) = gamma beta rho_+ u, quad rho' = gamma rho_+ u^2 / c^2 > 0 $
  です。電子の系では、陽イオンが動いて間隔が縮み、電子は止まって間隔が広がるので、導線は正に帯電して見えます（図1.1）。
]

#zu("1.1", fig11, [電流が流れる導線を、2つの慣性系で見る（間隔の違いは大きく誇張している）。(a)導線の系では、陽イオン（橙）と電子（青）の間隔は同じで、導線は中性。(b)電子と一緒に動く系では、陽イオンの間隔が縮み、電子の間隔が広がって、導線は正に帯電して見える。])

#part[4元勾配]

#step(2, [微分の変わり方])[
  Sの座標の関数$f(c t, x)$を、S′の座標$(c t', x')$の関数とみます。$c t = gamma (c t' + beta x')$、$x = gamma (x' + beta c t')$なので、連鎖律から
  $ (partial f) / (partial (c t')) = (partial (c t)) / (partial (c t')) (partial f) / (partial (c t)) + (partial x) / (partial (c t')) (partial f) / (partial x) = gamma ((partial f) / (partial (c t)) + beta (partial f) / (partial x)) $
  $ (partial f) / (partial x') = gamma ((partial f) / (partial x) + beta (partial f) / (partial (c t))) $
  です。$c t'=gamma(c t-beta x)$と比べると、微分の変換では$beta$の符号が逆です。これは添字を下げた$A_mu$の変換と同じです。
]

#definition(title: [定義　4元勾配])[
  時空の座標$x^mu = (c t, x, y, z)$についての微分を並べた
  $ partial_mu = (partial) / (partial x^mu) = (1 / c (partial) / (partial t), thin (partial) / (partial x), thin (partial) / (partial y), thin (partial) / (partial z)) $
  を、#strong[4元勾配]（four-gradient）と呼びます。下つき添字の4元ベクトルとして変わり、添字を上げると$partial^mu = eta^(mu nu) partial_nu = (-(1 \/ c) partial \/ partial t, nabla)$です。
]

#readeq[
  - #strong[不変な組み合わせ]：$partial_mu$は下つき添字の量なので、上つき添字の4元ベクトルと組んだ$partial_mu A^mu$は、どの慣性系でも同じ値になります。
  - #strong[添字の位置]：座標$x^mu$の添字は上ですが、それで微分した$partial_mu$の添字は下です。分母にある上つき添字は、下つき添字の役をします。
  - #strong[単位]：$x^0 = c t$も長さなので、4つの成分はどれも1/mの単位です。
]

#step(3, [連続の式を4元ベクトルで書く])[
  4元勾配と4元電流を組むと
  $ partial_mu J^mu = 1 / c (partial (c rho)) / (partial t) + (partial J_x) / (partial x) + (partial J_y) / (partial y) + (partial J_z) / (partial z) = (partial rho) / (partial t) + op("div") bold(J) $
  で、連続の式は
  $ partial_mu J^mu = 0 $
  と書けます。左辺は、どの慣性系でも同じ値の量なので、1つの慣性系で0なら、どの慣性系でも0です。電荷の保存は、どの慣性系でも成り立ちます。
]

#stuck[
  #qa(
    [電荷の量が変わらないのに、電荷密度が変わるのはなぜですか。],
    [電荷を含む体積が、運動の向きに縮むからです。同じ量の電荷が小さな体積に入るので、密度は$gamma_u$倍になります。],
  )
  #qa(
    [ステップ2で、$partial (c t) \/ partial (c t')$を逆の変換から読むのはなぜですか。],
    [$f$はもともと$(c t, x)$の関数で、それを$(c t', x')$の関数とみなおしているからです。$(c t, x)$を$(c t', x')$で表す式、つまり逆の変換が必要です。],
  )
]

#misread[
  「電流の流れる導線は、どの慣性系で見ても電気的に中性」は誤りです。#study-ref("read-1")[解説例「電流が流れる導線を、電子と一緒に動く系で見る」]のとおり、導線の系で中性でも、電子と一緒に動く系では正に帯電して見えます。

  この小さな電荷が、導線の系で磁場の力として見えていたものを、別の系では電場の力として説明します（第5節）。
]

#summary[電荷密度と電流密度は、4元電流$J^mu = (c rho, bold(J))$の成分です。\ 4元勾配$partial_mu$と組むと、連続の式は$partial_mu J^mu = 0$と書けます。]

#exercise("E1-0", [電荷密度が消える速さ],kind:[例題])[
正負の電荷が流れる領域で、4元電流は$J^mu=(3,5,0,0)$~A/m²です。$x$軸に沿って動く慣性系で電荷密度が0になるように、系の速度$V$を決めてください。その系で電流密度はいくらですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  ある系で止まって見える電荷があり、その電荷密度は$rho_0 = 1.0 times 10^(-6) space "C/m"^3$です。$c = 3.0 times 10^8$~m/sとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この系に対して$x$の向きに$beta = 0.60$で動くS′での、電荷密度と電流密度を求めなさい。],
    [(2)　$J_mu J^mu$が、2つの系で同じであることを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  4元勾配の計算に慣れます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$partial_mu x^mu$を求めなさい。],
    [(2)　$partial_mu (x_nu x^nu) = 2 x_mu$を示しなさい。],
    [(3)　$f = sin(k x - omega t)$について、$partial_mu f$を成分で書きなさい。],
    [(4)　$rho = rho_1 cos(k x - omega t)$、$J_x = (omega \/ k) rho$、$J_y = J_z = 0$（$rho_1$は定数）のとき、$partial_mu J^mu$を求めなさい。また、電荷の保存がどの慣性系でも成り立つ理由を説明しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  断面積$1.0 space "mm"^2$の電気的に中性な銅線に2.0~Aの電流が流れ、電子は平均の速さ$1.5 times 10^(-4)$~m/sで動いています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　導線の系での、陽イオンの電荷密度と線密度（長さあたりの電荷）を求めなさい。],
    [(2)　電子と一緒に動く系で、導線が帯びて見える電荷の線密度を求めなさい（光の速さは$3.0 times 10^8$~m/s）。],
  )
]

#deepdive[
  電荷が慣性系によらないことは、とても精密に確かめられています。原子や分子の中の電子の速さは、種類によって大きく違います（重い原子の内側の電子は、光の速さにくらべられるほど速く動きます）。

  それでも、測定できるかぎり、原子や分子は電気的に中性です。もし電荷が速さで変わるなら、さまざまな原子や分子が、わずかに帯電してしまうはずです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([電荷密度と電流密度を4元電流にまとめられる], [ステップ1、定義（4元電流）、式を読む、#study-ref("read-1")[解説例「電流が流れる導線を、電子と一緒に動く系で見る」]、図1.1、よくある誤解、確認問題1.1・1.3]),
  ([4元勾配が下つき添字の量として変わることを示し、使える], [ステップ2、定義（4元勾配）、式を読む、手が止まりやすいところ、確認問題1.2]),
  ([連続の式を$partial_mu J^mu = 0$と書き、どの慣性系でも成り立つ理由を言える], [ステップ3、確認問題1.2]),
)

#nextsec([第2節　4元ポテンシャル])[
  スカラーポテンシャルとベクトルポテンシャルも、1つの4元ベクトルにまとめられます。ローレンツゲージでは、4つの成分が同じ形の波動方程式を満たします。
]
]
