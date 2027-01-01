#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：共動座標の半径 χ の円の周の長さ C と、平らな空間の 2πaχ の比 S_k (χ)/χ。
// k = 1 では sin χ / χ（1より小さい）、k = 0 では 1、k = −1 では sinh χ / χ（1より大きい）。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 1.45
  let P(u, v) = (u * sx, v * sy)
  line(P(0, 0), P(3.4, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 2.45), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(3.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$chi$])
  content((0.08, 2.45 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$C slash (2 pi a chi)$])
  line(P(0, 1), P(3.14159, 1), stroke: 1.2pt + c.green)
  content(P(3.2, 1), anchor: "west", lab(size: 7.5pt, fill: c.green)[$k = 0$])
  let pts = range(1, 61).map(i => { let u = i * 3.14159 / 60; P(u, calc.sin(u) / u) })
  line(P(0, 1), ..pts, stroke: 1.2pt + c.blue)
  content(P(1.75, 0.45), anchor: "north-east", lab(size: 7.5pt, fill: c.blue)[$k = 1$])
  let qs = range(1, 61).map(i => { let u = i * 2.33 / 60; P(u, (calc.exp(u) - calc.exp(-u)) / 2 / u) })
  line(P(0, 1), ..qs, stroke: 1.2pt + c.orange)
  content(P(1.85, 1.85), anchor: "south-east", lab(size: 7.5pt, fill: c.orange)[$k = -1$])
  for (u, t) in ((1, [1]), (2, [2]), (3.14159, [$pi$])) {
    line(P(u, 0), (u * sx, -0.07), stroke: 0.5pt + c.sub)
    content((u * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2])) {
    line(P(0, v), (-0.07, v * sy), stroke: 0.5pt + c.sub)
    content((-0.1, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
})

// 図8.2：共動座標の格子と銀河（点）。左は時刻 t1、右はスケール因子が 1.5 倍になった時刻 t2。
// 銀河の共動座標は変わらない。右の矢印は、銀河 A（赤）から見た遠ざかる速さ（A からの距離に比例）。
#let gal = ((0.5, 0.6), (1.6, 0.4), (2.5, 1.2), (3.4, 0.7), (0.7, 1.8), (3.2, 2.5), (0.4, 3.3), (1.4, 3.4), (2.6, 3.5), (3.6, 3.6), (1.3, 2.6), (2.9, 1.9))
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (2.0, 2.0)
  let panel(ox, s) = {
    for k in range(5) {
      line((ox + k * s, 0), (ox + k * s, 4 * s), stroke: 0.4pt + c.line)
      line((ox, k * s), (ox + 4 * s, k * s), stroke: 0.4pt + c.line)
    }
    for g in gal { circle((ox + g.at(0) * s, g.at(1) * s), radius: 0.06, fill: c.blue, stroke: none) }
    circle((ox + A.at(0) * s, A.at(1) * s), radius: 0.08, fill: c.red, stroke: none)
  }
  panel(0, 0.85)
  panel(4.4, 1.275)
  for g in gal {
    let dx = g.at(0) - A.at(0)
    let dy = g.at(1) - A.at(1)
    let x0 = 4.4 + g.at(0) * 1.275
    let y0 = g.at(1) * 1.275
    arr((x0 + 0.08 * dx / calc.sqrt(dx * dx + dy * dy), y0 + 0.08 * dy / calc.sqrt(dx * dx + dy * dy)), (x0 + 0.32 * dx, y0 + 0.32 * dy), color: c.orange, w: 0.8pt, s: 0.45)
  }
  content((A.at(0) * 0.85 + 0.12, A.at(1) * 0.85 + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.red)[A])
  content((4.4 + A.at(0) * 1.275 + 0.1, A.at(1) * 1.275 - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.red)[A])
  content((1.7, -0.2), anchor: "north", lab(size: 8pt)[時刻$t_1$])
  content((4.4 + 2.55, -0.2), anchor: "north", lab(size: 8pt)[時刻$t_2$（$a$が1.5倍）])
})

