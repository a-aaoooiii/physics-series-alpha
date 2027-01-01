#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：平行板コンデンサー（極板の長さ L、間隔 d）に、比誘電率 εr の誘電体の板（緑）が、左から x だけ入っている。
// 極板の端からはみ出した電場（青の曲線）が、極板の端の近くで板の上下の面に現れる分極電荷を引き、板を右（中）へ引きこむ（紫の矢印）。
#let fig51 = cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  let L = 3.2
  let hh = 0.5
  let xx = 1.2
  rect((-0.6, -hh + 0.03), (xx, hh - 0.03), fill: c.green.lighten(75%), stroke: (paint: c.green, thickness: 0.7pt))
  line((0, -hh), (L, -hh), stroke: (paint: c.ink, thickness: 2.0pt))
  line((0, hh), (L, hh), stroke: (paint: c.ink, thickness: 2.0pt))
  content((L + 0.1, -hh), anchor: "west", lab(size: 8pt)[$+Q$])
  content((L + 0.1, hh), anchor: "west", lab(size: 8pt)[$-Q$])
  for xa in (0.3, 0.75, 1.65, 2.25, 2.85) {
    arr((xa, -hh + 0.06), (xa, hh - 0.06), color: c.blue, w: 0.6pt, s: 0.3)
  }
  bezier((0.02, -hh), (0.02, hh), (-0.45, -hh - 0.05), (-0.45, hh + 0.05), stroke: (paint: c.blue, thickness: 0.6pt))
  arr((-0.2, 0.0), (0.45, 0.0), color: c.purple, w: 1.1pt, s: 0.4)
  content((0.45, 0.05), anchor: "south-west", lab(size: 8pt, fill: c.purple)[$F$])
  line((0, -hh - 0.3), (xx, -hh - 0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((xx / 2, -hh - 0.35), anchor: "north", lab(size: 8pt)[$x$])
  line((0, hh + 0.3), (L, hh + 0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((L / 2, hh + 0.35), anchor: "south", lab(size: 8pt)[$L$])
  content((-0.65, 0.0), anchor: "east", lab(size: 8pt, fill: c.green)[誘電体])
})

#opener(no: 5, title: [誘電体とエネルギー], subtitle: [自由な電荷を運ぶ仕事から、誘電体の中の場のエネルギーを求める])

#goals(time: [80〜100分],
  [自由な電荷を少しずつ運ぶ仕事を、$integral bold(E) dot delta bold(D) dif V$ の形に書きかえられる],
  [線形な誘電体で#strong[誘電体中の静電エネルギー] $(1 \/ 2) integral bold(D) dot bold(E) dif V$ を導き、コンデンサーの $Q^2 \/ (2 C)$ と一致することを確かめられる],
  [誘電体の板がコンデンサーに引きこまれる力を、電荷一定とポテンシャルの差一定の2通りで求め、同じになることを説明できる],
)

#prereq[第3節（電束密度、誘電率）、第18巻第2〜4節（静電容量、静電エネルギー、導体にはたらく力）、第16巻第7節（ベクトル解析の公式）、第15巻第4節（ガウスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第18巻で、電荷を集める仕事は、電場の中にエネルギー密度 $epsilon_0 E^2 \/ 2$ でたくわえられることを見ました。

誘電体があると、電荷を運ぶ仕事の一部は、物質の中の原子や分子の電荷をずらすことにも使われます。

ばねを引きのばす仕事のように、そのエネルギーも物質の中にたくわえられます。

この節では、私たちが直接運ぶ自由な電荷の仕事から出発して、誘電体があるときの静電エネルギーを求めます。それを使って、誘電体の板がコンデンサーに引きこまれる力も求めます。

#recall(src: [第15巻第4節、第16巻第7節、第18巻第2〜4節、第3節])[
  - 静電エネルギー（第18巻第3節）：電荷を遠くから少しずつ運んで集める仕事は、ポテンシャル $phi$ の場所に電荷 $delta q$ を運ぶたびに $phi delta q$ ずつ増え、真空では $(1 \/ 2) integral rho phi dif V = integral (epsilon_0 E^2 \/ 2) dif V$ になりました。
  - 電束密度（第3節）：$op("div") bold(D) = rho_upright(f)$ で、線形な誘電体では $bold(D) = epsilon bold(E)$ です。
  - ベクトル解析の公式（第16巻第7節）：$op("div") (phi bold(F)) = nabla phi dot bold(F) + phi op("div") bold(F)$ です。
  - 導体にはたらく力（第18巻第4節）：極板の位置 $x$ を少し動かすときの力は、電荷を一定にすると $F = -(partial U \/ partial x)_Q$ です。ポテンシャルの差を一定に保つと、電池が仕事をするので $F = +(partial U \/ partial x)_V$ で、2つは同じ値です。
  - 静電容量（第18巻第2・3節）：$C = Q \/ V$ で、たくわえられるエネルギーは $U = Q^2 \/ (2 C) = C V^2 \/ 2$ です。
]

#part[自由な電荷を運ぶ仕事]

#step(1, [運ぶ仕事])[
  誘電体があり、自由な電荷がある配置になっています。そこへ、自由な電荷を遠くから少しだけ運び、自由な電荷の密度を $delta rho_upright(f)$ だけ増やします。

  運ぶあいだ、物質の中の分極もゆっくり変わり、つねにつり合っているとします。ポテンシャル $phi$ の場所に電荷を運ぶ仕事は $phi times ("電荷")$ なので、全体の仕事は
  $ delta W = integral phi delta rho_upright(f) dif V $
  です。分極電荷は私たちが運ぶ電荷ではないので、ここには入りません。
]

