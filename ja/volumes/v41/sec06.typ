#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.2：水素原子のエネルギー準位。E_n = −13.6 eV/n²（n = 1〜4）を、l = 0〜3の列に分けて描く（nごとにl = 0〜n − 1）。
// 右の矢印は光を出す移り変わり：2 → 1（122 nm）、3 → 2（656 nm）、4 → 2（486 nm）。破線はE = 0（電子が離れる）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.36
  let cols = (1.3, 2.5, 3.7, 4.9)
  let en = (-13.6, -3.4, -13.6 / 9, -13.6 / 16)
  line((1.0, 0), (5.4, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((5.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$0$（電子が離れる）])
  for n in range(1, 5) {
    let y = en.at(n - 1) * sy
    for l in range(n) {
      let x = cols.at(l)
      line((x - 0.32, y), (x + 0.32, y), stroke: 1.3pt + c.blue)
    }
  }
  content((0.85, en.at(0) * sy), anchor: "east", lab(size: 8pt)[$n = 1$（$-13.6$~eV）])
  content((0.85, en.at(1) * sy), anchor: "east", lab(size: 8pt)[$n = 2$（$-3.40$~eV）])
  content((0.85, en.at(2) * sy - 0.02), anchor: "north-east", lab(size: 8pt)[$n = 3$（$-1.51$~eV）])
  content((0.85, en.at(3) * sy + 0.02), anchor: "south-east", lab(size: 8pt)[$n = 4$（$-0.85$~eV）])
  let heads = ([$l = 0$], [$l = 1$], [$l = 2$], [$l = 3$])
  for i in range(4) {
    content((cols.at(i), en.at(0) * sy - 0.15), anchor: "north", lab(size: 8pt)[#heads.at(i)])
  }
  let arrows = ((5.8, 2, 1, [122~nm]), (6.5, 3, 2, [656~nm]), (7.6, 4, 2, [486~nm]))
  for (x, nu, nl, t) in arrows {
    line((x, en.at(nu - 1) * sy), (x, en.at(nl - 1) * sy), stroke: 1.0pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  }
  content((5.9, (en.at(1) + en.at(0)) / 2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[122~nm])
  content((6.5, en.at(1) * sy - 0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[656~nm])
  content((7.6, en.at(1) * sy - 0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[486~nm])
})

// 図6.1：l = 0の級数の和から作ったu(ρ) = ρ e^{−κρ} f(ρ)（fは漸化式の級数）。κ = 1（青）では級数が1項で終わり ρe^{−ρ}。
// κ = 0.95（橙）と κ = 1.05（灰色の破線）では級数が終わらず、遠くでe^{κρ} のように大きくなる（|u| > 0.58で描くのを止める）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 2.4
  let useries(kap, rho) = {
    let cc = 1.0
    let tot = 0.0
    let pw = 1.0
    for k in range(120) {
      tot += cc * pw
      pw = pw * rho
      cc = cc * 2 * (kap * (k + 1) - 1) / ((k + 1) * (k + 2))
    }
    rho * calc.exp(-kap * rho) * tot
  }
  line((0, 0), (9.0 * sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -0.62 * sy), (0, 0.66 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((9.0 * sx + 0.35, 0), anchor: "west", lab(size: 8pt)[$rho = r slash a_0$])
  content((0, 0.68 * sy), anchor: "south", lab(size: 8pt)[$u$])
  for t in (3, 6, 9) {
    line((t * sx, 0), (t * sx, -0.07), stroke: 0.6pt + c.sub)
    content((t * sx, -0.1), anchor: "north", lab(size: 8pt)[$#t$])
  }
  let styles = ((1.0, 1.0pt + c.blue), (0.95, 1.0pt + c.orange), (1.05, (paint: c.sub, thickness: 1.0pt, dash: "dashed")))
  for (kap, st) in styles {
    let pts = ()
    for i in range(181) {
      let rho = i * 0.05
      let v = useries(kap, rho)
      if calc.abs(v) > 0.58 { break }
      pts.push((rho * sx, v * sy))
    }
    line(..pts, stroke: st)
  }
  content((5.6 * sx, 0.10 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$kappa = 1$（終わる）])
  content((5.2 * sx, 0.48 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa = 1.05$])
  content((4.3 * sx, -0.48 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$kappa = 0.95$])
})

#opener(no: 6, title: [水素原子のエネルギー], subtitle: [級数が途中で終わる条件から、エネルギーが$1 slash n^2$に比例してとびとびになる])

#goals(time: [80〜100分],
  [水素原子の動径方程式を、#strong[ボーア半径]を長さの単位にして、単位のない形に書ける],
  [遠くと原点の近くのふるまいを取り出し、級数解法で、級数が途中で終わる条件から#strong[水素原子のエネルギー準位]を導ける],
  [#strong[主量子数] $n$と$l$の関係と、エネルギーが$n^2$重に縮退することを説明し、出る光の波長を計算できる],
)

#prereq[第5節（動径方程式）、第26巻第7節（級数解法）、第6巻第3節（換算質量）、第17巻第1節（クーロンの法則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水素の気体に放電すると、決まった波長の光だけが出ます。水素原子のエネルギーがとびとびだからです。

この節では、陽子と電子のクーロン引力を第5節の動径方程式に入れ、第26巻のルジャンドル多項式と同じ「級数が途中で終わる」条件から、そのとびとびのエネルギーを導きます。

#recall(src: [第5節、第26巻第7節、第6巻第3節、第17巻第1節])[
  - 動径方程式（第5節）：$u = r R$は次の式を満たし、$u(0) = 0$、原点の近くで$u prop r^(l + 1)$です。
    $ -ℏ^2 / (2 m) u'' + (V + (ℏ^2 l (l + 1)) / (2 m r^2)) u = E u $
  - 級数解法（第26巻第7節）：解をべき級数でおき、係数を漸化式で順に決めます。ルジャンドル方程式では、級数が途中で終わらないと$x = plus.minus 1$で無限大になりました。
  - 換算質量（第6巻第3節）とクーロンの法則（第17巻第1節）：2~つの物体の相対運動は、質量$mu = m_1 m_2 slash (m_1 + m_2)$の1~つの物体の運動と同じです。電荷$q_1$、$q_2$のポテンシャルエネルギーは$q_1 q_2 slash (4 pi epsilon_0 r)$です（第17巻第7節）。
]

#part[単位をそろえる]

#step(1, [水素原子の動径方程式])[
  陽子（電荷$e$）と電子（電荷$-e$）のポテンシャルエネルギーは$V(r) = -e^2 slash (4 pi epsilon_0 r)$です。2~つの相対運動は、換算質量$mu = m_e m_p slash (m_e + m_p)$の粒子の運動です。

  陽子は電子の約1840~倍重いので、$mu$は電子の質量$m_e$と0.05%しかちがいません。この節と次の節では、$mu$を$m_e$と書きます。動径方程式は
  $ -ℏ^2 / (2 m_e) (dif^2 u) / (dif r^2) + (-e^2 / (4 pi epsilon_0 r) + (ℏ^2 l (l + 1)) / (2 m_e r^2)) u = E u $
  です。
]

#step(2, [長さとエネルギーの単位])[
  広がりが$a$程度の状態では、運動エネルギーは$ℏ^2 slash (m_e a^2)$の程度、ポテンシャルエネルギーは$e^2 slash (4 pi epsilon_0 a)$の程度です。

  2~つが等しくなる長さを、長さの単位$a_0$にします（下の定義）。$r = a_0 rho$とおくと$dif^2 u slash upright(d) r^2 = (1 slash a_0^2) dif^2 u slash upright(d) rho^2$なので、方程式を$E_"R" = ℏ^2 slash (2 m_e a_0^2)$で割ると、$a_0$の決め方から$e^2 slash (4 pi epsilon_0 a_0) = 2 E_"R"$となり
  $ (dif^2 u) / (dif rho^2) = (-2 / rho + (l (l + 1)) / rho^2 - epsilon) u, quad epsilon = E / E_"R" $
  です。単位のない数$rho$と$epsilon$だけの式になりました。
]

#definition(title: [定義　ボーア半径])[
  $ a_0 = (4 pi epsilon_0 ℏ^2) / (m_e e^2) approx 5.29 times 10^(-11) "m" $
  を、#strong[ボーア半径]（Bohr radius）と呼びます。エネルギーの単位は次のとおりです。
  $ E_"R" = ℏ^2 / (2 m_e a_0^2) = (m_e e^4) / (2 (4 pi epsilon_0)^2 ℏ^2) approx 13.6 "eV" $
]

#part[級数で解く]

#step(3, [遠くと原点の近くを取り出す])[
  束縛状態では$E < 0$なので、$epsilon = -kappa^2$（$kappa > 0$）とおきます。遠くでは$1 slash rho$の項が小さくなり、$u'' approx kappa^2 u$です。解は$ee^(-kappa rho)$と$ee^(kappa rho)$で、規格化できるのは$ee^(-kappa rho)$です。

  原点の近くでは$u prop rho^(l + 1)$です（第5節）。そこで
  $ u = rho^(l + 1) ee^(-kappa rho) f(rho) $
  とおき、残りの$f$を求めます。
]

#step(4, [$f$の方程式])[
  $g = rho^(l + 1) ee^(-kappa rho)$とおくと、$g' = ((l + 1) slash rho - kappa) g$で、もう1回微分して整理すると
  $ g'' = ((l (l + 1)) / rho^2 - (2 kappa (l + 1)) / rho + kappa^2) g $
  です。$u = g f$から$u'' = g'' f + 2 g' f' + g f''$で、これをステップ2の式に入れて$g$で割ると、$l (l + 1) slash rho^2$と$kappa^2$の項が両辺で打ち消し合い
  $ f'' + 2 ((l + 1) / rho - kappa) f' + 2 / rho (1 - kappa (l + 1)) f = 0 $
  です。$rho$をかけると、$rho f'' + 2 (l + 1 - kappa rho) f' + 2 (1 - kappa (l + 1)) f = 0$です。
]

#step(5, [級数でおいて、漸化式を作る])[
  $f = sum_(k = 0)^infinity c_k rho^k$（$c_0 != 0$）とおきます。$rho f''$と$2 (l + 1) f'$は$rho^(k - 1)$の項、$-2 kappa rho f'$と最後の項は$rho^k$の項を作ります。$rho^k$の係数をまとめると
  $ (k + 1) k c_(k + 1) + 2 (l + 1)(k + 1) c_(k + 1) - 2 kappa k c_k + 2 (1 - kappa (l + 1)) c_k = 0 $
  なので、漸化式は
  $ c_(k + 1) = (2 (kappa (k + l + 1) - 1)) / ((k + 1)(k + 2 l + 2)) c_k $
  です。
]

#step(6, [級数は途中で終わらなければならない])[
  級数が終わらないとします。$k$が大きいと、漸化式の比は$c_(k + 1) slash c_k approx 2 kappa slash k$です。これは$ee^(2 kappa rho) = sum (2 kappa)^k rho^k slash k!$の係数の比と同じなので、$rho$が大きいところで$f$は$ee^(2 kappa rho)$のように大きくなり、$u$は$ee^(kappa rho)$のように増えて、規格化できません（図6.1）。

  したがって、ある$k = n_r$で分子が0になり、級数が終わる必要があります。
  $ kappa (n_r + l + 1) = 1 quad (n_r = 0, 1, 2, dots) $
  このとき$f$は$n_r$次の多項式です。
]

#zu("6.1", fig61, [$l = 0$の$u(rho)$を、漸化式の級数の和から描いたもの。$kappa = 1$では級数が1項で終わり、$u = rho ee^(-rho)$が遠くで0に近づく。$kappa$が少しでもずれると級数は終わらず、遠くで限りなく大きくなる。])

#definition(title: [定義　主量子数])[
  級数の次数$n_r$と$l$から作った正の整数$n = n_r + l + 1$を、#strong[主量子数]（principal quantum number）と呼びます。

  $n$を決めると、$l$は$0, 1, dots, n - 1$のどれかです。
]

#theorem(title: [水素原子のエネルギー準位])[
  ステップ6の条件は$kappa = 1 slash n$で、$epsilon = -1 slash n^2$です。水素原子のエネルギーは
  $ E_n = -E_"R" / n^2 = -(m_e e^4) / (2 (4 pi epsilon_0)^2 ℏ^2) 1 / n^2 approx -(13.6 "eV") / n^2 quad (n = 1, 2, 3, dots) $
  です。これを、#strong[水素原子のエネルギー準位]と呼びます。
]