// 図8.3：光の世界線（a ∝ t^(2/3)、a(t0) = 1、t0 = 1）。共動座標 χe = 1.5 の銀河が時刻 te = 1/8 と
// te + δte に出した波の2つの山（青）は、時刻 t0 と t0 + δt0 に原点に届く。δt0/δte はおよそ a(t0)/a(te) = 4。
// 光の世界線は χ(t) = χe − 3(t^(1/3) − ts^(1/3))（ts は出た時刻）。
#let fig83 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.3
  let sy = 3.9
  let P(u, v) = (u * sx, v * sy)
  line(P(0, 0), P(1.85, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 1.38), stroke: 0.6pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content(P(1.9, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$chi$])
  content(P(0, 1.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$t slash t_0$])
  line(P(1.5, 0), P(1.5, 1.3), stroke: 0.6pt + c.sub)
  content((1.5 * sx, -0.12), anchor: "north", lab(size: 8pt)[銀河（$chi_"e"$）])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[私たち（$chi = 0$）])
  let te = 0.125
  let dte = 0.05
  let ray(ts) = {
    let t1 = calc.pow(calc.pow(ts, 1 / 3) + 0.5, 3)
    range(0, 61).map(j => { let t = ts + j * (t1 - ts) / 60; P(1.5 - 3 * (calc.pow(t, 1 / 3) - calc.pow(ts, 1 / 3)), t) })
  }
  line(..ray(te), stroke: 1.1pt + c.blue)
  line(..ray(te + dte), stroke: 1.1pt + c.blue)
  let t0b = calc.pow(calc.pow(te + dte, 1 / 3) + 0.5, 3)
  for (tt, nm) in ((1.0, [$t_0$]), (t0b, [$t_0 + delta t_0$])) {
    circle(P(0, tt), radius: 0.05, fill: c.blue, stroke: none)
    content((-0.1, tt * sy), anchor: "east", lab(size: 8pt)[#nm])
  }
  for tt in (te, te + dte) { circle(P(1.5, tt), radius: 0.05, fill: c.blue, stroke: none) }
  line(P(1.62, te), P(1.68, te), stroke: 0.5pt + c.ink)
  line(P(1.62, te + dte), P(1.68, te + dte), stroke: 0.5pt + c.ink)
  line(P(1.65, te), P(1.65, te + dte), stroke: 0.5pt + c.ink)
  content(P(1.7, te + dte / 2), anchor: "west", lab(size: 8pt)[$delta t_"e"$])
  content(P(1.47, te - 0.01), anchor: "north-east", lab(size: 8pt)[$t_"e"$])
  line(P(0.22, 1.0), P(0.28, 1.0), stroke: 0.5pt + c.ink)
  line(P(0.22, t0b), P(0.28, t0b), stroke: 0.5pt + c.ink)
  line(P(0.25, 1.0), P(0.25, t0b), stroke: 0.5pt + c.ink)
  content(P(0.3, (1.0 + t0b) / 2), anchor: "west", lab(size: 8pt)[$delta t_0$])
  content(P(0.75, 0.66), anchor: "south-west", lab(size: 8pt, fill: c.blue)[光の波の山])
})

#opener(no: 8, title: [一様等方な宇宙], subtitle: [どこから見ても同じ宇宙の計量])

