#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：一様な電荷の球の形状因子 |F(q)|² = [3(sin x − x cos x)/x³]²（x = qR）。縦は対数。最初の0は x = 4.49、次は 7.73。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.62
  let ymin = -6.0
  let Y(v) = (v - ymin) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (12.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(0.5)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((12.7 * sx, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$q R$])
  content((0, Y(0.5) + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[$abs(F(q))^2$])
  for x in (0, 2, 4, 6, 8, 10, 12) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for (v, l) in ((0, [$1$]), (-2, [$10^(-2)$]), (-4, [$10^(-4)$]), (-6, [$10^(-6)$])) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 7.5pt, fill: c.sub, l))
  }
  let F(x) = if x < 0.01 { 1.0 } else { 3 * (calc.sin(x) - x * calc.cos(x)) / (x * x * x) }
  let pts = range(1, 1241).map(i => { let x = 12.4 * i / 1240; let v = calc.max(calc.log(calc.max(F(x) * F(x), 1e-12)), ymin); (x * sx, Y(v)) })
  line((0, Y(0)), ..pts, stroke: 1.0pt + c.blue)
  for (x0, l) in ((4.493, [$4.49$]), (7.725, [$7.73$])) {
    content((x0 * sx + 0.1, Y(-5.3)), anchor: "west", lab(size: 7.5pt, fill: c.orange, l))
  }
})

