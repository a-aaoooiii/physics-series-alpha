#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：窒素の分子の速さの分布F(v) = 4πv²(m/(2πk_BT))^(3/2) e^(−mv²/(2k_BT))（縦は10⁻³ s/mを単位）。
// 300~K（青）と1000~K（橙）。300~Kのv_p = 422、⟨v⟩ = 476、v_rms = 517~m/sに縦の線。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0042
  let sy = 1.35
  let m = 28 * 1.661e-27
  let kb = 1.381e-23
  let ff(v, t) = {
    let a = m / (2 * kb * t)
    4 * calc.pi * v * v * calc.pow(a / calc.pi, 1.5) * calc.exp(-a * v * v) * 1000
  }
  line((0, 0), (1620 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 2.35 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1640 * sx, 0), anchor: "west", lab(size: 8pt)[$v$（m/s）])
  content((0.06, 2.37 * sy), anchor: "south-west", lab(size: 8pt)[$F(v)$（$10^(-3)$~s/m）])
  for (xv, t) in ((500, "500"), (1000, "1000"), (1500, "1500")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  for (yv, t) in ((1, "1"), (2, "2")) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(v => ff(v, 300), 0, 1600, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  fplot(v => ff(v, 1000), 0, 1600, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.orange)
  for (v, t, dy) in ((422, $v_"p"$, 0.0), (476, $chevron.l v chevron.r$, 0.33), (517, $v_"rms"$, 0.66)) {
    line((v * sx, 0), (v * sx, ff(v, 300) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
  content((422 * sx - 0.05, 2.12 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[300~K])
  content((900 * sx, 1.18 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[1000~K])
  content((650 * sx, 1.95 * sy), anchor: "west", lab(size: 8pt)[破線は左から$v_"p"$、$chevron.l v chevron.r$、$v_"rms"$])
})

// 図7.2：壁（右の縦線、面積A）にぶつかる分子。速度v（x成分v_x > 0）の分子のうち、時間 Δtのあいだに面積Aにぶつかるのは、
// 底面A、xの向きの厚さv_x Δtの斜めの柱の中にいるもの。柱の体積はA v_x Δt。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((4.0, -0.3), (4.0, 2.3), stroke: 1.4pt + c.ink)
  for k in range(0, 9) {
    line((4.0, -0.25 + k * 0.3), (4.22, -0.05 + k * 0.3), stroke: 0.5pt + c.sub)
  }
  line((4.0, 0.4), (4.0, 1.6), stroke: 2.4pt + c.blue)
  content((4.3, 1.0), anchor: "west", lab(size: 8pt, fill: c.blue)[面積$A$])
  line((4.0, 0.4), (4.0, 1.6), (2.4, 1.0), (2.4, -0.2), close: true, fill: c.blue-l.transparentize(20%), stroke: 0.6pt + c.blue)
  line((1.6, 0.1), (2.6, 0.475), stroke: 1.0pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  content((1.55, 0.1), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(v)$])
  line((2.4, -0.45), (4.0, -0.45), stroke: 0.6pt + c.sub, mark: (start: ">", end: ">", fill: c.sub, scale: 0.4))
  content((3.2, -0.5), anchor: "north", lab(size: 8pt)[$v_x Delta t$])
  line((0.4, 1.9), (1.3, 1.9), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
  content((1.35, 1.9), anchor: "west", lab(size: 8pt)[$x$])
})

#opener(no: 7, title: [気体分子運動論], subtitle: [分子の速さの分布から、気体の圧力と、穴から出ていく分子の数を求める])

#goals(time: [70〜90~分],
  [カノニカル分布から、気体の分子の速度の分布（#strong[マクスウェル分布]）と、速さの分布を導ける],
  [最も確からしい速さ、平均の速さ、2乗平均の平方根の速さを求め、それらの比を説明できる],
  [壁にぶつかる分子が渡す運動量から圧力$P = n k_"B" T$を導き、小さな穴から出ていく分子の数を求められる（#strong[気体分子運動論]）],
)

#prereq[第1・3節（相空間の確率、運動量の積分）、第5巻第7節（球座標、体積要素）、第10巻第7節（ガウス積分）、第34巻第2・3節（確率密度関数、期待値）]

#part[なぜこれが必要？]

第3節では、分配関数を微分して、理想気体の圧力$P = N k_"B" T slash V$を求めました。けれども、圧力は、もともと分子が壁にぶつかって押す力です。

分子1~つ1~つがどんな速さで動いていて、どのように壁を押しているのかは、まだ見ていません。

この節では、カノニカル分布から、分子の速さがどのように分布しているかを導きます。その分布を使うと、壁にぶつかる分子の数と、渡す運動量が数えられ、圧力が分子の運動から直接求まります。

小さな穴から気体がもれる速さ（ウランの濃縮にも使われました）も、同じ方法で求まります。

#recall(src: [第1・3節、第5巻第7節、第10巻第7節、第34巻第2・3節])[
  - 相空間の確率（第1・3節）：古典的な系が相空間の小さな部分にいる確率は、$ee^(-beta H) dif Gamma$に比例します。理想気体の分子1~つでは$H = m abs(bold(v))^2 slash 2$で、位置によりません。運動量の積分は、1~つの成分のガウス積分の3乗でした。
  - 球座標の体積要素（第5巻第7節）：$(r, theta, phi)$では$dif V = r^2 sin theta dif r dif theta dif phi$で、角度について積分すると、半径$r$から$r + dif r$の殻の体積は$4 pi r^2 dif r$です。
  - ガウス積分（第10巻第7節）：$a > 0$のとき、$integral_(-infinity)^infinity ee^(-a x^2) dif x = sqrt(pi slash a)$です。
  - 確率密度関数と期待値（第34巻第2・3節）：確率密度関数$p(x)$で、$x$が$x$から$x + dif x$にある確率は$p(x) dif x$、期待値は$chevron.l g chevron.r = integral g(x) p(x) dif x$です。
]

#part[速度の分布と速さの分布]

#step(1, [速度の分布])[
  理想気体の分子1~つに注目すると、まわりの分子が熱浴の役をします。分子が位置$bold(r)$の近くで速度$bold(v)$の近くにいる確率は、$ee^(-beta m abs(bold(v))^2 slash 2) thin dif^3 r thin dif^3 v$に比例します（運動量は$m bold(v)$です）。

  位置によらないので、位置で積分すると、速度だけの確率密度関数が残ります。3~つの成分のガウス積分で全体を1にすると、次の形になります。
]

#definition(title: [定義　マクスウェル分布])[
  温度$T$の理想気体の分子（質量$m$）の速度が$bold(v)$の近くの$dif^3 v = upright(d) v_x dif v_y dif v_z$にある確率は
  $ f(bold(v)) dif^3 v = (m / (2 pi k_"B" T))^(3 slash 2) exp(-(m abs(bold(v))^2) / (2 k_"B" T)) dif^3 v $
  です。この分布を#strong[マクスウェル分布]（Maxwell distribution）と呼びます。
]

#readeq[
  - #strong[意味]：速度の3~つの成分は、それぞれ平均0、分散$k_"B" T slash m$のガウス分布で、互いに独立です。
  - #strong[確かめ]：$chevron.l v_x^2 chevron.r = k_"B" T slash m$なので、$chevron.l m v_x^2 slash 2 chevron.r = k_"B" T slash 2$で、等分配則と合います。
  - #strong[単位]：$f$は速度の空間の単位体積あたりの確率で、単位は$("s/m")^3$です。
]

#step(2, [速さの分布])[
  速さ$v = abs(bold(v))$だけを問題にするときは、速度の空間で球座標を使います。$f$は速度の向きによらないので、向きについて積分すると、速さが$v$から$v + dif v$にある確率は、殻の体積$4 pi v^2 dif v$をかけて
  $ F(v) dif v = 4 pi v^2 (m / (2 pi k_"B" T))^(3 slash 2) exp(-(m v^2) / (2 k_"B" T)) dif v $
  です（図7.1）。速度の分布$f$は$bold(v) = bold(0)$で最大ですが、速さの分布$F$は$v = 0$で0です。遅い速度は、速度の空間の小さな殻（面積$4 pi v^2$）にしかないからです。
]