#goals(time: [70〜90分],
  [宇宙が一様で等方だという仮定から、空間全体が1~つの因子$a(t)$でのび縮みする計量（#strong[FLRW計量]）を組み立て、空間の曲がり方が3~種類に限られることを説明できる],
  [#strong[共動座標]と#strong[宇宙のスケール因子]を使って、銀河のあいだの距離と、その距離が変わる速さを求められる],
  [光の波長が$a$に比例してのびること（#strong[宇宙論的赤方偏移]）を光の世界線から導き、赤方偏移から、光が出たときの宇宙の大きさを求められる],
)

#prereq[#box[第1節]（完全流体）、#box[第48巻]#sym.wj;#box[第3・4・8節]（時空の計量、時空の測地線方程式、ヌル測地線）、#box[第47巻]#sym.wj;#box[第3・4・7節]（面に沿った円の周、クリストッフェル記号、ガウス曲率）、#box[第16巻]#sym.wj;#box[第5節]（スケール因子）、#box[第29巻]#sym.wj;#box[第7節]（赤方偏移）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここからはアインシュタイン方程式を宇宙全体に当てはめます。まず、個々の星や銀河の位置を指定せずに、宇宙の物質の分布をどう表せばよいかを考えます。

星や銀河の規模では、物質の分布には大きな偏りがあります。数億光年を超える規模でならすと、場所を変えても分布はほぼ同じで、見る方向による違いもほとんどありません。この2つの性質をそれぞれ一様性、等方性といいます。

一様性と等方性を仮定すると、宇宙が膨張したり収縮したりする様子を1つの関数$a(t)$で表せます。この節では、その理由を計量から読み取ります。

#box[第9節]では物質の密度や圧力から$a(t)$の変わり方を求めます。

#recall(src: [#box[第1節]、#box[第48巻]#sym.wj;#box[第3・4・8節]、#box[第47巻]#sym.wj;#box[第3・4・7節]、#box[第16巻]#sym.wj;#box[第5節]、#box[第29巻]#sym.wj;#box[第7節]])[
  - 完全流体（#box[第1節]）：静止系でエネルギーの密度$rho$、圧力$p$をもち、粘性も熱の流れもない流体です。流体と一緒に動く観測者の4#sym.wj;元速度を$u^mu$とすると、$T^(mu nu) = (rho + p) u^mu u^nu + p g^(mu nu)$でした。
  - 時空の計量（#box[第48巻]#sym.wj;#box[第3節]）：不変間隔$upright(d) s^2 = g_(mu nu) dif x^mu dif x^nu$を決める対称なテンソルで、成分の符号は$(-, +, +, +)$です。時計を持って動く物体の固有時は$upright(d) tau = sqrt(-upright(d) s^2)$、光の世界線では$upright(d) s^2 = 0$です。
  - 測地線（#box[第48巻]#sym.wj;#box[第4・8節]、#box[第47巻]#sym.wj;#box[第4節]）：自由落下する物体の世界線は
    $ (dif^2 x^mu) / (dif tau^2) + Gamma^mu_(alpha beta) (dif x^alpha) / (dif tau) (dif x^beta) / (dif tau) = 0, quad Gamma^mu_(alpha beta) = 1 / 2 g^(mu nu) (partial_alpha g_(nu beta) + partial_beta g_(nu alpha) - partial_nu g_(alpha beta)) $
    を満たします。光の世界線は、$tau$の代わりにアフィンパラメーターを使った同じ形の式と$upright(d) s^2 = 0$を満たすヌル測地線です。
  - 面の曲がり（#box[第47巻]#sym.wj;#box[第3・7節]）：半径$R$の球面の上で、面に沿って測った半径$rho$の円の周は$C = 2 pi R sin(rho slash R)$で、平面の$2 pi rho$より短くなりました。2~次元の面のガウス曲率$K = R_(1 2 1 2) slash g$（$g = g_(1 1) g_(2 2) - g_(1 2)^2$）は、球面で$1 slash R^2$、平面で0、上半平面の計量$(dif x^2 + dif y^2) slash y^2$で$-1$でした。リーマン曲率テンソルは$R^i""_(j k l) = partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j)$です。
  - スケール因子（#box[第16巻]#sym.wj;#box[第5節]）：直交曲線座標$u_i$を少し変えたとき、点が動く距離は$h_i dif u_i$でした。球座標では$(h_r, h_theta, h_phi) = (1, r, r sin theta)$なので
    $ dif l^2 = upright(d) r^2 + r^2 (dif theta^2 + sin^2 theta dif phi^2) $
    です。
  - 赤方偏移（#box[第29巻]#sym.wj;#box[第7節]）：遠ざかる光源の光は、波長が長い側へずれます。遅い光源（$beta << 1$）では、振動数がおよそ$beta$の割合だけ変わります。
]

#part[一様で等方な空間]

#step(1, [宇宙の時刻と、物質につけたラベル])[
  銀河の1~つひとつの動きはならして、宇宙の物質を、なめらかに広がった完全流体とみなします。各点で、そこの物質と一緒に動く観測者を考え、その観測者の固有時を、その場所の時刻$t$とします。

  宇宙が一様なら、どの観測者も同じ歴史をたどるので、たとえば物質の密度が同じ値になったときを同じ時刻と決めれば、離れた観測者どうしの時計をそろえられます。

  さらに、観測者の1~人ひとりに、時間がたっても変わらない3~つの数（ラベル）$x^i$をつけて、空間の座標にします。この節でも$c = 1$とします。

  観測者は$x^i$が一定の世界線を進み、その固有時が$t$なので、その世界線の上で$upright(d) s^2 = -upright(d) t^2$、つまり$g_(0 0) = -1$です。

  また、$dif t dif x^i$の項の係数$g_(0 i)$は、空間の中の1~つの向きを決めてしまうので、等方なら0です。したがって
  $ dif s^2 = -upright(d) t^2 + g_(i j) (t, bold(x)) dif x^i dif x^j $
  です。
]