#readeq[
  - #strong[意味]：エネルギーは主量子数$n$だけで決まり、$l$によりません。$n$を決めると、$l = 0, dots, n - 1$のそれぞれに$2 l + 1$~個の状態があるので、合わせて$n^2$~個の状態が縮退しています（図6.2）。$1 + 3 + 5 + dots.c + (2 n - 1) = n^2$です。
  - #strong[確かめ]：基底状態のエネルギーは$E_1=-13.6$~eVです。電子を引き離すのに必要な最小エネルギーは$-E_1=13.6$~eVで、実験値と合います。ボーア模型の値とも同じです。
  - #strong[大きさ]：遠くの$u$は、いちばん高い次数の項$rho^(l + 1 + n_r) = rho^n$と$ee^(-rho slash n)$の積で、これは$rho = n^2$で最大です。広がりの目安は$n^2 a_0$です（第7節）。
]

#zu("6.2", fig62, [水素原子のエネルギー準位（$n = 1$〜$4$）。同じ$n$の準位は$l$によらず同じ高さで、$n$ごとに$n^2$~個の状態がある。右の矢印は光を出す移り変わりとその波長。])

#example("read-6",split:false,title: [水素の光の波長])[
  $n = 3$から$n = 2$へ移るとき、出る光子のエネルギーは
  $ E_3 - E_2 = 13.6 "eV" times (1 / 4 - 1 / 9) approx 1.89 "eV" $
  で、波長は$lambda = h c slash (E_3 - E_2) approx 1240 slash 1.89 approx 656$~nmの赤い光です。$n = 2$から$n = 1$へは$13.6 times 3 slash 4 approx 10.2$~eVで、$lambda approx 122$~nmの紫外線です。

  $n = 2$へ移る光（$n = 3, 4, 5, dots$から）は、はじめの数本が目に見える光で、$n$が大きくなると、$13.6 slash 4 = 3.40$~eVの波長365~nm（紫外線）に近づきます。
]