#step(2, [電場と電束密度で書く])[
  $op("div") bold(D) = rho_upright(f)$ から $delta rho_upright(f) = op("div") (delta bold(D))$ です。ベクトル解析の公式を $bold(F) = delta bold(D)$ として使うと
  $ phi op("div") (delta bold(D)) = op("div") (phi delta bold(D)) - nabla phi dot delta bold(D) $
  です。第1項の体積積分は、ガウスの定理で遠くの球面（半径 $R$）の積分になり、電荷が有限の範囲にあれば、$phi$ は $1 \/ R$、$delta bold(D)$ は $1 \/ R^2$、面積は $R^2$ 程度なので、$R -> infinity$ で0です。

  $-nabla phi = bold(E)$ なので
  $ delta W = integral bold(E) dot delta bold(D) dif V $
  となります。
]

#step(3, [線形な誘電体])[
  $bold(D) = epsilon bold(E)$ のとき、$epsilon$ は場所によって変わってもよいが、電場にはよらないとします。すると
  $ bold(E) dot delta bold(D) = epsilon bold(E) dot delta bold(E) = delta (epsilon / 2 E^2) = delta (1 / 2 bold(D) dot bold(E)) $
  です。自由な電荷が0の状態から少しずつ増やして足し合わせると、全体の仕事は $(1 \/ 2) integral bold(D) dot bold(E) dif V$ になります。
]

#theorem(title: [誘電体中の静電エネルギー])[
  線形な誘電体があるとき、自由な電荷を集める仕事、つまりたくわえられる#strong[誘電体中の静電エネルギー]は
  $ U = 1 / 2 integral bold(D) dot bold(E) dif V = integral epsilon / 2 E^2 dif V $
  です。
]

#readeq[
  - #strong[意味]：エネルギー密度 $bold(D) dot bold(E) \/ 2$（単位 J/m³、負にならない）は、真空の $epsilon_0 E^2 \/ 2$ に、原子や分子の電荷をずらして分極をつくったエネルギー $bold(P) dot bold(E) \/ 2$ を加えたものです。
  - #strong[確かめ]：面積 $A$、間隔 $d$ のコンデンサーを誘電体で満たし、電荷 $plus.minus Q$ をのせると、$D = Q \/ A$、$E = Q \/ (epsilon A)$ なので、$U = (1 \/ 2)(Q \/ A)(Q \/ (epsilon A)) A d = Q^2 d \/ (2 epsilon A) = Q^2 \/ (2 C)$ です（$C = epsilon A \/ d$）。
  - #strong[確かめ]：真空では $bold(D) = epsilon_0 bold(E)$ で、第18巻の $epsilon_0 E^2 \/ 2$ に戻ります。
]