#step(2, [空間は、1~つの因子でのび縮みする])[
  時刻$t$に、となりあう2~人の観測者のあいだの距離は$dif l = sqrt(g_(i j) dif x^i dif x^j)$です（時刻をそろえて測った長さ）。

  この距離を、時刻$t_1$と$t_2$でくらべます。比が向きによって違えば、その観測者には特別な向きがあることになり、等方でなくなります。

  比が場所によって違えば、一様でなくなります。したがって比は、どの2~人でも同じで、$t_1$と$t_2$だけで決まります。

  そこで、時間によらない空間の計量$gamma_(i j) (bold(x))$と、時間だけの関数$a(t)$を使って
  $ g_(i j) (t, bold(x)) = a(t)^2 gamma_(i j) (bold(x)) $
  と書けます。$a(t)$は、ラベル$x^i$の差を、その時刻の長さに直す因子です。#box[第16巻]のスケール因子$h_i$が座標の差を長さに直したのと同じ役割を、空間全体に共通の1~つの数がもちます。
]

#step(3, [どこでも同じ曲がり方の面])[
  $gamma_(i j)$が決める空間も一様で等方で、どこでも、どの向きでも同じ曲がり方をしていなければなりません。

  まず2~次元の面で考えます。1#sym.wj;点Oから面に沿って測った距離を$chi$、Oのまわりの角を$phi$として
  $ dif l^2 = upright(d) chi^2 + S(chi)^2 dif phi^2 $
  の形の計量を考えます（Oのまわりで等方なので、係数は$chi$だけによります）。半径$chi$の円の周の長さは$2 pi S(chi)$です。

  0でないクリストッフェル記号は$Gamma^chi_(phi phi) = -S S'$、$Gamma^phi_(chi phi) = Gamma^phi_(phi chi) = S' slash S$です（$S' = upright(d) S slash upright(d) chi$）。リーマン曲率テンソルで$i = k = chi$、$j = l = phi$とおくと、$Gamma^chi_(chi phi) = Gamma^chi_(chi chi) = 0$なので第2・3~項は0で
  $ R^chi""_(phi chi phi) = partial_chi Gamma^chi_(phi phi) - Gamma^chi_(phi phi) Gamma^phi_(chi phi) = -(S'^2 + S S'') + S'^2 = -S S'' $
  です。$g_(chi chi) = 1$、$g = S^2$なので、ガウス曲率は$K = -S S'' slash S^2 = -S'' slash S$です。$K$がどこでも同じ値$k$になるのは$S'' = -k S$のときで、Oの近くで平面と同じ（$S approx chi$）になる解は、$k = 1$、$0$、#h(1.2pt)$-1$について
  $ S(chi) = sin chi, quad chi, quad sinh chi $
  です。$k = 1$は半径1の球面、$k = 0$は平面、$k = -1$は上半平面と同じ曲がりの面です。$K$がほかの値の場合は、距離の単位を取りかえれば、この3~つのどれかになります。
]