#zu("7.1", fig71, [窒素の分子の速さの分布。300~K（青）と1000~K（橙）。温度が上がると、分布は速いほうへ広がる。縦の破線は、300~Kの最も確からしい速さ、平均の速さ、2乗平均の平方根の速さ。])

#step(3, [3~つの代表的な速さ])[
  代表的な速さは、次の3~つです（$v_"rms"$のrmsはroot mean square）。
  - #strong[最も確からしい速さ]（most probable speed）：$F(v)$が最大になる速さです。$v^2 ee^(-m v^2 slash (2 k_"B" T))$を微分して0とおくと、$v_"p" = sqrt(2 k_"B" T slash m)$です。
  - #strong[平均の速さ]（mean speed）：$chevron.l v chevron.r = sqrt(8 k_"B" T slash (pi m))$です。$v F(v)$を0から$infinity$まで積分して求めます（確認問題7.1）。
  - #strong[2乗平均の平方根の速さ]（root mean square speed）：$chevron.l v^2 chevron.r = 3 k_"B" T slash m$なので、$v_"rms" = sqrt(3 k_"B" T slash m)$です。これが平均の速さより大きいのは、$v_"rms"^2 - chevron.l v chevron.r^2$が速さの分散（第34巻第3節）で、正だからです。
  比は$v_"p" : chevron.l v chevron.r : v_"rms" = sqrt(2) : sqrt(8 slash pi) : sqrt(3) approx 1 : 1.13 : 1.22$です。分布の右側が長く伸びているので、平均は最も確からしい速さより大きくなります。
]