#stuck[
  #qa(
    [同じ$n$で$l$がちがう状態のエネルギーが同じなのは、なぜですか。],
    [ステップ6の条件が、$n_r$と$l$の和$n_r + l + 1$だけで決まるからです。$l$を1増やして$n_r$を1減らしても、エネルギーは変わりません。エネルギーが$n_r + l$の和だけで決まるのは、クーロンポテンシャル（$-1 slash r$に比例）の特別な性質です。第5節の球の井戸では、$l$がちがうとエネルギーもちがいました。],
  )
]

#misread[
  「主量子数$n$が同じ状態は、動径方向の節の数も同じだ」は誤りです。$f$は$n_r = n - l - 1$次の多項式で、動径方向の節（$R=0$になる正の$r$）は$n - l - 1$~個です。

  $n = 2$でも、$l = 0$なら節は1~つ、$l = 1$なら節はありません。
]

#summary[級数が途中で終わる条件から、水素原子のエネルギー$E_n = -13.6 "eV" slash n^2$が出ます。\ $n = n_r + l + 1$で、同じ$n$の$n^2$~個の状態が縮退します。]

#exercise("E6-0", [波長から元の準位を求める],kind:[例題])[
水素原子が未知の準位から$n=2$に直接移り、波長486~nmの光を出しました。$E_n=-E_"R" slash n^2$、$E_"R"=13.6$~eV、$h c=1240$~eV·nmとします。