#step(4, [3~次元の、どこでも同じ曲がり方の空間])[
  3~次元でも同じように考えます。1#sym.wj;点Oからの距離を$chi$とし、向きを球座標の角$theta$、$phi$で表して
  $ dif l^2 = upright(d) chi^2 + S(chi)^2 dif Omega^2, quad dif Omega^2 = upright(d) theta^2 + sin^2 theta dif phi^2 $
  を考えます。半径$chi$の球面の面積は$4 pi S(chi)^2$です。Oを通る平面（たとえば$theta = pi slash 2$の面）の上では、計量はステップ3の形$dif chi^2 + S^2 dif phi^2$になるので、曲がりはどの向きの平面でも$-S'' slash S$です。

  どこでも、どの向きでも同じ曲がり方をする3~次元の空間は、ステップ3と同じ$S = sin chi$、$chi$、$sinh chi$の3~つ（$k = 1$、$0$、#h(1.2pt)$-1$）に限られます（この巻では導きません。深追い注意）。

  $k = 0$は、#box[第16巻]の球座標で書いた、ふつうの平らな空間です。
]

#definition(title: [定義　FLRW計量])[
  一様で等方な宇宙の時空の計量
  $ dif s^2 = -upright(d) t^2 + a(t)^2 (dif chi^2 + S_k (chi)^2 dif Omega^2) $
  を、#strong[FLRW計量]（Friedmann--Lemaître--Robertson--Walker metric）と呼びます。

  $S_k (chi)$は、$k = 1$で$sin chi$、$k = 0$で$chi$、$k = -1$で$sinh chi$です。時間の関数$a(t)$を#strong[宇宙のスケール因子]（scale factor）、物質と一緒に動く観測者につけた座標$(chi, theta, phi)$を#strong[共動座標]（comoving coordinates）と呼びます。
]

#readeq[
  - #strong[意味]：時刻$t$の空間は、$gamma_(i j)$の空間を$a(t)$~倍に引きのばしたものです。$a$が増えると、共動座標が一定の2#sym.wj;点のあいだの距離が、どれも同じ割合で長くなります。
  - #strong[曲がり]：共動座標の半径$chi$の円の周は$2 pi a S_k (chi)$で、平らな空間の$2 pi a chi$と、$k$の符号によって大小がちがいます（図8.1）。$k = 1$では、Oを通る平面のガウス曲率が$1 slash a^2$で、$a$は空間の曲がりの半径です。$chi$は$0$から$pi$までで、空間は閉じていて体積は有限です（確認問題8.1(3)）。$k = 0$、#h(1.2pt)$-1$では、$chi$をいくらでも大きくとれます。
  - #strong[単位]：SIでは$dif s^2 = -c^2 dif t^2 + a^2 (dots.c)$で、$chi$は単位のない数、$a$は長さです。$k = 0$では、$chi$を$b chi$、$a$を$a slash b$に取りかえても計量は変わらないので、$a$の値そのものには意味がなく、2~つの時刻の比$a(t_2) slash a(t_1)$だけが意味をもちます。
]

#zu("8.1", fig81, [共動座標の半径$chi$の円の周の長さ$C$と、平らな空間の$2 pi a chi$の比$S_k (chi) slash chi$。$k = 1$（青）では1より小さく、$k = 0$（緑）では1、$k = -1$（橙）では1より大きい。中に住む人は、円の周を測って$k$を決められる。])

#stuck[
  #qa(
    [$k = 1$の空間は、どんな空間ですか。],
    [4~次元の平らな空間の中の、半径$a$の球面（3~次元）です。$x_1 = a cos chi$とし、$(x_2, x_3, x_4)$を、長さ$a sin chi$で向きが$(theta, phi)$のベクトルとすると、$x_1^2 + dots.c + x_4^2 = a^2$で、$dif x_1^2 + dots.c + dif x_4^2 = a^2 (dif chi^2 + sin^2 chi dif Omega^2)$です。2~次元の球面の次元を1~つ上げたもので、中に住む人は、外の4~次元を使わずに、円の周や球面の面積で曲がりを測れます（#box[第47巻]#sym.wj;#box[第3節]）。],
  )
]

#part[共動座標と距離]

