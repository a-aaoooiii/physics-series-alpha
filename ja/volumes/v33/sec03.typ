#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：F(T, V)をTとVで1回ずつ偏微分する2つの順番。上の道は −Sを経て −(∂S/∂V)_T、下の道は −Pを経て −(∂P/∂T)_V。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let card(p, body, col) = {
    rect((p.at(0) - 1.05, p.at(1) - 0.36), (p.at(0) + 1.05, p.at(1) + 0.36), stroke: 0.9pt + col, fill: white, radius: 0.08)
    content(p, lab(size: 8pt)[#body])
  }
  card((0, 1.0), [$F(T, V)$], c.ink)
  card((3.2, 2.0), [$-S$], c.blue)
  card((3.2, 0), [$-P$], c.orange)
  card((7.2, 2.0), [$-(partial S slash partial V)_T$], c.blue)
  card((7.2, 0), [$-(partial P slash partial T)_V$], c.orange)
  arr((1.05, 1.25), (2.15, 1.85), color: c.blue)
  content((1.45, 1.75), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$T$で偏微分])
  arr((1.05, 0.75), (2.15, 0.15), color: c.orange)
  content((1.45, 0.25), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$V$で偏微分])
  arr((4.25, 2.0), (6.15, 2.0), color: c.blue)
  content((5.2, 2.15), anchor: "south", lab(size: 8pt, fill: c.blue)[$V$で偏微分])
  arr((4.25, 0), (6.15, 0), color: c.orange)
  content((5.2, -0.15), anchor: "north", lab(size: 8pt, fill: c.orange)[$T$で偏微分])
  line((7.2, 1.64), (7.2, 0.36), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((7.35, 1.0), anchor: "west", lab(size: 8pt, fill: c.green)[順序交換で等しい])
})

#opener(no: 3, title: [マクスウェルの関係式], subtitle: [2回の偏微分の順序を入れ替えて、エントロピーの変化を測定値で表す])

#goals(time: [70〜90分],
  [自由エネルギーなどの2回の偏微分の順序交換から、4つの#strong[マクスウェルの関係式]を導ける],
  [マクスウェルの関係式を使って、$(partial U slash partial V)_T$を状態方程式で書き、理想気体のジュールの法則を導ける],
  [エントロピーの変化や、温度一定で出入りする熱を、測りやすい量（圧力・体積・温度の関係）から計算できる],
)

#prereq[第2節（$U$、$F$、$H$、$G$の全微分）、第4巻第6節（偏微分の順序交換）、第32巻第2〜4節（状態方程式、第一法則、ジュールの法則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

液体を一定の温度でゆっくり圧縮すると、どれだけの熱が出入りするでしょうか。可逆的な圧縮なら、液体が受け取る熱は$T Delta S$です。ところが、エントロピーの変化を直接読み取る計器はありません。

第2節で求めた自由エネルギーの全微分を使うと、圧力に対するエントロピーの変化率を、温度に対する体積の変化率から求められます。その鍵は、偏微分の順序を交換できることです。

第32巻で実験の事実として使ったジュールの法則も、ここで導けます。

#recall(src: [第2節、第4巻第6節、第32巻第2〜4節])[
  - 第一法則では、外からされた仕事を正とします。断熱容器で真空へ膨張するときは、熱も仕事も0なので、内部エネルギーは変わりません。
  - 4つの関数（第2節）：物質量を一定にすると、全微分は次のとおりです。
    $ dif U = T dif S - P dif V, quad dif F = -S dif T - P dif V \
    dif H = T dif S + V dif P, quad dif G = -S dif T + V dif P $
    たとえば$F(T, V)$からは$S = -(partial F slash partial T)_V$、$P = -(partial F slash partial V)_T$です。
  - 偏微分の順序交換（第4巻第6節）：2階の偏導関数が連続なら、微分の順序を交換できます。つまり$partial^2 f slash (partial x partial y) = partial^2 f slash (partial y partial x)$です。
  - 状態方程式（第32巻第2節）：圧力・体積・温度の関係で、理想気体では$P V = n R T$です。偏微分の右下の文字は、固定した変数です。
  - ジュールの法則（第32巻第4節）：理想気体の内部エネルギーは温度だけで決まります。第32巻では、真空への膨張の実験からとった性質として使いました。
]

#part[マクスウェルの関係式]

#step(1, [$F$を2回偏微分する])[
  物質量は一定とします。$F(T, V)$を、$T$で偏微分してから$V$で偏微分すると、$(partial F slash partial T)_V = -S$なので、$-(partial S slash partial V)_T$です。

  順番を逆にして、$V$で偏微分してから$T$で偏微分すると、$(partial F slash partial V)_T = -P$なので、$-(partial P slash partial T)_V$です（図3.1）。

  $F$の2回の偏微分がなめらかなら、偏微分の順序交換から2つは等しく
  $ ((partial S) / (partial V))_T = ((partial P) / (partial T))_V $
  です。左辺は温度一定で体積を変えたときのエントロピーの変化で、直接は測れません。右辺は、体積一定で温めたときの圧力の上がり方で、状態方程式からわかります。
]