出発した準位の主量子数を求め、その準位から電子を取り出すのに必要な最小エネルギーを答えてください。原子核は静止しているとします。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  ボーア半径とエネルギーの単位を求めます。$epsilon_0=8.85 times 10^(-12)$~F/m、$ℏ=1.055 times 10^(-34)$~J·s、$m_e=9.11 times 10^(-31)$~kg、$e=1.602 times 10^(-19)$~Cとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$a_0$と$E_"R"$を、定数の値から求めなさい。],
    [(2)　$E_"R" = e^2 slash (8 pi epsilon_0 a_0)$を示し、いちばん低い状態の束縛のエネルギーが、陽子から$a_0$離れた電子のポテンシャルエネルギーの絶対値の半分になることを説明しなさい。],
    [(3)　原子核の電荷が$Z e$のイオン（電子は1~つ）では、エネルギーが$-Z^2 E_"R" slash n^2$になることを示し、$"He"^+$（$Z = 2$）の$E_1$を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  級数の係数を求め、どの次数で級数が終わるかを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$rho f''+2(l+1-kappa rho)f'+2(1-kappa(l+1))f=0$に$f=sum_(k=0)^infinity c_k rho^k$を代入し、$c_(k+1)$を$c_k$で表しなさい。],
    [(2)　$n = 2$、$l = 0$で$f$を求め、$u = rho (1 - rho slash 2) ee^(-rho slash 2)$（定数倍をのぞく）を示しなさい。],
    [(3)　$n = 3$の状態を$(l, m)$で数えて9~個あることを確かめ、各$l$で動径方向に節がいくつあるか答えなさい。],
  )
]