#step(5, [共動する観測者は、自由落下している])[
  共動座標が一定の観測者の世界線（$x^i$が一定、$t = tau$）が、測地線かどうかを確かめます。4#sym.wj;元速度は$u^mu = (1, 0, 0, 0)$なので、測地線方程式は$Gamma^mu_(0 0) = 0$なら満たされます。

  FLRW計量では$g_(0 i) = 0$、$g_(0 0) = -1$（一定）なので
  $ Gamma^i_(0 0) = 1 / 2 g^(i j) (2 partial_0 g_(j 0) - partial_j g_(0 0)) = 0, quad Gamma^0_(0 0) = 1 / 2 g^(0 0) partial_0 g_(0 0) = 0 $
  です。共動する観測者（ならした物質）は、力を受けずに自由落下しています。時刻$t$は、そのような観測者の時計の時刻です。
]

#step(6, [銀河のあいだの距離と、その変わる速さ])[
  原点$chi = 0$に自分の銀河を置き、共動座標$(chi, theta, phi)$の銀河までの距離を、時刻をそろえて測ります。$theta$、$phi$が一定の線にそって、計量から$dif l = a(t) dif chi$なので
  $ D(t) = integral_0^chi a(t) dif chi' = a(t) chi $
  です。共動座標$chi$は変わらないので、時間で微分すると
  $ (dif D) / (dif t) = dot(a) chi = dot(a) / a D $
  です。膨張率$H = dot(a) slash a$を使うと$dot(D) = H D$で、遠ざかる速さは距離に比例します。宇宙は一様なので、ほかの銀河から見ても同じことが成り立ちます（図8.2、確認問題8.2(1)）。
]

#zu("8.2", fig82, [共動座標の格子と銀河（点）。時刻$t_1$から$t_2$までに$a$が1.5~倍になると、格子ごと引きのばされ、銀河の共動座標は変わらない。銀河A（赤）から見ると、どの銀河も距離に比例する速さで遠ざかる（矢印）。どの銀河をAに選んでも、同じように見える。])

#readeq[
  - #strong[意味]：$dot(D)$は、銀河が空間の中を動く速さではなく、時刻をそろえて測った距離がのびる速さです。共動座標が一定の銀河は、それぞれの場所で自由落下していて、まわりの物質に対しては止まっています。
  - #strong[光より速い]：$D > 1 slash H$の銀河では$dot(D) > 1$で、光より速く遠ざかります。特殊相対論の、光より速く動けないという決まりは、同じ場所ですれちがうものどうしの速さ（その場所で自由落下する、狭い範囲の系で測る速さ。#box[第48巻]#sym.wj;#box[第1節]）についてのものです。遠く離れた2#sym.wj;点の距離が変わる速さ$dot(D)$は、それには当たりません。
  - #strong[単位]：$H$の単位は$"s"^(-1)$で、SIでは遠ざかる速さが光の速さになる距離は$c slash H$です。
]

#example("read-11",split:false,title: [光より速く遠ざかる距離])[
  ある時刻の膨張率を$H = 2.2 times 10^(-18) space "s"^(-1)$とします（今の宇宙の値に近い大きさです）。遠ざかる速さ$H D$が光の速さになる距離は
  $ D = c / H = (3.0 times 10^8) / (2.2 times 10^(-18)) "m" approx 1.4 times 10^26 "m" $
  で、1光年$= 9.46 times 10^15$~mを使うと、約140#sym.wj;億光年です。これより遠い銀河は、光より速く遠ざかっています。

  一方、$D = 1.0 times 10^24$~m（約1#sym.wj;億光年）の銀河が遠ざかる速さは$H D = 2.2 times 10^6$~#box[m/s]で、光の速さの0.73%です。
]

#misread[
  「宇宙が膨張すると、原子や太陽系や銀河も同じ割合で大きくなる」は誤りです。FLRW計量は、物質を大きな規模でならしたときの時空です。

  原子は電気の力で、太陽系や銀河は自分自身の重力で結びついていて、その中の距離は$a(t)$と一緒にはのびません。

  共動座標が一定なのは、ならした物質、つまり重力で結びついていない、遠く離れた銀河どうしです。
]