// 図1.2：原子核の半径（電荷の分布を一様な球とみなしたときの半径 √(5/3) r_rms）と A^(1/3)。直線は R = 1.2~A^(1/3) fm。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.7
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (6.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 8.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.7 * sx, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$A^(1 slash 3)$])
  content((0, 8.0 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[$R$（fm）])
  for x in (1, 2, 3, 4, 5, 6) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for v in (2, 4, 6) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#v])
  }
  line((0, 0), (6.4 * sx, 1.2 * 6.4 * sy), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  content((5.0 * sx, 1.2 * 6.4 * sy), anchor: "east", lab(size: 7.5pt, fill: c.blue)[$R = 1.2 A^(1 slash 3)$~fm])
  for (a, r, name, dx) in ((2.289, 3.189, [#super[12]C], -0.1), (2.520, 3.484, [#super[16]O], 0.0), (3.420, 4.490, [#super[40]Ca], -0.1), (4.481, 5.511, [#super[90]Zr], -0.1), (4.932, 6.006, [#super[120]Sn], -0.1), (5.925, 7.102, [#super[208]Pb], -0.1)) {
    circle((a * sx, r * sy), radius: 0.07, fill: c.orange, stroke: none)
    content((a * sx + dx, r * sy + (if dx < 0 { 0.08 } else { 0.13 })), anchor: (if dx < 0 { "south-east" } else { "south" }), lab(size: 7.5pt, fill: c.orange, name))
  }
})

#opener(no: 1, title: [原子核の大きさと構成], subtitle: [速い電子の回折で、原子核の電荷の広がりを測る])

#goals(time: [80〜100分],
  [原子核が陽子と中性子（#strong[核子]）でできていることと、原子核の物理で使う単位（fm、MeV）の大きさを説明できる],
  [電子の散乱をボルン近似で扱い、断面積が点電荷の場合の$abs(F(q))^2$~倍になること（#strong[形状因子]）を導ける],
  [回折の極小から#strong[原子核の半径]を求め、半径が$A^(1 slash 3)$に比例して密度が一定であることを説明できる],
)

#prereq[#box[第7巻第10節]（ラザフォードの散乱公式）、#box[第44巻第8節]（ボルン近似）、#box[第27巻第6・7節]（ポアソン方程式、3~次元のフーリエ変換）、#box[第30巻第3節]（エネルギー運動量関係）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ラザフォードは、金の箔でα粒子がはね返されることから、原子の中心に小さく重い原子核があることを見つけました。

では、原子核そのものの大きさや中身はどうなっているのでしょうか。この巻では、原子核を、陽子と中性子が量子力学にしたがって集まった系として扱います。

最初の節では、原子核の大きさを測る方法を調べます。核力を感じない速い電子をあてると、原子核の電荷の広がりが、光の回折と同じような模様として見えてきます。

#recall(src: [#box[第7巻第10節]、#box[第44巻第8節]、#box[第27巻第6・7節]、#box[第30巻第3節]])[
  - ラザフォードの散乱公式（#box[第7巻第10節]）：点電荷どうしのクーロン力$kappa slash r^2$（$kappa = q_1 q_2 slash (4 pi epsilon_0)$）による、運動エネルギー$E$の粒子の散乱は
    $ (dif sigma) / (dif Omega) = (kappa / (4 E))^2 1 / (sin^4(theta slash 2)) $
    です。
  - ボルン近似（#box[第44巻第8節]）：ポテンシャルが弱いとき、散乱振幅と断面積は
    $ f approx -m / (2 pi ℏ^2) tilde(V)(bold(q)), quad (dif sigma) / (dif Omega) = abs(f)^2 $
    で、$ℏ bold(q) = ℏ bold(k)' - ℏ bold(k)$は粒子が受け取る運動量、$q = 2 k sin(theta slash 2)$です。点電荷では、ラザフォードの式と同じになりました。
  - ポアソン方程式と3~次元のフーリエ変換（#box[第27巻第6・7節]）：電荷の密度$rho$のつくる静電ポテンシャル$phi$は$nabla^2 phi = -rho slash epsilon_0$を満たします。フーリエ変換$tilde(f)(bold(q)) = integral f ee^(-ii bold(q) dot bold(r)) dif V$で、#h(1.2pt)$nabla^2$は$-q^2$~倍になります。
  - エネルギー運動量関係（#box[第30巻第3節]）：$E^2 = (p c)^2 + (m c^2)^2$で、$E >> m c^2$なら$E approx p c$です。
]

#part[原子核をつくるもの]

#step(1, [陽子と中性子])[
  原子核は、正の電荷$e$をもつ陽子と、電荷をもたない中性子でできています。陽子の数を原子番号$Z$、中性子の数を$N$、その和を質量数$A = Z + N$と呼び、原子核を$""^A X$（$X$は元素の記号）と書きます。陽子と中性子の静止エネルギーは
  $ m_p c^2 = 938.27 "MeV", quad m_n c^2 = 939.57 "MeV" $
  で、ほとんど同じです（電子は0.511~MeV）。原子核の長さは$1 "fm" med = 10^(-15)$~m（フェムトメートル）で、エネルギーはMeVで測ります。次の2~つの組み合わせをよく使います。
  $ ℏ c = 197.3 "MeV·fm", quad e^2 / (4 pi epsilon_0) = 1.440 "MeV·fm" $
]

#definition(title: [定義　核子])[
  原子核をつくる陽子と中性子を、まとめて#strong[核子]（nucleon）と呼びます。原子核$""^A X$は、$Z$~個の陽子と$N = A - Z$~個の中性子、合わせて$A$~個の核子からなります。
]

#step(2, [α粒子で測れる大きさ])[
  エネルギー5.0~MeVのα粒子（電荷$2 e$）が、金の原子核（$Z = 79$）に正面から近づくと、クーロン力のポテンシャルエネルギーが運動エネルギーに等しくなる距離まで近づいて、はね返ります。
  $ d = (2 times 79 times 1.440 "MeV·fm") / (5.0 "MeV") approx 46 "fm" $
  です。ラザフォードの実験では、α粒子は原子核に46~fmより近づかないので、原子核は点電荷に見えました。

  もっと速い粒子で近づくと、ラザフォードの式からずれ、原子核の大きさが見え始めます。けれどもα粒子は核力も感じるので、電荷の分布だけを見るには、核力を感じない電子を使います。
]

