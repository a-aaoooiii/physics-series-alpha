#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：残っている原子核の割合 N/N0 = 2^(−t/T½)。横は半減期 T½ を単位にした時間。τ = T½/ln2 = 1.443~T½ で 1/e。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let sy = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (5.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.3 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t slash T_(1 slash 2)$])
  content((0, 1.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$N slash N_0$])
  for x in (1, 2, 3, 4, 5) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for (v, l) in ((0.125, [0.125]), (0.25, [0.25]), (0.5, [0.5]), (1.0, [1])) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let pts = range(0, 201).map(i => { let x = 5.1 * i / 200; (x * sx, calc.pow(2, -x) * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  for (x, v) in ((1, 0.5), (2, 0.25), (3, 0.125)) {
    line((x * sx, 0), (x * sx, v * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    line((0, v * sy), (x * sx, v * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    circle((x * sx, v * sy), radius: 0.05, fill: c.blue, stroke: none)
  }
  let xt = 1 / calc.ln(2)
  circle((xt * sx, calc.exp(-1) * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((xt * sx + 0.1, calc.exp(-1) * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$t = tau$で$1 slash ee approx 0.37$])
})

// 図6.2：親（λ1）と娘（λ2 = 20 λ1）の放射能。はじめは親だけ。横は娘の寿命 τ2 を単位にした時間、縦は親のはじめの放射能を1とする。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 3.6
  let l1 = 0.05
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (8.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.6 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t slash tau_2$])
  content((0, 1.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[放射能（親のはじめの値を1とする）])
  for x in (2, 4, 6, 8) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (0.5, 1) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  let p1 = range(0, 171).map(i => { let t = 8.4 * i / 170; (t * sx, calc.exp(-l1 * t) * sy) })
  let p2 = range(0, 171).map(i => { let t = 8.4 * i / 170; (t * sx, (1 / (1 - l1)) * (calc.exp(-l1 * t) - calc.exp(-t)) * sy) })
  line(..p1, stroke: 1.0pt + c.blue)
  line(..p2, stroke: 1.0pt + c.orange)
  content((8.4 * sx, calc.exp(-l1 * 8.4) * sy - 0.15), anchor: "north-east", lab(size: 8pt, fill: c.blue)[親$A_1$])
  content((8.4 * sx, (1 / (1 - l1)) * calc.exp(-l1 * 8.4) * sy + 0.15), anchor: "south-east", lab(size: 8pt, fill: c.orange)[娘$A_2$])
})

#opener(no: 6, title: [放射能と崩壊の法則], subtitle: [一定の確率で崩れる原子核の数を、時間を追って数える])

#goals(time: [70〜90分],
  [原子核が単位時間あたり一定の確率で崩壊することから崩壊の法則を導き、崩壊定数・寿命・#strong[半減期]の関係を説明できる],
  [#strong[放射能]を原子核の数と半減期から求め、年代測定や、数えた数のゆらぎの見積もりに使える],
  [親と娘の2#sym.wj;段の崩壊の式を解き、放射能がそろう放射平衡を説明できる],
)

#prereq[#box[第44巻第2節]（フェルミの黄金律、寿命）、#box[第34巻第2・3・5節]（指数分布、期待値、ポアソン分布）、#box[第3巻第2・4節]（変数分離、1#sym.wj;階線形微分方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で見たように、結合エネルギーの小さい側にある原子核は、もっと安定な原子核に移ろうとします。

そのとき、α線・β線・γ線と呼ばれる放射線を出します（#box[第7〜9節]）。どの原子核がいつ崩壊するかは決まっていませんが、たくさんの原子核を集めると、数の減り方は1~つの式に従います。

この節では、その法則と、崩壊の速さを表す量（半減期・放射能）をまとめ、年代測定や、つながった崩壊に使います。

#recall(src: [#box[第44巻第2節]、#box[第34巻第2・3・5節]、#box[第3巻第2・4節]])[
  - フェルミの黄金律と寿命（#box[第44巻第2節]）：連続的な状態へ移る遷移は、単位時間あたり一定の確率$Gamma$で起こり、残る確率は$ee^(-Gamma t) = ee^(-t slash tau)$（$tau = 1 slash Gamma$が寿命）で減ります。
  - 指数分布と期待値（#box[第34巻第2・3節]）：崩壊するまでの時間$T$の確率密度関数は$p(t) = (1 slash tau) ee^(-t slash tau)$で、期待値は$tau$です。
  - ポアソン分布（#box[第34巻第5節]）：起こる確率の小さいことを何度もくり返すと、起こる回数$k$の分布は$P(k) = mu^k ee^(-mu) slash k!$で、平均も分散も$mu$です（#box[第34巻]の$lambda$、$n$を、崩壊定数と区別して$mu$、$k$と書きます）。
  - 変数分離と1#sym.wj;階線形微分方程式（#box[第3巻第2・4節]）：$dif N slash upright(d) t = -lambda N$は変数分離で解けます。$y' + a y = f(t)$は、両辺に積分因子$ee^(a t)$をかけると$(ee^(a t) y)' = ee^(a t) f$となり、積分できます。
]

#part[崩壊の法則]

#step(1, [一定の確率で崩壊する])[
  不安定な原子核は、フェルミの黄金律のとおり、単位時間あたり一定の確率$lambda$（思い出そうの$Gamma$）で崩壊します。

  $lambda$を崩壊定数（decay constant）と呼びます。$lambda$は原子核の種類で決まり、その原子核が生まれてからの時間にはよりません。原子核は「年をとらない」のです。

  $N$~個の原子核のうち、短い時間$dif t$に崩壊するのは$lambda N dif t$~個なので、$dif N = -lambda N dif t$です。変数分離で$dif N slash N = -lambda dif t$を積分すると
  $ N(t) = N_0 ee^(-lambda t) $
  です（$N_0$は$t = 0$の数）。
]

#step(2, [寿命と半減期])[
  1~つの原子核が崩壊するまでの時間の平均は、指数分布の期待値で$tau = 1 slash lambda$です。これを寿命（平均寿命）と呼びます。

  数が半分になる時間$T_(1 slash 2)$は、$ee^(-lambda T_(1 slash 2)) = 1 slash 2$から
  $ T_(1 slash 2) = (ln 2) / lambda = tau ln 2 approx 0.693 tau $
  です。$T_(1 slash 2)$たつごとに数は半分になり、$N = N_0 2^(-t slash T_(1 slash 2))$と書けます（図6.1）。10~回半分になると約1000#sym.wj;分の1です。

  半減期は、原子核によって大きくちがいます。ウラン238は$4.47 times 10^9$~年、炭素14は5730~年、ヨウ素131は8.02#sym.wj;日、ラドン222は3.82#sym.wj;日で、ベリリウム8は$8 times 10^(-17)$秒です。
]

#definition(title: [定義　半減期])[
  放射性の原子核の数が、はじめの半分になるまでの時間$T_(1 slash 2) = (ln 2) slash lambda = tau ln 2$を、#strong[半減期]（half-life）と呼びます。

  $lambda$は崩壊定数、$tau = 1 slash lambda$は寿命です。
]

#zu("6.1", fig61, [残る原子核の割合。半減期$T_(1 slash 2)$ごとに半減し、寿命$tau = 1.443 T_(1 slash 2)$で$1 slash ee$になる。])

#part[放射能]

#step(3, [放射能とベクレル])[
  1~秒あたりに崩壊する原子核の数
  $ A = -(dif N) / (dif t) = lambda N = A_0 ee^(-lambda t) $
  を放射能と呼びます（$A_0 = lambda N_0$は$t = 0$の値です。$A$は質量数とは別の量です）。単位はベクレル（Bq）で、1~Bqは1~秒に1~個の崩壊です。

  古い単位のキュリー（Ci）は$3.7 times 10^(10)$~Bqで、ラジウム226の1~gの放射能にほぼ等しく決められました。放射能は原子核の数に比例し、半減期に反比例します。
]

#definition(title: [定義　放射能])[
  放射性の物質の中で、単位時間あたりに崩壊する原子核の数$A = lambda N$を、#strong[放射能]（activity）と呼びます。

  単位はベクレル（Bq）で、1~Bqは1~秒に1~個の崩壊です。
]

#example("read-6",split:false,title: [ラジウム1グラムの放射能])[
  ラジウム226（半減期1600~年）1~gの中の原子核の数と崩壊定数は、1~年を$3.156 times 10^7$~sとして
  $ N &= (6.022 times 10^(23)) / 226 approx 2.66 times 10^(21) \
  lambda &= (ln 2) / (1600 times 3.156 times 10^7 "s") approx 1.37 times 10^(-11) space "s"^(-1) $
  なので、$A = lambda N approx 3.66 times 10^(10)$~Bqで、約1~Ciです。
]