#part[誘電体を引きこむ力]

#step(4, [電荷一定で求める])[
  極板の長さ $L$、幅 $w$、間隔 $d$ の平行板コンデンサーに、比誘電率 $epsilon_upright(r)$ の誘電体の板（厚さ $d$、幅 $w$）が、長さ $x$ だけ入っています（図5.1）。

  端の効果を無視すると、誘電体のある部分とない部分の2つのコンデンサーを並列につないだものなので
  $ C(x) = (epsilon_0 w) / d (epsilon_upright(r) x + L - x) = (epsilon_0 w) / d (L + (epsilon_upright(r) - 1) x) $
  です。極板の電荷 $Q$ を一定にすると、$U = Q^2 \/ (2 C)$ なので、板を $x$ の増える向きに押す力は
  $ F = -((partial U) / (partial x))_Q = Q^2 / (2 C^2) (upright(d) C) / (upright(d) x) = V^2 / 2 (upright(d) C) / (upright(d) x) = (epsilon_0 (epsilon_upright(r) - 1) w V^2) / (2 d) $
  です（$V = Q \/ C$）。$epsilon_upright(r) > 1$ なので $F > 0$ で、誘電体は中へ引きこまれます。
]

#step(5, [ポテンシャルの差一定で求める])[
  電池につないでポテンシャルの差 $V$ を一定に保つと、$U = C V^2 \/ 2$ で、第18巻のとおり $F = +(partial U \/ partial x)_V = (V^2 \/ 2) dif C \/ upright(d) x$ です。ステップ4と同じ値です。

  板が $dif x$ だけ入るあいだに、電池は電荷 $V dif C$ を送りこんで $V^2 dif C$ の仕事をし、その半分がコンデンサーのエネルギーの増加に、残りの半分が板を引きこむ仕事になります。
]

#zu("5.1", fig51, [誘電体の板（緑）が、平行板コンデンサーに長さ $x$ だけ入っている。極板のあいだの一様な電場（青）は板に垂直で、板を引く力は、極板の端からはみ出した電場（青の曲線）から生まれる。])

#example("read-7",title: [どれくらいの力か])[
  1辺 10 cm の正方形の極板、間隔 1.0 mm のコンデンサーに、$V = 1.0 times 10^3$~V をかけ、比誘電率3の誘電体の板を入れます。引きこむ力は
  $ F = (epsilon_0 (epsilon_upright(r) - 1) w V^2) / (2 d) = (8.85 times 10^(-12) times 2 times 0.10 times (1.0 times 10^3)^2) / (2 times 1.0 times 10^(-3)) approx 8.9 times 10^(-4) "N" $
  で、約 0.09 g の物の重さほどです。板の入っている長さ $x$ にはよりません。
]

#misread[
  「誘電体の板を引きこむのは、極板のあいだの電場が誘電体を押すからだ」は誤りです。極板のあいだの一様な電場は板に垂直で、板の上下の面の分極電荷を、極板のほうへ引くだけです。

  板を横に引きこむのは、極板の端からはみ出した電場で、極板の端の近くで板の上下の面に現れる分極電荷を、極板のあいだのほうへ引いています（図5.1）。

  板の先が極板の端から十分離れていれば、板が動いても端の電場の形は変わらず、$C(x)$ のうち端の効果の分は $x$ によりません。

  そのため、エネルギーで計算すると、この面倒な端の電場を求めずに、力の大きさがわかります。
]

#stuck[
  #qa(
    [誘電体を入れると、たくわえられるエネルギーは増えるのですか、減るのですか。],
    [条件によります。電荷を一定にすると、$C$ が大きくなるので $U = Q^2 \/ (2 C)$ は減り、減った分が板を引きこむ仕事になります。ポテンシャルの差を一定にすると、$U = C V^2 \/ 2$ は増えますが、それは電池が、その2倍の仕事をしているからです。どちらでも、板は中へ引きこまれます。],
  )
]

#summary[線形な誘電体があるときの静電エネルギーは $U = (1 \/ 2) integral bold(D) dot bold(E) dif V$ です。\ 誘電体の板は、端のはみ出した電場で、コンデンサーの中へ引きこまれます。]

