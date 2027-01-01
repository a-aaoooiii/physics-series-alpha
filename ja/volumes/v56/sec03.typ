#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// リードのソフトコア・ポテンシャル（1968年）の ¹S₀（スピンが逆向き）の状態。x = 0.7 r（r は fm）、単位 MeV。
#let reid(r) = { let x = 0.7 * r; -10.463 * calc.exp(-x) / x - 1650.6 * calc.exp(-4 * x) / x + 6484.2 * calc.exp(-7 * x) / x }
#let opep(r) = { let x = 0.7 * r; -10.463 * calc.exp(-x) / x }

// 図3.1：核子どうしのポテンシャルの例。芯の斥力、中ほどの引力、遠くの湯川型の尾。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 0.016
  let Y(v) = (v + 115) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (3.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(170)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.35 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$（fm）])
  content((0, Y(170) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$V$（MeV）])
  line((0, Y(0)), (3.25 * sx, Y(0)), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  for x in (1, 2, 3) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (-100, -50, 0, 50, 100, 150) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  let pts = range(0, 301).map(i => 0.5661 + (3.2 - 0.5661) * i / 300).map(r => (r * sx, Y(calc.min(reid(r), 150))))
  line(..pts, stroke: 1.0pt + c.blue)
  let pts2 = range(0, 201).map(i => 0.8 + 2.4 * i / 200).map(r => (r * sx, Y(opep(r))))
  line(..pts2, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((0.7 * sx, Y(125)), anchor: "west", lab(size: 8pt, fill: c.blue)[芯の斥力])
  content((1.04 * sx, Y(-100)), anchor: "west", lab(size: 8pt, fill: c.blue)[引力])
  content((2.0 * sx, Y(-25)), anchor: "west", lab(size: 8pt, fill: c.orange)[π中間子1個のやりとり（破線）])
})