#part[電子の散乱と形状因子]

#step(3, [広がった電荷による散乱])[
  原子核の電荷の密度を$rho(bold(r))$（#h(1.2pt)$integral rho dif V = Z e$）とします。電子（電荷$-e$）のポテンシャルエネルギーは$V = -e phi$で、ポアソン方程式をフーリエ変換すると$-q^2 tilde(phi) = -tilde(rho) slash epsilon_0$なので
  $ tilde(V)(bold(q)) = -(e tilde(rho)(bold(q))) / (epsilon_0 q^2) $
  です。ボルン近似の散乱振幅は$f = (m e tilde(rho)(bold(q))) slash (2 pi epsilon_0 ℏ^2 q^2)$です。点電荷$Z e$なら$tilde(rho) = Z e$で、ラザフォードの式の散乱振幅$f_"点"$になります。そこで
  $ F(bold(q)) = (tilde(rho)(bold(q))) / (Z e) = 1 / (Z e) integral rho(bold(r)) ee^(-ii bold(q) dot bold(r)) dif V $
  とおくと、$f = f_"点" F(bold(q))$で
  $ (dif sigma) / (dif Omega) = ((dif sigma) / (dif Omega))_"点" abs(F(bold(q)))^2 $
  です。
]

#definition(title: [定義　形状因子])[
  原子核の電荷の密度のフーリエ変換を全電荷でわった$F(bold(q))$を、#strong[形状因子]（form factor）と呼びます。

  $F(0) = 1$で、広がった電荷による散乱の断面積は、点電荷の場合の$abs(F(bold(q)))^2$~倍です。
]

#readeq[
  - #strong[光の回折と同じ]：$F(bold(q))$は、電荷の分布という「穴」を通った波の回折の振幅と同じ形の積分です。$q$を変えて断面積を測ると、電荷の分布の形がわかります。
  - #strong[速い電子の散乱]：光速に近い電子では、点電荷による散乱に相対論の補正が必要です。補正した式をモットの式（Mott formula）と呼びます。この巻では導出は扱いません。この式にも同じ$abs(F(bold(q)))^2$が掛かり、$ℏ q = 2 p sin(theta slash 2)$です。
  - #strong[小さな$q$]：球対称な分布では$F approx 1 - q^2 chevron.l r^2 chevron.r slash 6$です（確認問題1.1(2)）。$q$の小さいところの減り方から、電荷の広がりの2#sym.wj;乗平均$chevron.l r^2 chevron.r$が決まります。
]

#step(4, [一様な球の形状因子])[
  半径$R$の球の中に電荷が一様に分布しているとします。球対称なので、$bold(q)$の向きを軸にとると、#h(1.2pt)$integral_0^pi ee^(-ii q r cos theta) sin theta dif theta = 2 sin(q r) slash (q r)$から
  $ F(q) = 3 / (R^3) integral_0^R (sin q r) / (q r) r^2 dif r = (3 (sin x - x cos x)) / x^3, quad x = q R $
  です。$x -> 0$で1になり、$tan x = x$を満たす$x = 4.49$、$7.73$、… で0になります（図1.1）。断面積には、回折の極小が現れます（積分の途中は確認問題1.1(1)）。
]

#zu("1.1", fig11, [一様な電荷の球の形状因子の2#sym.wj;乗$abs(F(q))^2$（縦は対数）。$q R = 4.49$、$7.73$で0になり、回折の極小になる。実際の原子核では、表面のぼやけで山の高さが速く下がり、電荷の大きい原子核ではボルン近似からのずれ（手が止まりやすいところ）で極小が埋まる。])

#part[原子核の半径]