#zu("3.1", fig31, [$F(T, V)$を$T$と$V$で1回ずつ偏微分する2つの順番。上の道（青）は$-S$を経て、下の道（橙）は$-P$を経る。偏微分の順序交換から、結果は等しい。])

#step(2, [ほかの3つの関数でも])[
  同じことを$U(S, V)$、$H(S, P)$、$G(T, P)$でも行います。それぞれ、全微分の2つの係数を、相手の変数で偏微分して等しいとおきます。
  - $U$：係数は$T$と$-P$なので、$(partial T slash partial V)_S = -(partial P slash partial S)_V$。
  - $H$：係数は$T$と$V$なので、$(partial T slash partial P)_S = (partial V slash partial S)_P$。
  - $G$：係数は$-S$と$V$なので、$-(partial S slash partial P)_T = (partial V slash partial T)_P$。
]

#theorem(title: [マクスウェルの関係式])[
  物質量が一定で、$U$、$F$、$H$、$G$の2回の偏微分がなめらかなとき、次の4つが成り立ちます。これらを、#strong[マクスウェルの関係式]（Maxwell relations）と呼びます。
  $ ((partial T) / (partial V))_S = -((partial P) / (partial S))_V, quad ((partial T) / (partial P))_S = ((partial V) / (partial S))_P $
  $ ((partial S) / (partial V))_T = ((partial P) / (partial T))_V, quad ((partial S) / (partial P))_T = -((partial V) / (partial T))_P $
]

#readeq[
  - #strong[符号]：全微分の2つの係数の符号が同じ（$H$の$T$と$V$）なら右辺の符号は$+$、違う（$U$の$T$と$-P$）なら$-$です。
  - #strong[単位]：$(partial S slash partial V)_T$はJ/(K·m³)、つまりPa/Kで、$(partial P slash partial T)_V$と同じです。
  - #strong[確かめ]：$C_V$が一定の理想気体の$S = C_V ln T + n R ln V + med "定数"$（#box[第32巻第8節]）では$(partial S slash partial V)_T = n R slash V$で、$P = n R T slash V$の$(partial P slash partial T)_V = n R slash V$と一致します。
]

#part[測りやすい量で書く]

#block(breakable:false)[
#step(3, [温度一定で体積を変えたときの内部エネルギー])[
  $dif U = T dif S - P dif V$で、温度を一定に保ち、両辺を$dif V$で割ると
  $ ((partial U) / (partial V))_T = T ((partial S) / (partial V))_T - P $
  です。右辺の$(partial S slash partial V)_T$を、マクスウェルの関係式で$(partial P slash partial T)_V$に置き換えると
  $ ((partial U) / (partial V))_T = T ((partial P) / (partial T))_V - P $
  です。右辺は、状態方程式だけで決まります。
]
]

#theorem(title: [エネルギーの式])[
  $ ((partial U) / (partial V))_T = T ((partial P) / (partial T))_V - P $
  が、どんな物質でも成り立ちます。
]

#example("read-5",split:false,title: [理想気体のジュールの法則を導く])[
  理想気体では$P = n R T slash V$なので、$(partial P slash partial T)_V = n R slash V$です。エネルギーの式に入れると
  $ ((partial U) / (partial V))_T = T (n R) / V - (n R T) / V = 0 $
  で、温度が同じなら、体積を変えても内部エネルギーは変わりません。第32巻では、ジュールの法則を実験からとりました。

  それが、状態方程式$P V = n R T$と、エントロピーが状態量であること（第二法則）から導けたのです。同じように$(partial H slash partial P)_T = V - T (partial V slash partial T)_P$を導くと（確認問題3.2）、理想気体では0なので、$H$も温度だけで決まります。
]

#step(4, [温度一定で圧力を上げたときに出る熱])[
  マクスウェルの関係式$(partial S slash partial P)_T = -(partial V slash partial T)_P$を使うと、温度一定で圧力を$dif P$上げたときのエントロピーの変化は
  $ dif S = -((partial V) / (partial T))_P dif P $
  です。可逆に行えば、入る熱は$T dif S$です。温めると膨らむ物質（$(partial V slash partial T)_P > 0$）では、温度一定で圧力を上げると、熱が出ていきます。

  体積が温度で変わる割合を、1~Kあたりの体積の増える割合$alpha = (1 slash V)(partial V slash partial T)_P$（体膨張率）で書くと、$dif S = -alpha V dif P$です。
]