// 図3.2：r をかけたポテンシャル。クーロン型は一定、湯川型は e^(−r/a)（a = 1.41~fm）で減る。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 2.6
  let a = 1.41
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (6.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.5 * sx + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$（fm）])
  content((0, 1.2 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$r times V(r)$（$r -> 0$での値を1とする）])
  for x in (1, 2, 3, 4, 5, 6) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#x])
  }
  for v in (0.5, 1) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line((0, sy), (6.2 * sx, sy), stroke: 1.0pt + c.sub)
  content((6.2 * sx, sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.sub)[クーロン型$1 slash r$])
  let pts = range(0, 201).map(i => { let r = 6.2 * i / 200; (r * sx, calc.exp(-r / a) * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  line((a * sx, 0), (a * sx, calc.exp(-1) * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dashed"))
  content((a * sx + 0.08, calc.exp(-1) * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$r = a$で$1 slash ee$])
  content((3.2 * sx, calc.exp(-3.2 / a) * sy + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[湯川型$ee^(-r slash a) slash r$（$a = 1.41$~fm）])
})

#opener(no: 3, title: [核力], subtitle: [短い距離でだけはたらく引力を、粒子のやりとりで表す])

#goals(time: [80〜100分],
  [#strong[核力]の性質（強い、短い距離でだけはたらく、芯の斥力、電荷によらない、スピンによる）を、これまでの事実から説明できる],
  [方程式$(nabla^2 - mu^2) phi = -g delta^3 (bold(r))$を3~次元のフーリエ変換で解き、#strong[湯川ポテンシャル]を導ける],
  [力の到達距離とやりとりする粒子の質量の関係$a = ℏ slash (m c)$を導き、π中間子の質量を見積もれる],
)

#prereq[#box[第27巻第6・7節]（ポアソン方程式のグリーン関数、3~次元のフーリエ変換）、#box[第44巻第8節]（ボルン近似）、#box[第30巻第3節]（エネルギー運動量関係）、#box[第38巻第3節]（ド・ブロイの関係）、#box[第1節]（原子核の半径）、#box[第2節]（結合エネルギー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子核の中の陽子どうしは、クーロン力で反発しています。それでも原子核がまとまっているのは、核子どうしに、クーロン力よりずっと強い引力がはたらくからです。

この力は、どのような形をしているのでしょうか。1935~年、湯川秀樹は、電磁気の力が光によって伝わるように、核子どうしの力も、質量をもつ未知の粒子のやりとりで伝わると考えました。

この節では、その考えから、短い距離でだけはたらく力の形を導き、やりとりする粒子の質量を見積もります。

#recall(src: [#box[第27巻第6・7節]、#box[第44巻第8節]、#box[第30巻第3節]、#box[第38巻第3節]])[
  - ポアソン方程式のグリーン関数（#box[第27巻第6節]）：$nabla^2 G = -delta^3 (bold(r))$の、遠くで0になる解は$G = 1 slash (4 pi r)$です。原点の点電荷$q$のつくる静電ポテンシャル$phi = q slash (4 pi epsilon_0 r)$は、この形です。
  - 3~次元のフーリエ変換（#box[第27巻第7節]）：変換と逆変換は
    $ tilde(f)(bold(k)) = integral f(bold(r)) ee^(-ii bold(k) dot bold(r)) dif^3 r, quad f(bold(r)) = integral tilde(f)(bold(k)) ee^(ii bold(k) dot bold(r)) (dif^3 k) / (2 pi)^3 $
    で、#h(1.2pt)$nabla^2$は$-k^2$~倍になり、$delta^3 (bold(r))$の変換は1です。
  - 遮蔽されたクーロン力（#box[第44巻第8節]）：球対称な$V(r)$の変換は
    $ tilde(V)(q) = (4 pi) / q integral_0^infinity r V(r) sin q r dif r $
    で、$V = kappa ee^(-r slash a) slash r$には次の積分を使いました。
    $ integral_0^infinity ee^(-r slash a) sin q r dif r = q / (q^2 + 1 slash a^2) $
    ボルン近似の散乱振幅は$f approx -(m slash (2 pi ℏ^2)) tilde(V)(bold(q))$です。
  - エネルギー運動量関係（#box[第30巻第3節]）は$E^2 = (p c)^2 + (m c^2)^2$、ド・ブロイの関係（#box[第38巻第3節]）は$E = ℏ omega$、$p = ℏ k$です。
]

#part[核力の性質]

#step(1, [事実から読み取れること])[
  これまでに見た事実から、核子どうしの力について、次のことがわかります。
  - #strong[強い]：核子1~個あたりの結合エネルギーは約8~MeVです。1~fm離れた陽子どうしのクーロン力のポテンシャルエネルギーは1.44~MeVほどなので、これに打ち勝って核子を結びつける力は、ずっと強いはずです。
  - #strong[短い距離でだけはたらく]：$B slash A$がほぼ一定であること（#box[第2節]）から、1~つの核子は隣の核子とだけ結びつきます。力が届くのは1〜2~fmほどです。
  - #strong[近づきすぎると反発する]：核子の密度がどの原子核でも同じこと（#box[第1節]）から、核子を詰めこむと強い斥力（芯）がはたらくとわかります。芯の大きさ0.5~fmほどは、高いエネルギーの散乱から決まります。
  - #strong[電荷によらない]：陽子と中性子の数を入れかえた原子核の組（確認問題2.2(2)）は、クーロンの項を除くと結合エネルギーが同じで、陽子どうしと中性子どうしの核力は同じです。陽子と中性子のあいだも、同じ状態では散乱からほぼ同じとわかります。
  - #strong[スピンによる]：陽子と中性子は、スピンが平行なときだけ重陽子として結合し、逆向きでは結合しません（次の#box[第4節]で調べます）。
]

#definition(title: [定義　核力])[
  核子どうしにはたらく、電磁気の力とは別の強い力を、#strong[核力]（nuclear force）と呼びます。

  約1.4~fmより遠くでは急に弱くなる引力で、0.5~fmほどより近くでは強い斥力になり、陽子と中性子の区別にほとんどよらず、核子のスピンの向きによって変わります。
]

#zu("3.1", fig31, [核子どうしのポテンシャルの例（リードが1968~年に散乱に合わせたもので、2~つの核子のスピンが逆向きの状態）。0.84~fmで約$-97$~MeVの深さになり、それより内側は斥力（0.64~fmより内側で正）、遠くでは π中間子1~個のやりとりによる湯川型の部分（破線）に近づく。])

#part[湯川ポテンシャル]

#step(2, [場の方程式とフーリエ変換])[
  電荷のまわりの静電ポテンシャルは$nabla^2 phi = -rho slash epsilon_0$を満たし、点電荷では$phi prop 1 slash r$で、力は遠くまで届きます。湯川は、核子のまわりにできる場$phi$が、質量の項$mu^2$（$mu > 0$）を加えた方程式
  $ (nabla^2 - mu^2) phi = -g delta^3 (bold(r)) $
  を満たすと考えました。$g$は、核子が場をつくる強さを表す定数です。両辺を3~次元のフーリエ変換すると、#h(1.2pt)$nabla^2$は$-k^2$~倍、$delta^3 (bold(r))$は1になるので
  $ -(k^2 + mu^2) tilde(phi)(bold(k)) = -g, quad tilde(phi)(bold(k)) = g / (k^2 + mu^2) $
  です。微分方程式が、割り算に変わりました。
]

#step(3, [逆変換で場を求める])[
  $tilde(phi)$が$g slash (k^2 + mu^2)$になる関数を探します。$ee^(-mu r) slash r$のフーリエ変換は、#box[第44巻第8節]の式で$a = 1 slash mu$として
  $ integral (ee^(-mu r)) / r ee^(-ii bold(k) dot bold(r)) dif^3 r = (4 pi) / k integral_0^infinity ee^(-mu r) sin k r dif r = (4 pi) / k k / (k^2 + mu^2) = (4 pi) / (k^2 + mu^2) $
  です。よって
  $ phi(r) = g / (4 pi) (ee^(-mu r)) / r $
  です。$mu -> 0$では$phi -> g slash (4 pi r)$となり、ポアソン方程式のグリーン関数、つまりクーロン型に戻ります。$mu > 0$では、$1 slash mu$より遠くで$ee^(-mu r)$が急に小さくなり、場は遠くまで届きません（図3.2）。
]