#step(5, [半径と核子の数])[
  電子の散乱の極小の位置や、小さな$q$での減り方から決めた原子核の半径を、一様な球とみなしたときの半径$R$で表すと、図1.2のように$A^(1 slash 3)$にほぼ比例します。大きな原子核ほど
  $ R approx r_0 A^(1 slash 3), quad r_0 approx 1.2 "fm" $
  に近づきます。体積$4 pi R^3 slash 3$が$A$に比例するので、核子の数の密度は
  $ n = A / (4 pi R^3 slash 3) = 3 / (4 pi r_0^3) approx 0.14 space "fm"^(-3) $
  で、原子核によらずほぼ一定です。原子核は、決まった密度の液体の滴のように、核子を加えると体積がふえるのです。
]

#definition(title: [定義　原子核の半径])[
  原子核の電荷の分布を一様な球とみなしたときの半径$R$を、#strong[原子核の半径]（nuclear radius）と呼びます。

  大きな原子核では$R approx 1.2 A^(1 slash 3)$~fmです。
]

#zu("1.2", fig12, [原子核の半径と$A^(1 slash 3)$の関係。確認問題1.1（3）の一様な球の式$chevron.l r^2 chevron.r = 3 R^2 slash 5$を使い、電荷分布の2#sym.wj;乗平均半径から$R=sqrt(5 slash 3) sqrt(chevron.l r^2 chevron.r)$を求めた。破線は$R = 1.2 A^(1 slash 3)$~fm。軽い原子核では表面のぼやけが占める割合が大きく、半径は破線よりやや大きい。])

#example("read-1",split:false,title: [鉛の原子核の回折の極小])[
  鉛$""^208"Pb"$の半径は$R = 1.2 times 208^(1 slash 3) "fm" med approx 7.1$~fmです。運動量$p c = 500$~MeVの電子では$k = p slash ℏ = 500 slash 197.3 space "fm"^(-1) med approx 2.53$~fm#super[−1]です。

  最初の極小は$q R = 4.49$、つまり$q = 0.632$~fm#super[−1]のところなので
  $ sin theta / 2 = q / (2 k) = 0.632 / (2 times 2.53) approx 0.125, quad theta approx 14 degree $
  に現れます。実験では、このような極小の位置から原子核の半径が決められています。逆に、原子核の大きさを見分けるには、電子の波長$2 pi slash k$が原子核の大きさの程度以下でなければならず、数百MeVの電子が必要です。
]

#stuck[
  #qa(
    [陽子や中性子をあてて大きさを測らないのは、なぜですか。],
    [陽子や中性子は核力を感じ、その力の形がまだわかっていないからです。電子は電磁気の力だけを感じ、その力はよくわかっているので、測った断面積から電荷の分布だけを取り出せます。中性子の分布は、電荷がないので電子では見えず、別の方法で調べます。],
  )
  #qa(
    [ボルン近似は、弱いポテンシャルの近似でした。鉛のように電荷の大きい原子核にも使えるのですか。],
    [$Z e^2 slash (4 pi epsilon_0 ℏ c)$（$e^2 slash (4 pi epsilon_0 ℏ c) = 1.440 slash 197.3 approx 1 slash 137$）が1より小さいことが目安です（#box[第44巻第8節]の深追い注意の$kappa slash (ℏ v)$で、粒子の速さ$v$を$c$にしたもの）。鉛では$82 slash 137 approx 0.6$なので、正確な比較には補正が必要です。それでも、極小の位置や$F$の形はボルン近似でよくわかり、実験の解析では補正を入れて半径を決めます。],
  )
]

#misread[
  「核子を2~倍にすると、原子核の半径も2~倍になる」というのは誤りです。半径は$A^(1 slash 3)$に比例するので、$A$を2~倍にしても半径は$2^(1 slash 3) approx 1.26$~倍です。2~倍になるのは体積です。
]

#summary[電子の散乱の断面積は点電荷の$abs(F(q))^2$~倍で、$F$は電荷の分布のフーリエ変換です。\ 原子核の半径は約$1.2 A^(1 slash 3)$~fmで、核子の密度はほぼ一定です。]