#example("read-6",split:false,title: [水を押し縮めると出る熱])[
  20~°C（293~K）の水1.0~kg（体積$1.0 times 10^(-3)$~m³）を、温度一定のまま、ゆっくり圧力を$1.0 times 10^7$~Pa（約100気圧）上げます。

  水の体膨張率は$alpha = 2.1 times 10^(-4) space "K"^(-1)$です。体積の変化は小さいので$V$と$alpha$を一定とみなすと
  $ Delta S = -alpha V Delta P = -2.1 times 10^(-4) times 1.0 times 10^(-3) times 1.0 times 10^7 "J/K" = -2.1 "J/K" $
  です。出ていく熱は$T abs(Delta S) = 293 times 2.1$~J $approx 6.2 times 10^2$~Jです。
]

#stuck[
  #qa(
    [4つの式を覚えなければいけませんか。],
    [覚えなくてかまいません。使いたい偏微分（たとえば$(partial S slash partial P)_T$）の、固定する変数と微分している変数の組（$T$と$P$）で全微分が書ける関数（$G$）を選び、その全微分から、そのつど導けば十分です。],
  )
  #qa(
    [ステップ3で、$dif U = T dif S - P dif V$を「温度を一定に保ち、両辺を$dif V$で割る」とは、どういう意味ですか。],
    [$U$、$S$を$T$と$V$の関数と見て、温度を一定にしたまま体積だけを$dif V$変えたときの変化を考えます。そのとき$dif U = (partial U slash partial V)_T dif V$、$dif S = (partial S slash partial V)_T dif V$なので、両辺を$dif V$で割ると、ステップ3の式になります。],
  )
]

#misread[
  「ジュールの法則は、状態方程式とは別に、実験からとるしかない」は誤りです。熱力学的温度で$P V = n R T$が成り立てば、第二法則から$(partial U slash partial V)_T = 0$が出ます。

  逆に、ジュールの法則からは、気体の温度が熱力学的温度と一致することが出ます（第32巻第7節）。2つは、片方からもう片方が出る関係です。
]

#summary[2回の偏微分の順序交換から、マクスウェルの関係式が出ます。\ エントロピーの偏微分を状態方程式で書け、$(partial U slash partial V)_T = T (partial P slash partial T)_V - P$も出ます。]

#exercise("E3-0", [温めると縮む液体],kind:[例題])[
280~Kで液体を可逆的に等温圧縮し、圧力を2.0~MPa上げます。この範囲では試料全体の$(partial V slash partial T)_P$が一定で、値は$-0.050$~cm³/Kです。

試料のエントロピー変化と受け取る熱を求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif G = -S dif T + V dif P$から、$(partial S slash partial P)_T = -(partial V slash partial T)_P$を導きなさい。],
    [(2)　$dif H = T dif S + V dif P$から、$(partial T slash partial P)_S = (partial V slash partial S)_P$を導きなさい。],
  )
]

#exercise("s3.2", [3.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif H = T dif S + V dif P$と、確認問題3.1 (1)の関係を使って、$(partial H slash partial P)_T = V - T (partial V slash partial T)_P$を示しなさい。],
    [(2)　理想気体では、(1)の右辺が0になることを確かめなさい。],
    [(3)　理想気体1.0~molを300~Kに保ったまま、圧力を$1.0 times 10^5$~Paから$2.0 times 10^5$~Paまで、ゆっくり上げます。確認問題3.1 (1)の関係を使って、エントロピーの変化と、出ていく熱を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  理想気体に補正を加えた気体のモデルとして、状態方程式が$P = n R T slash V - a n^2 slash V^2$（$a$は正の定数）の気体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギーの式を使って、$(partial U slash partial V)_T$を求めなさい。],
    [(2)　定積熱容量$C_V$が一定とすると、$U = C_V T - a n^2 slash V + med "定数"$と書けることを示しなさい。],
    [(3)　この気体が、断熱壁の中で真空へ広がり、体積が$V_1$から$V_2$（$> V_1$）になると、温度はどう変わりますか。],
  )
]

#deepdive[
  マクスウェルの関係式は、2回の偏微分がなめらかなところで成り立ちます。液体と気体が入れ替わるところのように、なめらかでなくなるところは、第6節「相平衡と相図」で扱います。

  確認問題3.2の$(partial H slash partial P)_T$は、第8節「ファン・デル・ワールス気体」で、気体を栓に通して膨張させたときの温度の変化を求めるのに使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([4つのマクスウェルの関係式を導ける], [ステップ1・2、図3.1、定理、式を読む、手が止まりやすいところ、確認問題3.1]),
  ([エネルギーの式を導き、理想気体のジュールの法則を導ける], [第32巻第3節、本節ステップ3、定理（エネルギーの式）、#study-ref("read-5")[解説例「理想気体のジュールの法則を導く」]、よくある誤解、確認問題3.2・3.3]),
  ([エントロピーの変化や出入りする熱を、測りやすい量から計算できる], [ステップ4、#study-ref("read-6")[解説例「水を押し縮めると出る熱」]、確認問題3.2 (3)]),
)

#nextsec([第4節　応答係数])[
  熱容量や圧縮率のように、外から変化を与えたときの系の応えを表す量の間の関係を、ヤコビアンを使って整理します。
]
]