#part[光の波長がのびる]

#step(7, [光の世界線])[
  共動座標$chi_"e"$の銀河が出した光が、原点の私たちに届くまでを考えます。光は動径の向きにまっすぐ進みます（Oのまわりで等方なので、横にそれる理由がありません）。

  $dif theta = upright(d) phi = 0$で、光の世界線では$dif s^2 = 0$なので
  $ -upright(d) t^2 + a(t)^2 dif chi^2 = 0, quad dif chi = -(dif t) / a(t) $
  です（近づく向きなので負の符号）。時刻$t_"e"$に出て$t_0$に届くとすると
  $ chi_"e" = integral_(t_"e")^(t_0) (dif t) / a(t) $
  です。
]

#step(8, [波の山と山の間隔])[
  光の波の1~つの山が時刻$t_"e"$に出て$t_0$に届き、次の山が$t_"e" + delta t_"e"$に出て$t_0 + delta t_0$に届くとします。銀河の共動座標$chi_"e"$は変わらないので、ステップ7の式から
  $ integral_(t_"e")^(t_0) (dif t) / a(t) = integral_(t_"e" + delta t_"e")^(t_0 + delta t_0) (dif t) / a(t) $
  です。左右の積分で重なる区間を消すと、放出時の短い区間と受信時の短い区間だけが残ります。

  光の周期は宇宙の膨張にかかる時間に比べてごく短いので、2つの区間で$a$をそれぞれ$a(t_"e")$、$a(t_0)$とみなすと
  $ (delta t_0) / a(t_0) - (delta t_"e") / a(t_"e") = 0, quad (delta t_0) / (delta t_"e") = a(t_0) / a(t_"e") $
  です。図8.3の$delta t_"e"$は銀河で測った周期、$delta t_0$は私たちが測った周期です。どちらの場所でも波長は光速と周期の積です。したがって波長の比も$lambda_0 slash lambda_"e"=a(t_0) slash a(t_"e")$となります。
]

#zu("8.3", fig83, [$a$が$t^(2 slash 3)$に比例する宇宙で、共動座標$chi_"e"$の銀河が出した光の波の2~つの山（青）。光が届くまでに$a$が4~倍になると、山の間隔（周期）もおよそ4~倍になる（図では$delta t_"e"$を大きく描いた）。])

#definition(title: [定義　宇宙論的赤方偏移])[
  宇宙が膨張して、光の波長が出てから届くまでにのびることを、#strong[宇宙論的赤方偏移]（cosmological redshift）と呼びます。

  のびの割合を$z = (lambda_0 - lambda_"e") slash lambda_"e"$で表すと
  $ 1 + z = lambda_0 / lambda_"e" = a(t_0) / a(t_"e") $
  です。
]

#readeq[
  - #strong[意味]：$z$は、光が出てから届くまでに、宇宙が何倍に大きくなったかだけで決まります。$z = 1$の光は、銀河のあいだの距離が今の半分だったときに出た光です。
  - #strong[符号]：宇宙が縮んでいれば$a(t_0) < a(t_"e")$で、$z < 0$（波長が短くなる）です。
  - #strong[確かめ]：近くの銀河（距離$D$）では、光が届くまでの時間は$D$（$c = 1$）なので、$a(t_"e") approx a(t_0) - dot(a)(t_0) D$です。$a(t_0) slash a(t_"e") approx 1 + H D$から$z approx H D$で、遠ざかる速さ$beta = H D$（ステップ6）のドップラー効果の、遅いときの形（#box[第29巻]#sym.wj;#box[第7節]）と一致します。
]

#example("read-12",split:false,title: [遠くの銀河の光])[
  水素原子が出す、波長656.3~nmの赤い光が、ある銀河から波長1969~nmで届きました。
  $ 1 + z = 1969 / 656.3 = 3.00, quad z = 2.00 $
  です。光が出たとき、宇宙のスケール因子は今の$1 slash 3$で、銀河のあいだの距離はどれも今の$1 slash 3$でした。目に見える赤い光が、赤外線になって届いています。
]