#step(4, [核子どうしのポテンシャルエネルギー])[
  この場の中にもう1~つの核子を置くと、2~つの核子のポテンシャルエネルギーは、場の強さ$phi$と$g$の積で決まり、湯川はこれを引力として
  $ V(r) = -g^2 / (4 pi) (ee^(-r slash a)) / r, quad a = 1 / mu $
  と表しました。$a$が力の届く距離で、$g^2 slash (4 pi)$の単位は$e^2 slash (4 pi epsilon_0)$と同じ#box[MeV·fm]です。クーロン力の$e^2 slash (4 pi epsilon_0 r)$にくらべて、$ee^(-r slash a)$がかかっているところがちがいます。
]

#definition(title: [定義　湯川ポテンシャル])[
  $V(r) = -(g^2 slash (4 pi)) ee^(-r slash a) slash r$の形のポテンシャルエネルギーを、#strong[湯川ポテンシャル]（Yukawa potential）と呼びます。

  $a$を力の到達距離と呼び、$r >> a$では急に0に近づき、$r << a$ではクーロン型と同じ$1 slash r$の形になります。
]

#zu("3.2", fig32, [$r$をかけたポテンシャル。クーロン型は一定だが、湯川型は$ee^(-r slash a)$で減り、$r = a$で$1 slash ee$、$r = 3 a$で約0.05になる。])

#part[到達距離と粒子の質量]

