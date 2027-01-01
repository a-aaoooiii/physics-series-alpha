#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：運動量の1~つの成分のボルツマン因子e^(−p²/(2mk_BT))。温度T（青の実線）と4T（橙の破線）。横は √(mk_BT)を単位としたp。右上に線の見本を置く。
// 面積は √(2πmk_BT)で、温度が4~倍になると幅も面積も2~倍になる。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 1.7
  line((-5.6 * sx, 0), (5.9 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 1.22 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.0 * sx, 0), anchor: "west", lab(size: 8pt)[$p_x slash sqrt(m k_"B" T)$])
  for k in (-4, -2, 2, 4) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt)[#k])
  }
  line((0, sy), (-0.08, sy), stroke: 0.5pt + c.sub)
  content((-0.08, sy + 0.12), anchor: "south-east", lab(size: 8pt)[1])
  fplot(u => calc.exp(-u * u / 2), -5.4, 5.4, sx: sx, sy: sy, n: 160, stroke: 1.2pt + c.blue)
  fplot(u => calc.exp(-u * u / 8), -5.4, 5.4, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((2.6 * sx, 1.05 * sy), (3.5 * sx, 1.05 * sy), stroke: 1.2pt + c.blue)
  content((3.7 * sx, 1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[温度$T$])
  line((2.6 * sx, 0.85 * sy), (3.5 * sx, 0.85 * sy), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((3.7 * sx, 0.85 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[温度$4 T$])
})

// 図3.2：1.0×10^5~Paのヘリウムを理想気体とみなしたときのz/N =（V/N）(2πmk_BT/h²)^(3/2)（両対数）。T^(5/2)に比例する。
// z/N = 1（赤の縦線）になるのは約1.9~K。それより十分高い温度で、古典的な扱いが使える。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 0.4
  let f(lt) = {
    let t = calc.pow(10, lt)
    let kb = 1.381e-23
    let hh = 6.626e-34
    let mm = 6.646e-27
    calc.log(kb * t / 1.0e5 * calc.pow(2 * calc.pi * mm * kb * t / (hh * hh), 1.5))
  }
  line((0, 0), (3.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -1.2 * sy), (0, 7.6 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.25 * sx, 0), anchor: "west", lab(size: 8pt)[$T$（K）])
  content((0.08, 7.7 * sy), anchor: "south-west", lab(size: 8pt)[$z slash N$])
  for (lt, t) in ((1, "10"), (2, "100"), (3, "1000")) {
    line((lt * sx, 0), (lt * sx, -0.08), stroke: 0.5pt + c.sub)
    content((lt * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.06, -0.08), anchor: "north-east", lab(size: 8pt)[1])
  for (ly, t) in ((2, $10^2$), (4, $10^4$), (6, $10^6$)) {
    line((0, ly * sy), (-0.08, ly * sy), stroke: 0.5pt + c.sub)
    content((-0.12, ly * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(f, 0, 3, sx: sx, sy: sy, n: 60, stroke: 1.3pt + c.blue)
  line((0.27 * sx, 0), (0.27 * sx, 1.25), stroke: 0.8pt + c.red)
  content((0.27 * sx + 0.08, 1.25), anchor: "south-west", lab(size: 8pt, fill: c.red)[$z = N$（約1.9~K）])
  content((2.15 * sx, 5.7 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[ヘリウム（$1.0 times 10^5$~Pa）])
  content((2.05 * sx, 2.2 * sy), anchor: "west", lab(size: 8pt)[古典的に扱える（$z >> N$）])
})

#opener(no: 3, title: [理想気体の分配関数], subtitle: [ガウス積分を使って状態方程式とエントロピーを導く])

#goals(time: [70〜90~分],
  [古典的な粒子1~つの分配関数を、相空間の積分とガウス積分で求められる],
  [区別できない$N$~個の粒子の分配関数$Z = z^N slash N!$（#strong[理想気体の分配関数]）から、自由エネルギー・状態方程式・内部エネルギーを導ける],
  [自由エネルギーを微分してエントロピーと化学ポテンシャルを求め、エントロピーが第35巻の結果と一致することを確かめられる],
)

#prereq[第1・2節（相空間の確率、分配関数、$F = -k_"B" T ln Z$）、第10巻第7節（ガウス積分）、第35巻第6・7節（理想気体のエントロピー、ギブスのパラドックス）、第34巻第6節（スターリングの公式）]

#part[なぜこれが必要？]

第35巻第6節では、理想気体の状態数を数えるのに、$3 N$~次元の球の体積を求め、ガンマ関数とスターリングの公式を使いました。かなりの手間でした。

温度が決まった系では、分配関数を計算すれば十分です。分配関数はボルツマン因子の和で、粒子どうしが力を及ぼし合わなければ、粒子1~つの分配関数の積になります。

粒子1~つの分配関数は、ガウス積分1~つで求まります。この節では、こうして理想気体の分配関数を求め、第35巻の結果（状態方程式、エネルギー、サッカー-テトロードの式）が、数行の微分で出てくることを確かめます。

#recall(src: [第1・2節、第10巻第7節、第35巻第6・7節、第34巻第6節])[
  - 相空間の確率と分配関数（第1・2節）：古典的な系の微視状態は相空間の体積$h^f$（$f$は自由度）ごとに1~つで、確率はボルツマン因子$ee^(-beta H)$に比例します。$Z = sum_i ee^(-beta E_i)$、$F = -k_"B" T ln Z$、$chevron.l E chevron.r = -partial ln Z slash partial beta$です。
  - ガウス積分（第10巻第7節）：$a > 0$のとき、$integral_(-infinity)^infinity ee^(-a x^2) dif x = sqrt(pi slash a)$です。
  - ギブスのパラドックス（第35巻第7節）：同じ種類の原子を入れかえても同じ微視状態なので、状態数を$N!$で割ります。そうして求めたエントロピーがサッカー-テトロードの式$S = N k_"B" [ln ((V slash N)(2 pi m k_"B" T slash h^2)^(3 slash 2)) + 5 slash 2]$です。
  - スターリングの公式（第34巻第6節）：$N$が大きいとき、$ln N! approx N ln N - N$です。
]

#part[粒子1~つの分配関数]

#step(1, [相空間の積分にする])[
  質量$m$の粒子1~つが、体積$V$の容器の中を力を受けずに動いています。エネルギーは$H = abs(bold(p))^2 slash (2 m)$です。

  微視状態は相空間の体積$h^3$ごとに1~つなので、ボルツマン因子の和は、相空間の積分を$h^3$で割ったものになります。
  $ z = 1 / h^3 integral dif^3 q integral dif^3 p thin ee^(-beta abs(bold(p))^2 slash (2 m)) $
  ここで$dif^3 q = upright(d) x dif y dif z$、$dif^3 p = upright(d) p_x dif p_y dif p_z$です。位置の積分は、被積分関数が位置によらないので、容器の体積$V$です。
]

#step(2, [運動量の積分は、ガウス積分の3乗])[
  $abs(bold(p))^2 = p_x^2 + p_y^2 + p_z^2$なので、ボルツマン因子は3~つの成分の積
  $ ee^(-beta abs(bold(p))^2 slash (2 m)) = ee^(-beta p_x^2 slash (2 m)) ee^(-beta p_y^2 slash (2 m)) ee^(-beta p_z^2 slash (2 m)) $
  に分かれ、運動量の積分は1~つの成分の積分の3乗です。ガウス積分で$a = beta slash (2 m)$とすると
  $ integral_(-infinity)^infinity ee^(-beta p_x^2 slash (2 m)) dif p_x = sqrt((2 pi m) / beta) = sqrt(2 pi m k_"B" T) $
  です（図3.1）。したがって
  $ z = V / h^3 (2 pi m k_"B" T)^(3 slash 2) = V ((2 pi m k_"B" T) / h^2)^(3 slash 2) $
  です。
]

#zu("3.1", fig31, [運動量の1~つの成分のボルツマン因子$ee^(-p_x^2 slash (2 m k_"B" T))$。温度$T$（青の実線）と$4 T$（橙の破線）。曲線の下の面積は$sqrt(2 pi m k_"B" T)$で、温度を4~倍にすると、幅も面積も2~倍になる。])

#readeq[
  - #strong[単位]：$2 pi m k_"B" T slash h^2$の単位は$"kg" dot "J" slash ("J" dot "s")^2 = "m"^(-2)$なので、$z$は単位をもたない数です。
  - #strong[意味]：$h slash sqrt(2 pi m k_"B" T)$は長さで、300~Kのヘリウムでは$5.0 times 10^(-11)$~mです。$z$は、容器の体積を、この長さの3乗で割った数です。
  - #strong[確かめ]：1~cm³のアルゴン（298~K）では$z approx 2.4 times 10^(26)$で、$1.0 times 10^5$~Paで入っている原子の数$2.4 times 10^(19)$よりずっと大きくなります。
]

#part[区別できない$N$~個の粒子]

#step(3, [$z^N$を$N!$で割る])[
  粒子どうしが力を及ぼし合わなければ、エネルギーは粒子ごとのエネルギーの和なので、第2節ステップ4から、分配関数は粒子1~つの分配関数の積$z^N$です。

  ただし、同じ種類の粒子を入れかえても同じ微視状態なので、第35巻第7節と同じく$N!$で割ります。
]