#summary[FLRW計量の空間の曲がり方は、$k = 1, 0, -1$の3~種類です。\ 銀河のあいだの距離も光の波長も$a$に比例してのび、$1 + z = a(t_0) slash a(t_"e")$です。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  空間の形を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2~次元の計量$dif chi^2 + S(chi)^2 dif phi^2$のクリストッフェル記号から、ガウス曲率$-S'' slash S$を導き、それがどこでも$k$になる$S$（Oの近くで$S approx chi$）を求めなさい。],
    [(2)　$r = S_k (chi)$とおき、空間の計量を$a^2 (dif r^2 slash (1 - k r^2) + r^2 dif Omega^2)$の形に書きなさい。],
    [(3)　$k = 1$の空間全体の体積を、$a$で表しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  距離と、遠ざかる速さを調べます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点から同じ向きの共動座標$chi_"B" < chi_"C"$にある2~つの銀河B、Cのあいだの距離を求め、それが変わる速さが（膨張率）$times$（距離）になることを示しなさい。],
    [(2)　$a(t) = a_0 (t slash t_0)^(2 slash 3)$のとき、膨張率$H$を$t$で表し、時刻$t_0$に遠ざかる速さが光の速さになる距離を$t_0$で表しなさい。],
    [(3)　$k = 1$の空間で$a = 1.0 times 10^27$~mとします。原点からの距離$D = 5.0 times 10^26$~mの点を集めた球面の面積を求め、平らな空間の$4 pi D^2$とくらべなさい（$sin 0.50 = 0.479$）。],
  )
]

#exercise("s8.3", [8.3])[
  赤方偏移を使います（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　光の世界線の式から、$1 + z = a(t_0) slash a(t_"e")$を導きなさい。],
    [(2)　水素原子が出す波長121.6~nmの紫外線が、ある銀河から486.4~nmで届きました。$z$と、光が出たときのスケール因子は今の何倍かを求めなさい。],
    [(3)　$a(t) = a_0 (t slash t_0)^(2 slash 3)$とします。（2）の光が出た時刻$t_"e"$を$t_0$で表し、その銀河の今の距離$a_0 chi_"e"$を求めなさい。],
  )
]

#deepdive[
  FLRWの名は、アインシュタイン方程式からこの形の解を求めたフリードマン（1922~年）とルメートル（1927~年）、一様等方な時空の計量がこの形に限られることを示したロバートソンとウォーカー（1935~年ごろ）にちなみます。

  この節の3~つの空間は、曲がり方を変えずに、つながり方だけを変えることもできます（たとえば、平らでも、箱の向かい合う面をつないだ有限の空間）。

  宇宙が大きな規模で等方であることのいちばん強い手がかりは、どの向きからもほぼ同じ温度で届く電波で、#box[第58巻]#sym.wj;#box[第10節]「宇宙背景放射」で扱います。

  銀河の距離と赤方偏移の関係を観測とくらべるのは、#box[第58巻]#sym.wj;#box[第9節]「膨張する宇宙」です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([一様・等方の仮定からFLRW計量を組み立て、空間の曲がり方が3~種類であることを説明できる], [ステップ1〜4、定義（FLRW計量）、式を読む（定義のあと）、図8.1、手が止まりやすいところ、確認問題8.1・8.2(3)]),
  ([共動座標で、銀河のあいだの距離と、遠ざかる速さを求められる], [ステップ5・6、図8.2、式を読む（ステップ6のあと）、#study-ref("read-11")[解説例「光より速く遠ざかる距離」]、よくある誤解、確認問題8.2(1)(2)]),
  ([宇宙論的赤方偏移を導き、光が出たときの宇宙の大きさを求められる], [ステップ7・8、図8.3、定義（宇宙論的赤方偏移）、式を読む（定義のあと）、#study-ref("read-12")[解説例「遠くの銀河の光」]、確認問題8.3]),
)

#nextsec([第9節　フリードマン方程式])[
  FLRW計量をアインシュタイン方程式に入れると、スケール因子$a(t)$の変わり方を決める式が出ます。宇宙の中の物質や光の密度が、膨張の速さと、その変わり方を決めます。
]
]