#step(4, [年代測定])[
  大気の中では、宇宙線がつくる中性子が窒素14にあたって、炭素14がつねに生まれています（$""^14"N" + n -> ""^14"C" + p$）。

  生まれる数と崩壊する数がつり合い、大気の炭素の中の炭素14の割合は約$1.2 times 10^(-12)$に保たれます。生きている生物は大気と炭素をやりとりするので、同じ割合の炭素14をもち、炭素1~gあたりの放射能は約0.23~Bqです（確認問題6.2(3)）。

  死ぬとやりとりが止まり、放射能は半減期5730~年で減っていきます。測った放射能$A$から
  $ t = T_(1 slash 2) / (ln 2) ln A_0 / A $
  で、死んでからの年数がわかります。何十億年という岩石の年代には、ウラン238のように半減期の長い原子核を使います。
]

#step(5, [数えた数のゆらぎ])[
  1~つ1~つの原子核は独立に、小さな確率で崩壊するので、半減期より十分短い時間$Delta t$に数える崩壊の数は、平均$mu = A Delta t$のポアソン分布に従います。

  標準偏差は$sqrt(mu)$で、相対的なゆらぎは$1 slash sqrt(mu)$です。100~個数えれば10%ほど、#box[1万個]数えれば1%ほどの精度で、放射能が決まります。

  弱い放射能を精密に測るには、長い時間数える必要があります。
]