#theorem(title: [理想気体の分配関数])[
  質量$m$の同種の原子$N$~個からなる古典理想気体を考えます。内部状態が1つなら、#strong[理想気体の分配関数]（partition function of an ideal gas）は
  $ Z = frac(z^N,N!), quad z = V ((2 pi m k_"B" T) / h^2)^(3 slash 2) $
  です。スターリングの公式$ln N! approx N ln N - N$を使うと、自由エネルギーは
  $ F = -N k_"B" T [ln (V / N ((2 pi m k_"B" T) / h^2)^(3 slash 2)) + 1] $
  です。
]

#step(4, [状態方程式とエネルギー])[
  $F$のうち$V$によるのは$-N k_"B" T ln V$だけなので
  $ P = -((partial F) / (partial V))_(T, N) = (N k_"B" T) / V $
  で、理想気体の状態方程式です。エネルギーは
  $ ln Z = N ln V + (3 N) / 2 ln ((2 pi m) / (beta h^2)) - ln N! $
  を$beta$で微分して
  $ chevron.l E chevron.r = -(partial ln Z) / (partial beta) = (3 N) / (2 beta) = 3 / 2 N k_"B" T $
  です。第35巻第6節で状態数から導いた結果と、まったく同じです。
]

#part[エントロピーと化学ポテンシャル]