#exercise("s6.3", [6.3])[
  $E_n=-E_"R" slash n^2$、$E_"R"=13.6$~eV、$h c=1240$~eV·nmとして水素の光の波長を調べます。(1)と(2)では原子核の運動を無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$n = 5$、$6$から$n = 2$へ移るときの波長を求めなさい。],
    [(2)　$n>2$から$n=2$へ移る光の波長が、有限の$n$では常に系列の短波長側の極限値より長いことを説明し、極限値を有効数字3~桁で求めなさい。],
    [(3)　換算質量を使うと$E_"R"$は$mu slash m_e$~倍になります。水素で波長656~nmの線は、原子核の質量が陽子の約2~倍の重水素では、どちらへ何nmずれますか（$m_e slash m_p approx 1 slash 1836$）。],
  )
]

#deepdive[
  クーロン引力のもとでは、エネルギーは主量子数$n$だけで決まります。これは回転対称性だけからは導けません。

  たとえば$n=2$では、$l=0$の1つの状態と$l=1$の3つの状態が同じエネルギーをもちます。回転で$l$の値は変えられないため、この2組を回転だけで結びつけることはできません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([水素原子の動径方程式を、ボーア半径を単位にして単位のない形に書ける], [ステップ1・2、定義（ボーア半径）、確認問題6.1]),
  ([級数解法で、級数が終わる条件からエネルギー準位を導ける], [ステップ3〜6、図6.1、定義（主量子数）、定理、確認問題6.2]),
  ([$n$と$l$の関係と$n^2$重の縮退を説明し、光の波長を計算できる], [式を読む、図6.2、#study-ref("read-6")[解説例「水素の光の波長」]、手が止まりやすいところ、よくある誤解、確認問題6.2・6.3]),
)

#nextsec([第7節　水素原子の波動関数])[
  漸化式から、$n <= 3$の動径関数を具体的に作ります。電子が原子核からどれくらいの距離にいるかを、確率の分布で見ます。
]
]