#part[つながった崩壊]

#step(6, [親と娘])[
  原子核1（親）が崩壊して原子核2（娘）になり、娘もさらに崩壊するとします。崩壊定数を$lambda_1$、$lambda_2$とすると
  $ (dif N_1) / (dif t) = -lambda_1 N_1, quad (dif N_2) / (dif t) = lambda_1 N_1 - lambda_2 N_2 $
  です。娘は、親の崩壊で増え、自分の崩壊で減ります。$N_1 = N_1 (0) ee^(-lambda_1 t)$を入れ、積分因子$ee^(lambda_2 t)$をかけて解くと、$N_2 (0) = 0$のとき（$lambda_1 != lambda_2$）
  $ N_2 (t) = (lambda_1 N_1 (0)) / (lambda_2 - lambda_1) (ee^(-lambda_1 t) - ee^(-lambda_2 t)) $
  です（確認問題6.3）。
]

#step(7, [放射平衡])[
  親の寿命が娘より長い（$lambda_1 < lambda_2$）とき、$t$が$1 slash (lambda_2 - lambda_1)$より十分長くなると$ee^(-lambda_2 t)$が$ee^(-lambda_1 t)$より先に消え、娘と親の放射能の比は
  $ A_2 / A_1 = (lambda_2 N_2) / (lambda_1 N_1) -> lambda_2 / (lambda_2 - lambda_1) $
  に近づきます。2~つの放射能が一定の比で一緒に減っていく状態（図6.2）を、#strong[放射平衡]（radioactive equilibrium）と呼びます。

  親の寿命がずっと長い（$lambda_1 << lambda_2$）なら、比は1になり、娘の放射能は親の放射能と等しくなります。ラジウム226（1600~年）から生まれるラドン222（3.82#sym.wj;日）は、この例です。

  ウラン238から鉛206までの長い崩壊の列も、古い鉱石の中では、途中のすべての原子核の放射能がウラン238と等しくなっています。
]

#zu("6.2", fig62, [親（崩壊定数$lambda_1$）と娘（$lambda_2 = 20 lambda_1$）の放射能。はじめは親だけで、娘は寿命$tau_2$の数倍で増え、そのあと親と一定の比（$20 slash 19 approx 1.05$）を保って減る。])

#readeq[
  - #strong[娘の増え方]：$lambda_1 << lambda_2$では、$A_2 approx A_1 (1 - ee^(-lambda_2 t))$で、娘の放射能は娘の寿命$tau_2$ほどで親に追いつきます。
  - #strong[逆の場合]：親の方が速く崩壊する（$lambda_1 > lambda_2$）と、親は先になくなり、あとは娘が自分の半減期で減るだけで、平衡になりません。
]

#stuck[
  #qa(
    [半減期8#sym.wj;日の原子核が、もう80#sym.wj;日も崩壊せずに残っていたら、そろそろ崩壊しやすくなっているのではありませんか。],
    [いいえ。崩壊の確率は、その原子核が生まれてからの時間によらないので、残っていた原子核が次の8#sym.wj;日のうちに崩壊する確率は、いつでも$1 slash 2$です（確認問題6.1(1)）。指数関数で減ることは、原子核が「年をとらない」ことの表れです。],
  )
  #qa(
    [半減期が2~回たつと、全部崩壊するのではありませんか。],
    [いいえ。1~回目の半減期で半分に、2~回目でさらにその半分の$1 slash 4$になります。残る数の平均は$N_0 2^(-t slash T_(1 slash 2))$で減り、有限の時間で0にはなりません。],
  )
]