#exercise("E5-0", [電池から来た仕事はどこへ行くか],kind:[例題])[
電池で電圧を 10 V に保ったコンデンサーに、線形な誘電体の板をゆっくり入れます。静電容量は 2 nF から 5 nF になりました。

電池から移った電荷の大きさと、電場の力が板にした仕事を求めましょう。熱や摩擦による損失はありません。$1$~nF は $10^(-9)$~F です。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  面積 $A$ の平行板コンデンサーの極板のあいだを、誘電率 $epsilon_1$、厚さ $d_1$ の層と、誘電率 $epsilon_2$、厚さ $d_2$ の層で満たし、極板に $plus.minus Q$ をのせます。2つの層は極板と平行に重ね、境目に自由な電荷はなく、端の効果は無視できるとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　極板の電荷を $q$ から $q + delta q$ に増やす仕事を $integral bold(E) dot delta bold(D) dif V$ で求め、$q$ を0から $Q$ まで足してエネルギーを求めなさい。],
    [(2)　静電容量を求め、(1) が $Q^2 \/ (2 C)$ に等しいことを確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  真空の平行板コンデンサー（静電容量 $C_0$）に電荷 $Q$ をのせ、電池から切り離します。極板のあいだを比誘電率 $epsilon_upright(r)$ の誘電体の板で満たします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　板を入れる前と後のエネルギーを求めなさい。],
    [(2)　板をゆっくり引き出すのに要る仕事を求め、その符号から、板が中へ引きこまれる向きの力を受けていることを確かめなさい。],
  )
]

#exercise("s5.3", [5.3])[
  間隔 $d$ の2枚の平行な極板を、下の端を比誘電率 $epsilon_upright(r)$、密度 $rho_upright(m)$ の油（電気を通さない）につけて、鉛直に立てます。

  電池で極板の電圧を $V$ に保つと、極板のあいだの油面は外の油面より高さ $h$ だけ上がりました。表面張力と端の効果を無視し、油の上は真空とみなします。$epsilon_0 approx 8.85 times 10^(-12)$~F/m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　油を引き上げる力が、上がった油の重さとつり合うことから、$h$ を求めなさい。極板の幅を $w$ とします。],
    [(2)　$epsilon_upright(r) = 2.2$、$rho_upright(m) = 9.0 times 10^2$~$"kg/m"^3$、$d = 1.0$~mm、$V = 1.0 times 10^3$~V、重力加速度 $g = 9.8 space "m/s"^2$ のときの $h$ を求めなさい。],
  )
]

#deepdive[
  この節では、$epsilon$ が電場によらない線形な誘電体を考えました。分極が電場に比例しない物質では、$delta W = integral bold(E) dot delta bold(D) dif V$ はそのまま正しいのですが、$(1 \/ 2) bold(D) dot bold(E)$ の形にはなりません。

  強誘電体のように、電場を増やしたときと減らしたときで分極が違う物質（ヒステリシス）では、1周すると仕事の一部が熱になって残ります。

  また、液体の誘電体では、物質が電場で縮んだり伸びたりする効果（電歪）もからみ、物質の中の力の分布は、全体の力ほど簡単には決まりません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([自由な電荷を運ぶ仕事を $integral bold(E) dot delta bold(D) dif V$ の形に書きかえられる], [ステップ1・2、確認問題5.1]),
  ([線形な誘電体の静電エネルギーを導き、コンデンサーの $Q^2 \/ (2 C)$ と一致することを確かめられる], [ステップ3、定理、式を読む、確認問題5.1・5.2]),
  ([誘電体の板が引きこまれる力を2通りで求められる], [ステップ4・5、図5.1、#study-ref("read-7")[解説例「どれくらいの力か」]、よくある誤解、手が止まりやすいところ、確認問題5.3]),
)

#nextsec([第6節　磁化])[
  ここからは磁場の話です。物質の中の原子は、小さな電流の輪（磁気双極子）としてもふるまいます。

  次の節では、その向きがそろった状態（磁化）が、物質の表面と内部を流れる電流（磁化電流）と同じ磁場をつくることを示します。
]
]