#step(5, [やりとりする粒子の質量])[
  場が時間にもよるときは、方程式に時間の微分が加わります。光（$mu = 0$）の波動方程式にならって
  $ 1 / c^2 (partial^2 phi) / (partial t^2) - nabla^2 phi + mu^2 phi = 0 $
  とし、平面波$phi = ee^(ii (bold(k) dot bold(r) - omega t))$を入れると、$omega^2 slash c^2 = k^2 + mu^2$です。両辺に$ℏ^2 c^2$をかけ、$E = ℏ omega$、$p = ℏ k$とすると
  $ E^2 = (p c)^2 + (ℏ c mu)^2 $
  となり、エネルギー運動量関係とくらべると、この場の波は、質量$m = ℏ mu slash c$の粒子としてふるまいます。よって、力の到達距離は
  $ a = 1 / mu = ℏ / (m c) $
  です。重い粒子のやりとりほど、力は短い距離でしか届きません。
]

#readeq[
  - #strong[時間とエネルギーで見ると]：粒子を1~つ出した途中の状態は、エネルギーが$m c^2$だけ足りないので、#box[第44巻第2節]の時間とエネルギーの関係から、$ℏ slash (m c^2)$ほどしか続かないと見積もれます（大きさの目安です）。その間に光の速さで進んでも、届くのは$c times ℏ slash (m c^2) = ℏ slash (m c)$までです。
  - #strong[光子は質量0]：電磁気の力を伝える光子は質量が0なので、$a -> infinity$で、クーロン力は遠くまで届きます。
  - #strong[到達距離から質量へ]：$a$を測れば、$m c^2 = ℏ c slash a$で、まだ見つかっていない粒子の質量が予言できます。
]

#example("read-3",split:false,title: [核力の到達距離から粒子の質量を見積もる])[
  核力の到達距離を$a = 1.4$~fmとすると、やりとりする粒子の静止エネルギーは
  $ m c^2 = (ℏ c) / a = (197.3 "MeV·fm") / (1.4 "fm") approx 141 "MeV" $
  で、電子（0.511~MeV）の約280~倍です。湯川は1935~年に、電子の約200~倍の質量の粒子を予言し、1947~年に、宇宙線の中から電荷をもつ π中間子（139.6~MeV）が見つかりました。

  電荷をもたないもの（135.0~MeV）は1950~年に見つかりました。$m c^2 = 139.6$~MeVなら$a = 197.3 slash 139.6 "fm" med approx 1.41$~fmです。
]

#stuck[
  #qa(
    [クーロン力では同じ符号の電荷が反発するのに、湯川の力ではなぜ核子どうしが引き合うのですか。],
    [やりとりする粒子のスピンによります。光子はスピン1で、そのやりとりでは同じ符号の源が反発します。湯川の場の粒子はスピン0で、そのやりとりでは同じ種類の源が引き合います。これは場の量子論で示されることなので（深追い注意）、この節では、引力になる符号を選んでいます。],
  )
  #qa(
    [湯川ポテンシャルは、どの距離でも核力を表すのですか。],
    [いいえ。π中間子1~個のやりとりで決まるのは、2〜3~fmより遠い部分です（図3.1の破線）。それより近くでは、もっと重い粒子のやりとりも無視できず、芯の斥力もはたらきます。],
  )
]

#misread[
  「核力はクーロン力より強いので、原子核のどの核子どうしも強く引き合っている」というのは誤りです。

  核力は数fm離れるとほとんど0で、隣の核子にしか届きません。一方、クーロン力は遠くまで届くので、重い原子核の陽子は、ほかのすべての陽子から反発を受けます。

  重い原子核が不安定になり、α崩壊（#box[第7節]）や核分裂（#box[第10節]）を起こすのは、このためです。
]

#summary[核力は約1.4~fmを超えると急に弱まり、ごく近くでは強い斥力に変わります。\ 質量$m$の粒子をやりとりすると、湯川ポテンシャルの到達距離は$ℏ slash (m c)$です。]