#step(5, [$F$を$T$と$N$で微分する])[
  $F$のうち$T$によるのは、前の$-N k_"B" T$と、かっこの中の$(3 slash 2) ln T$なので
  $ S = -((partial F) / (partial T))_(V, N) = N k_"B" [ln (V / N ((2 pi m k_"B" T) / h^2)^(3 slash 2)) + 1] + N k_"B" times 3 / 2 $
  です。$1 + 3 slash 2 = 5 slash 2$なので、これはサッカー-テトロードの式そのものです。次に、$F = -k_"B" T (N ln z - N ln N + N)$を$N$で微分すると、粒子1~個あたりの化学ポテンシャル（第2節の「式を読む」）は
  $ mu = ((partial F) / (partial N))_(T, V) = -k_"B" T ln (z / N) = -k_"B" T ln (V / N ((2 pi m k_"B" T) / h^2)^(3 slash 2)) $
  です。
]

#example("read-3",split:false,title: [アルゴンの化学ポテンシャル])[
  298~K、$1.0 times 10^5$~Paのアルゴンでは、第35巻第7節の解説例「アルゴンのエントロピーを実験とくらべる」で、サッカー-テトロードの式の対数の部分が
  $ ln (V / N ((2 pi m k_"B" T) / h^2)^(3 slash 2)) approx 16.12 $
  でした。したがって
  $ mu = -1.381 times 10^(-23) times 298 times 16.12 "J" approx -6.63 times 10^(-20) "J" approx -0.414 "eV" $
  です。1~molあたりにすると、$N_"A"$をかけて約$-40$~kJ/molです。エネルギーの基準は、止まっている原子のエネルギー0です。
]

#readeq[
  - #strong[符号]：$z slash N >> 1$（#study-ref("read-3")[解説例「アルゴンの化学ポテンシャル」]では$ee^(16.12) approx 1.0 times 10^7$）なので、$mu$は負です。粒子を1~つ足すと、その粒子が使える状態がとても多く、エントロピーの増え方が大きいので、自由エネルギーは下がります。
  - #strong[意味]：$z slash N >> 1$なら（図3.2）、2~つの粒子が同じ状態に入ることはほとんどないので、$N!$で割るだけで、入れかえの数え方を正しく直せます。
]