#example("read-7",split:false,title: [室温の窒素の分子の速さ])[
  300~Kの窒素の分子（質量$4.65 times 10^(-26)$~kg）では
  $ (k_"B" T) / m = (4.14 times 10^(-21)) / (4.65 times 10^(-26)) space "m"^2slash"s"^2 approx 8.91 times 10^4 space "m"^2slash"s"^2 $
  なので
  $ v_"p" approx 422 "m/s", quad chevron.l v chevron.r approx 476 "m/s", quad v_"rms" approx 517 "m/s" $
  です。同じ温度の窒素の中の音の速さ（約353~m/s）も、分子の速さと同じくらいです。音は、動き回る分子がまわりを押すことで伝わるからです。
]

#part[壁を押す力と、穴から出ていく分子]

#step(4, [圧力を、衝突で数える])[
  体積$V$に$N$~個の分子が入っていて、数密度は$n = N slash V$です。$x$の向きに垂直な壁の、面積$A$の部分を考えます（図7.2）。

  速度が$bold(v)$の近く（$v_x > 0$）の分子のうち、時間$Delta t$のあいだにこの部分にぶつかるのは、底面$A$、$x$の向きの厚さ$v_x Delta t$の斜めの柱の中にいるもので、その数は$n f(bold(v)) dif^3 v times A v_x Delta t$です。

  分子は弾性的にはね返り、1~回に運動量$2 m v_x$を壁に渡します。単位時間・単位面積あたりに渡す運動量が圧力なので
  $ P = integral_(v_x > 0) 2 m v_x^2 n f(bold(v)) dif^3 v = n m integral_(-infinity)^infinity v_x^2 f(bold(v)) dif^3 v = n m chevron.l v_x^2 chevron.r $
  です。$v_x^2 f$は$v_x$を$-v_x$にしても変わらないので、$v_x > 0$の積分は全体の半分です。$chevron.l v_x^2 chevron.r = k_"B" T slash m$なので、$P = n k_"B" T$で、理想気体の状態方程式です。
]

#zu("7.2", fig72, [壁にぶつかる分子。速度$bold(v)$の分子のうち、時間$Delta t$のあいだに面積$A$にぶつかるのは、底面$A$、厚さ$v_x Delta t$の斜めの柱の中にいるもの。柱の体積は$A v_x Delta t$。])

#definition(title: [定義　気体分子運動論])[
  気体の圧力・温度・輸送などの性質を、分子の速さの分布と、分子の衝突から導く考え方を、#strong[気体分子運動論]（kinetic theory of gases）と呼びます。圧力は、分子の速さの2乗の平均で
  $ P = 1 / 3 n m chevron.l v^2 chevron.r $
  と書けます（$chevron.l v^2 chevron.r = 3 chevron.l v_x^2 chevron.r$）。
]

#step(5, [小さな穴から出ていく分子])[
  壁に面積$A$の小さな穴をあけると、ぶつかるはずだった分子が外へ出ていきます。単位時間・単位面積あたりに出ていく分子の数（穴の単位面積あたりの流束）は、ステップ4の運動量$2 m v_x$を1に変えて
  $ Phi = integral_(v_x > 0) n v_x f(bold(v)) dif^3 v = n sqrt((k_"B" T) / (2 pi m)) = 1 / 4 n chevron.l v chevron.r $
  です（確認問題7.2）。同じ温度と数密度なら、軽い分子ほど速く出ていきます。穴は、分子が次にぶつかるまでに進む距離（第8節）より小さいとします。

  大きな穴では、近くで分子どうしがぶつかり、気体がまとまって流れ出すからです。
]