#misread[
  「放射能が強いほど、原子核の数が多い」というのは、半減期が同じときにしか言えません。放射能は$lambda N$なので、原子核の数が同じでも、半減期が短いほど放射能は強くなります。

  同じ数の原子核なら、ラジウム226（1600~年）は、ウラン238（$4.47 times 10^9$~年）の約280#sym.wj;万倍の放射能をもちます（半減期の比）。
]

#summary[崩壊定数が$lambda$なら、時刻$t$に残る核の数は$N_0 ee^(-lambda t)$、放射能は$lambda N$です。\ 親核の寿命が娘核よりずっと長いと、両者の放射能はやがてほぼ等しくなります。]

#exercise("E6-0", [娘の放射能が最大になる時刻],kind:[例題])[
初めに親の核だけがあります。親が崩壊すると必ず娘の核が1つ生まれます。親の半減期は8#sym.wj;時間、娘は4#sym.wj;時間です。

娘の放射能は何時間後に最大になりますか。そのときの娘の放射能は、初めの親の放射能の何倍ですか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  崩壊の法則を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　時刻$t_0$まで崩壊せずに残った原子核が、さらに時間$t$のあいだ残る確率は$ee^(-lambda t)$で、$t_0$によらないことを示しなさい。],
    [(2)　ヨウ素131（半減期8.02#sym.wj;日）の寿命を求めなさい。また、30#sym.wj;日たつと、はじめの#box[#set text(cjk-latin-spacing: none);何%]が残りますか。],
    [(3)　ある試料を100~s測ると、崩壊を400~個数えました。数えた数の標準偏差を使って、1~秒あたりの数とその誤差を見積もりなさい。],
  )
]

#exercise("s6.2", [6.2])[
  放射能を見積もります（1~年$= 3.156 times 10^7$~s、$N_"A" = 6.022 times 10^(23)$~#box[/mol]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ウラン238（半減期$4.47 times 10^9$~年）1~gの放射能を求めなさい。],
    [(2)　人の体には、カリウムが約140~g（モル質量39.1~#box[g/mol]）あり、その0.0117%がカリウム40（半減期$1.25 times 10^9$~年）です。体の中のカリウム40の放射能を求めなさい。],
    [(3)　炭素14の割合を$1.2 times 10^(-12)$として、炭素1~g（モル質量12.0~#box[g/mol]）の放射能を求めなさい。また、木片の炭素1~gの放射能が0.10~Bqだったとき、木が切られてからの年数を求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  つながった崩壊を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ6の$N_2$の式を、積分因子を使って導きなさい。],
    [(2)　$lambda_1 < lambda_2$のとき、$t -> infinity$で$A_2 slash A_1 -> lambda_2 slash (lambda_2 - lambda_1)$となることを示しなさい。],
    [(3)　ラジウム226だけを密閉した容器に入れると、ラドン222（半減期3.82#sym.wj;日）の放射能がラジウムの90%になるのは、何日後ですか（ラジウムの減りは無視します）。],
  )
]

#deepdive[
  崩壊定数は、原子核の内部で決まるので、温度や圧力、化学結合にほとんどよりません。ただし、電子を取りこむ崩壊（#box[第8節]）は、原子核の位置の電子の確率密度に比例するので、化学的な状態でごくわずかに変わります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([崩壊の法則を導き、崩壊定数・寿命・半減期の関係を説明できる], [ステップ1・2、定義（半減期）、図6.1、手が止まりやすいところ、確認問題6.1(1)(2)]),
  ([放射能を求め、年代測定や数のゆらぎの見積もりに使える], [ステップ3〜5、定義（放射能）、#study-ref("read-6")[解説例「ラジウム1グラムの放射能」]、よくある誤解、確認問題6.1(3)・6.2]),
  ([2#sym.wj;段の崩壊の式を解き、放射平衡を説明できる], [ステップ6・7、図6.2、式を読む、確認問題6.3]),
)

#nextsec([第7節　α崩壊])[
  ヘリウム4の原子核を出す崩壊の半減期が、何十けたもちがうわけを、トンネル効果で説明します。
]
]