#zu("3.2", fig32, [$1.0 times 10^5$~Paのヘリウムを理想気体とみなしたときの$z slash N$（両対数）。$T^(5 slash 2)$に比例し、約1.9~Kで$z = N$になる。それより十分高い温度でだけ、古典的な扱いが使える。])

#stuck[
  #qa(
    [$z$には単位がないはずなのに、体積$V$（単位m³）が入っているのはなぜですか。],
    [$(2 pi m k_"B" T slash h^2)^(3 slash 2)$の単位が$"m"^(-3)$なので、かけると単位が消えます。$h^3$で割ったのは、相空間の体積（単位$("m" dot "kg" dot "m/s")^3 = ("J" dot "s")^3$）を、区画の数にするためでした。],
  )
  #qa(
    [内部で回ったり振動したりする分子では、どうなりますか。],
    [エネルギーが、重心の運動のエネルギーと内部のエネルギーの和なら、$z$は$z_"重心" z_"内部"$と積に分かれます。$z_"内部"$は体積によらないので、状態方程式は変わりません。エネルギーと比熱に、$z_"内部"$の分が足されます（第5・6節、確認問題3.3）。],
  )
]

#misread[
  「$N!$で割ると、圧力やエネルギーも変わる」は誤りです。$N!$は温度にも体積にもよらないので、$P = -partial F slash partial V$にも$chevron.l E chevron.r = -partial ln Z slash partial beta$にも影響しません。

  変わるのは、$F$そのもの、エントロピー、化学ポテンシャルで、エントロピーが系の大きさに比例するのは$N!$で割ったからです。
]

#summary[理想気体の分配関数は$Z = z^N slash N!$で、$z$はガウス積分で求まります。\ $F = -k_"B" T ln Z$の微分から、状態方程式・エネルギー・エントロピー・$mu$が出ます。]

#exercise("E3-0", [膨張と冷却で分配関数を保つ],kind:[例題])[
内部状態が1つの同種の単原子からなる古典理想気体を考えます。粒子数を保ったまま体積を8~倍にします。

膨張前後の平衡状態で分配関数が等しくなるようにするには、初めの温度320~Kを何ケルビンにすればよいですか。圧力の比も求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  底面積$A$、高さ$L$の容器に入った理想気体の粒子（質量$m$）が、下向きの重力$m g$を受けています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　粒子1~つの分配関数を求めなさい。],
    [(2)　$L$がとても大きく、$beta m g L >> 1$のとき、粒子1~つあたりの平均のエネルギーと熱容量を求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  ヘリウム（原子の質量$6.646 times 10^(-27)$~kg）を、$1.0 times 10^5$~Paの理想気体として考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　300~Kと4.2~Kで、$z slash N$を求めなさい。],
    [(2)　300~Kでの粒子1~個あたりのエントロピー（$k_"B"$を単位に）と化学ポテンシャル（eV）を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  エネルギー0か$epsilon$の2~つの内部の状態をもつ原子$N$~個からなる理想気体を考えます（重心の運動とは独立とします）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分配関数を書き、状態方程式が単原子の理想気体と同じであることを示しなさい。],
    [(2)　平均のエネルギーと熱容量を求めなさい。熱容量は温度でどう変わりますか。],
  )
]

#deepdive[
  $h slash sqrt(2 pi m k_"B" T)$は熱的ド・ブロイ波長と呼ばれます。$z slash N$が1に近い低温・高密度では、粒子の量子力学的な性質を無視できません（第45巻第12節「古典極限」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([粒子1~つの分配関数を、相空間の積分とガウス積分で求められる], [ステップ1・2、図3.1、式を読む、確認問題3.1]),
  ([$Z = z^N slash N!$から、$F$・状態方程式・エネルギーを導ける], [ステップ3・4、定理、よくある誤解、確認問題3.3]),
  ([エントロピーと$mu$を求め、第35巻の結果と比べられる], [ステップ5、#study-ref("read-3")[解説例「アルゴンの化学ポテンシャル」]、式を読む、図3.2、確認問題3.2]),
)

#nextsec([第4節　エネルギーのゆらぎ])[
  温度が一定の系のエネルギーのゆらぎを、分配関数から求めます。
]
]