#stuck[
  #qa(
    [実際の壁はでこぼこで、分子は弾性的にはね返らないこともあります。圧力は変わらないのですか。],
    [平衡では、壁も同じ温度なので、壁から出ていく分子の速度の分布は、入ってきた分子の分布の$v_x$の向きを逆にしたものになります。1~つ1~つの衝突は弾性的でなくても、平均して壁に渡す運動量は同じで、圧力は変わりません。],
  )
]

#misread[
  「同じ温度の気体の分子は、みな同じ速さで動いている」は誤りです。速さは図7.1のように広く分布していて、平均の2~倍以上の速さの分子も、少しですがいます。

  温度が決めるのは分布の形で、1~つ1~つの速さではありません。
]

#summary[分子の速度の成分は、分散$k_"B" T slash m$のガウス分布です（マクスウェル分布）。\ 衝突を数えると$P = n k_"B" T$、穴の単位面積から出る流束は$n chevron.l v chevron.r slash 4$です。]

#exercise("E7-0", [小さな穴を通る混合気体],kind:[例題])[
同じ温度で平衡にある理想気体の混合物で、軽い分子と重い分子の数密度の比は$1：3$、質量の比は$1：9$です。

平均自由行程より十分小さな穴を薄い壁に開けます。外は真空です。開けた直後に出ていく分子のうち、軽い分子の割合を求めてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_0^infinity v^3 ee^(-a v^2) dif v = 1 slash (2 a^2)$を、$u = v^2$とおいて確かめ、平均の速さ$chevron.l v chevron.r = sqrt(8 k_"B" T slash (pi m))$を導きなさい。],
    [(2)　300~Kのヘリウム（原子の質量$6.646 times 10^(-27)$~kg）の、平均の速さと2乗平均の平方根の速さを求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_0^infinity v_x ee^(-m v_x^2 slash (2 k_"B" T)) dif v_x$を計算し、穴の単位面積あたりの流束が$Phi = n chevron.l v chevron.r slash 4$になることを示しなさい。],
    [(2)　ウランの同位体を含む気体$""^(235)"UF"_6$（1~molの質量349~g）と$""^(238)"UF"_6$（352~g）を、同じ数密度で混ぜて小さな穴から出すと、$""^(235)"UF"_6$の流束は$""^(238)"UF"_6$の何#sym.wj;倍ですか。],
  )
]

#exercise("s7.3", [7.3])[
  温度500~Kのナトリウムの気体（原子の質量$23 times 1.661 times 10^(-27)$~kg）が、波長589~nmの光を出しています。

  視線の向き（遠ざかる向き）の速度の成分が$v_x$の原子からの光は、波長が$lambda (1 + v_x slash c)$にずれるとします（$lambda = 589$~nm、$abs(v_x) << c$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波長のずれの標準偏差を求めなさい。],
    [(2)　第28巻第8節で求めた、放射の反作用による線の幅$1.2 times 10^(-14)$~mとくらべなさい。],
  )
]

#deepdive[
  速度の分布は、1860年にマクスウェルが、速度の3~つの成分が独立だという仮定から導き、1867年には、分子の衝突のつり合いから導き直しました。

  分布が平衡からずれた気体が、衝突によってマクスウェル分布に近づく様子は、このシリーズでは扱いません。

  衝突のない荷電粒子の集まりの分布の方程式は、第60巻第6節「ブラソフ方程式」で扱います。原子の運動による光の線の広がりは、第55巻第9節「スペクトル線の幅」で、もう1回くわしく見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([マクスウェル分布と、速さの分布を導ける], [ステップ1・2、定義、式を読む、図7.1、確認問題7.3]),
  ([3~つの代表的な速さを求め、その比を説明できる], [ステップ3、#study-ref("read-7")[解説例「室温の窒素の分子の速さ」]、よくある誤解、確認問題7.1]),
  ([衝突から圧力を導き、穴から出ていく分子の数を求められる], [ステップ4・5、図7.2、定義、手が止まりやすいところ、確認問題7.2]),
)

#nextsec([第8節　輸送とブラウン運動])[
  分子がぶつかるまでに進む距離から、拡散・粘性・熱伝導を見積もり、ブラウン運動の拡散係数を温度と抵抗で表します。
]
]