#exercise("E1-0", [同じ角度に現れた暗い輪],kind:[例題])[
2つの原子核に電子を当て、最初の回折の極小が同じ角度に現れるようにしました。電子の運動量は小さい核で大きい核の1.5~倍です。

電荷は一様な球に分布し、反跳は無視します。大きい核の半径と質量数は小さい核の何倍ですか。半径の式の係数は共通とします。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  形状因子を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4の一様な球の$F(q)$を、積分を計算して導きなさい。],
    [(2)　球対称な電荷の分布で、$ee^(-ii bold(q) dot bold(r))$を$q$の2#sym.wj;次まで展開し、$F approx 1 - q^2 chevron.l r^2 chevron.r slash 6$を示しなさい（$chevron.l r^2 chevron.r = integral r^2 rho dif V slash (Z e)$）。],
    [(3)　一様な球では$chevron.l r^2 chevron.r = 3 R^2 slash 5$であることを示し、（1）の$F$の$x$の2#sym.wj;次の項と一致することを確かめなさい。],
    [(4)　ポアソン方程式をフーリエ変換して$tilde(V)(bold(q))$を$tilde(rho)(bold(q))$で表し、ボルン近似の散乱振幅が$f = f_"点" F(bold(q))$になることを導きなさい。],
  )
]

#exercise("s1.2", [1.2])[
  原子核の大きさと密度を見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$r_0 = 1.2$~fmとして、$""^4"He"$、$""^56"Fe"$、$""^238"U"$の半径を求めなさい。],
    [(2)　原子核の質量の密度をkg/m#super[3]で求め、水の密度とくらべなさい（核子の質量$1.67 times 10^(-27)$~kg）。],
    [(3)　鉛の原子核の半径7.1~fmは、鉛の原子の半径（約0.18~nm）の何分の1ですか。],
  )
]

#exercise("s1.3", [1.3])[
  電子の散乱の実験を見積もります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$p c = 300$~MeVの電子を$""^40"Ca"$にあてると、最初の回折の極小は何度に現れますか（$R = 1.2 A^(1 slash 3)$~fm、一様な球）。],
    [(2)　金の原子核（$Z = 79$）に正面から近づく30~MeVのα粒子は、どこまで近づけますか。金の原子核の半径とくらべなさい。],
    [(3)　$""^40"Ca"$の電荷の2#sym.wj;乗平均の半径は3.48~fmです。一様な球とみなした半径を求め、$1.2 A^(1 slash 3)$~fmとくらべなさい。],
  )
]

#deepdive[
  電子の散乱で原子核の大きさを測ったホフスタッターは、1961~年のノーベル物理学賞を受けました。

  同じ方法で陽子にも広がり（今の値で、電荷の2#sym.wj;乗平均の半径が約0.84~fm）があるとわかり、核子も点ではなく、中にクォークをもつ手がかりになりました（#box[第57巻第1節]「素粒子と相互作用」）。

  中性子の多い重い原子核では、中性子の分布が陽子の分布より少し広いことも、別の方法でわかっています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([核子と、原子核の単位（fm、MeV）の大きさを説明できる], [ステップ1・2、定義（核子）、確認問題1.3(2)]),
  ([断面積が点電荷の場合の$abs(F(q))^2$~倍になることを導ける], [ステップ3・4、定義（形状因子）、式を読む、図1.1、手が止まりやすいところ、確認問題1.1]),
  ([回折の極小から原子核の半径を求め、密度が一定であることを説明できる], [ステップ5、定義（原子核の半径）、図1.2、#study-ref("read-1")[解説例「鉛の原子核の回折の極小」]、よくある誤解、確認問題1.2・1.3(1)(3)]),
)

#nextsec([第2節　結合エネルギー])[
  原子核の質量は、ばらばらの核子の質量の和より小さくなっています。その差である結合エネルギーを、液体の滴の模型で表す質量公式を作ります。
]
]