#exercise("E3-0", [距離を掛けて比べる],kind:[例題])[
湯川ポテンシャル$V(r)=-C ee^(-r slash a) slash r$で、$C>0$です。距離を1.0~fmから3.0~fmに変えると、ポテンシャルの絶対値は12#sym.wj;分の1になりました。

$ℏ c=197.3$~#box[MeV·fm]として、$a$と、やりとりする粒子の静止エネルギーを求めてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  湯川の場の形と、核力の届く距離を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral_0^infinity ee^(-mu r) sin k r dif r = k slash (k^2 + mu^2)$を、$sin k r$を指数関数で表して示しなさい。],
    [(2)　$r > 0$で、$phi = g ee^(-mu r) slash (4 pi r)$が$(nabla^2 - mu^2) phi = 0$を満たすことを、#h(1.2pt)$nabla^2 phi = (1 slash r) dif^2 (r phi) slash upright(d) r^2$を使って確かめなさい。],
    [(3)　半径$r$の球面を通って外へ出る$-nabla phi$の流束が$g (1 + mu r) ee^(-mu r)$であることを示し、$r -> 0$と$r -> infinity$での値を答えなさい。],
    [(4)　核子1~個あたりの結合エネルギーがほぼ一定であること（#box[第2節]）から、核力の届く距離について何が言えるかを、理由とともに答えなさい。],
  )
]

#exercise("s3.2", [3.2])[
  到達距離と質量を見積もります（$ℏ c = 197.3$~#box[MeV·fm]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ω中間子（静止エネルギー783~MeV）のやりとりによる力の到達距離を求め、図3.1の芯の大きさとくらべなさい。],
    [(2)　ステップ5の$omega^2 slash c^2 = k^2 + mu^2$から$a = ℏ slash (m c)$を導き、湯川が到達距離2~fmから見積もった粒子の静止エネルギーが、電子の何倍かを求めなさい。],
    [(3)　$a = 1.41$~fmの湯川型の$ee^(-r slash a)$を、$r = 1$、3、10~fmで求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  中性子と陽子の散乱を、湯川ポテンシャル$V = -(g^2 slash (4 pi)) ee^(-mu r) slash r$とボルン近似で考えます（$m$は換算質量）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　散乱振幅が$f = m g^2 slash (2 pi ℏ^2 (q^2 + mu^2))$であることを示しなさい。],
    [(2)　$k << mu$では、微分断面積が散乱角によらないことを示しなさい。],
    [(3)　$mu = 0.709$~fm#super[−1]、$k = 1.0$~fm#super[−1]のとき、微分断面積が真正面の値の$1 slash 4$になる散乱角を求めなさい。],
  )
]

#deepdive[
  π中間子はパリティが負の粒子なので、1~個のやりとりは、核子のスピンの向きによる力（#box[第4節]のテンソル力など）になります。

  中ほどの距離の引力は2~個のπ中間子の、芯の斥力はω中間子のやりとりから来ると考えられています。

  ステップ5の方程式は#box[第50巻第1節]「クライン-ゴルドン方程式」で、粒子のスピンと力の符号の関係は#box[第57巻第7節]「粒子の交換と伝搬関数」で学びます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([核力の性質を、これまでの事実から説明できる], [ステップ1、定義（核力）、図3.1、手が止まりやすいところ、よくある誤解、確認問題3.1(4)]),
  ([場の方程式をフーリエ変換で解き、湯川ポテンシャルを導ける], [ステップ2〜4、定義（湯川ポテンシャル）、図3.2、確認問題3.1・3.3]),
  ([到達距離と粒子の質量の関係を導き、π中間子の質量を見積もれる], [ステップ5、式を読む、#study-ref("read-3")[解説例「核力の到達距離から粒子の質量を見積もる」]、確認問題3.2]),
)

#nextsec([第4節　重陽子])[
  陽子と中性子が1~つずつ結びついた重陽子を井戸型のポテンシャルで調べ、4~重極モーメントから核力のスピンによる性質を読み取ります。
]
]
