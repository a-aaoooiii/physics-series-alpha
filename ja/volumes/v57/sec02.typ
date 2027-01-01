#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：ブライト-ウィグナーの分布 f(E) = (Γ/2π)/((E − M)² + Γ²/4)。横は (E − M)/Γ、縦は f（1/Γ を単位）。縦軸は、目盛りの札が曲線と重ならないよう左の端に置く。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 4.2
  let f(u) = 1 / (2 * calc.pi) / (u * u + 0.25)
  let st = (paint: c.sub, thickness: 0.5pt)
  let x0 = -3.3 * sx
  line((x0, 0), (3.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, 0), (x0, 0.78 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.45 * sx, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$(E - M) slash Gamma$])
  content((x0 - 0.3, 0.78 * sy + 0.05), anchor: "south-west", lab(size: 7pt, fill: c.sub)[$f(E)$（$1 slash Gamma$を単位）])
  for u in (-3, -2, -1, 0, 1, 2, 3) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    content((u * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#u])
  }
  for v in (0.2, 0.4, 0.6) {
    line((x0 - 0.05, v * sy), (x0 + 0.05, v * sy), stroke: st)
    content((x0 - 0.1, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  let pts = range(0, 241).map(i => { let u = -3.2 + 6.4 * i / 240; (u * sx, f(u) * sy) })
  line(..pts, stroke: 1.0pt + c.blue)
  let hm = f(0) / 2
  line((-0.5 * sx, hm * sy), (0.5 * sx, hm * sy), stroke: (paint: c.orange, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((0.7 * sx, hm * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[半分の高さでの幅が$Gamma$])
  line((0, f(0) * sy), (0.9 * sx, f(0) * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((0.95 * sx, f(0) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[山の高さ$2 slash (pi Gamma) approx 0.64 slash Gamma$])
})

// 図2.2：ミュー粒子の対の不変質量の分布（模式図）。Z の山（M = 91.19~GeV、Γ = 2.50~GeV）と、なだらかな背景。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.22
  let sy = 0.025
  let MZ = 91.19
  let G = 2.50
  let bg(m) = 12 * (70 / m) * (70 / m)
  let n(m) = 85 * (G * G / 4) / ((m - MZ) * (m - MZ) + G * G / 4) + bg(m)
  let X(m) = (m - 70) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(111.5), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 100 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(111.5) + 0.05, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$M$（GeV）])
  content((0, 100 * sy + 0.05), anchor: "south", lab(size: 7pt, fill: c.sub)[対の数（模式）])
  for m in (70, 80, 90, 100, 110) {
    line((X(m), -0.05), (X(m), 0.05), stroke: st)
    content((X(m), -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#m])
  }
  for k in range(40) {
    let m = 70 + k + 0.5
    rect((X(m - 0.5) + 0.01, 0), (X(m + 0.5) - 0.01, n(m) * sy), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.4pt))
  }
  let pts = range(0, 161).map(i => { let m = 70 + 40 * i / 160; (X(m), bg(m) * sy) })
  line(..pts, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  content((X(100.5), 16 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[背景（Z を通らない対）])
  content((X(93.5), 75 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[Z の山：位置が$M_"Z"$、幅が$Gamma_"Z"$])
})

#opener(no: 2, title: [崩壊と寿命], subtitle: [崩れる速さを幅で表し、短い寿命の粒子を、質量の山で見つける])

#goals(time: [80〜100分],
  [寿命と#strong[崩壊幅] $Gamma = 1 slash tau$の関係と、部分幅・#strong[分岐比]を使って、崩れる速さと行き先の割合を計算できる],
  [指数関数で崩れる状態のエネルギーの分布がブライト-ウィグナーの形になることを導き、山の幅から寿命を読める],
  [崩れたあとの粒子の不変質量から、もとの粒子の質量を求め、2~つに崩れるときの運動量と、崩れるまでに進む距離を計算できる],
)

#prereq[#box[第44巻第2・10節]（フェルミの黄金律、寿命、共鳴の幅と寿命の関係）、#box[第56巻第6節]（崩壊の法則、半減期）、#box[第10巻第5節]（フーリエ変換）、#box[第30巻第2〜4節]（4#sym.wj;元速度、エネルギー運動量関係、不変質量）、#box[第1節]（自然単位系）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]の粒子のほとんどは不安定で、軽い粒子に崩れます。寿命は、中性子の約880~秒から、Zボソンの$10^(-25)$秒ほどまで、30~けた近くにわたります。

Zボソンの寿命のあいだには、光の速さでも陽子の大きさの10#sym.wj;分の1ほどしか進めないので、時計で測ることはできません。

そのかわりに、寿命の短い粒子は「質量がぼやけている」という形で、寿命を教えてくれます。この節では、崩れる速さを幅というエネルギーで表し、崩れたあとの粒子から、もとの粒子の質量と寿命を読み取る方法を学びます。

#recall(src: [#box[第44巻第2・10節]、#box[第56巻第6節]、#box[第10巻第5節]、#box[第30巻第2〜4節]])[
  - フェルミの黄金律と寿命（#box[第44巻第2節]）：連続的に並んだ状態へ移る速さは、自然単位系で$Gamma = 2 pi abs(V_(f i))^2 rho(E)$です（SIでは$2 pi slash ℏ$）。もとの状態に残る確率は$ee^(-Gamma t)$で、$tau = 1 slash Gamma$を寿命と呼びます。
  - 共鳴の幅と寿命の関係（#box[第44巻第10節]）：共鳴散乱の断面積は、共鳴のエネルギーのまわりの幅$Gamma$の範囲で大きくなり（ブライト-ウィグナーの式）、粒子が標的のそばにとどまる平均の時間は$tau = ℏ slash Gamma$です。
  - 崩壊の法則（#box[第56巻第6節]）：残っている数は$N = N_0 ee^(-t slash tau)$で、半減期は$T_(1 slash 2) = tau ln 2$です。崩れるまでの時間の平均は$tau$です。
  - フーリエ変換（#box[第10巻第5節]）：$tilde(f)(k) = integral f(x) ee^(-ii k x) dif x$、$f(x) = integral tilde(f)(k) ee^(ii k x) dif k slash (2 pi)$です。関数が狭いほど、変換は広がります。
  - 4#sym.wj;元速度とエネルギー運動量関係（#box[第30巻第2・3節]）：質量$m$の粒子の4#sym.wj;元速度は$U^mu = upright(d) x^mu slash upright(d) tau = gamma (1, bold(v))$（$tau$は粒子の固有時）で、4#sym.wj;元運動量は$p^mu = m U^mu = (E, bold(p))$、$E = gamma m$、$bold(p) = gamma m bold(v)$、$E^2 = p^2 + m^2$です。
  - 不変質量（#box[第30巻第4節]）：粒子の集まりの$M = sqrt(E_"全"^2 - bold(P)^2)$は、どの慣性系で計算しても同じで、4#sym.wj;元運動量の保存から、反応の前後で変わりません。
]

#part[崩壊幅と分岐比]

#step(1, [崩れる速さを、エネルギーで表す])[
  自然単位系（$ℏ = 1$）では、時間の逆数はエネルギーの単位をもちます。そこで、寿命$tau$の粒子について
  $ Gamma = 1 / tau quad (upright("SI では ") Gamma = ℏ / tau) $
  を、エネルギーの単位で表した崩れる速さと考えます。たとえば、ミュー粒子（$tau = 2.197 times 10^(-6)$~s）とZボソン（$Gamma = 2.495$~GeV）では
  $ Gamma_mu &= (6.582 times 10^(-16) "eV·s") / (2.197 times 10^(-6) "s") approx 3.0 times 10^(-10) "eV" \
  tau_"Z" &= (6.582 times 10^(-25) "GeV·s") / (2.495 "GeV") approx 2.6 times 10^(-25) "s" $
  です。$Gamma$が大きいほど、速く崩れます。
]

#step(2, [行き先がいくつもあるとき])[
  粒子が、いくつかの行き先（崩れたあとの粒子の組）$i$に、それぞれ速さ$Gamma_i$で崩れるとします。

  短い時間$dif t$に$i$へ崩れる数は$Gamma_i N dif t$なので、残っている数$N$は
  $ (dif N) / (dif t) = -(sum_i Gamma_i) N, quad N = N_0 ee^(-Gamma t), quad Gamma = sum_i Gamma_i $
  で減ります。寿命は、全体の速さ$Gamma$で決まる$1 slash Gamma$です。$i$へ崩れる数を、すべての時間について足すと
  $ integral_0^infinity Gamma_i N_0 ee^(-Gamma t) dif t = N_0 Gamma_i / Gamma $
  なので、崩れたもののうち$i$へ行く割合は$Gamma_i slash Gamma$です。
]

#definition(title: [定義　崩壊幅と分岐比])[
  寿命$tau$の粒子の崩れる速さを、エネルギーの単位で表した$Gamma = 1 slash tau$（SIでは$ℏ slash tau$）を、#strong[崩壊幅]（decay width）と呼びます。

  行き先$i$ごとの速さ$Gamma_i$を部分幅（partial width）と呼び、$Gamma = sum_i Gamma_i$です。崩れたもののうち行き先$i$へ行く割合
  $ B_i = Gamma_i / Gamma, quad sum_i B_i = 1 $
  を、#strong[分岐比]（branching ratio）と呼びます。
]

#example("read-2",split:false,title: [Zボソンの幅と、ニュートリノの種類の数])[
  Zボソンの崩壊幅$Gamma_"Z" = 2495$~MeVは、行き先ごとに、クォークの対（ハドロンになる）1744~MeV、電荷をもつレプトンの対が1~種類あたり84.0~MeV、測定器に何も残さない行き先（ニュートリノの対）499~MeVに分かれます。電子と陽電子の対への分岐比は
  $ B(upright(Z) -> e^+ e^-) = (84.0 "MeV") / (2495 "MeV") approx 3.4% $
  です。ニュートリノの対1~種類あたりの部分幅は、弱い相互作用の理論（#box[第10節]）で167~MeVと計算されるので、ニュートリノの種類の数は
  $ N_nu = (499 "MeV") / (167 "MeV") approx 3.0 $
  です。質量がZボソンの半分より小さいニュートリノは、3~種類だけです。
]

#part[幅と質量のぼやけ]

#step(3, [崩れる状態のエネルギーの分布])[
  エネルギー$M$の状態が崩れていくとき、その状態の振幅は、時間$t >= 0$で
  $ psi(t) = ee^(-ii M t) ee^(-Gamma t slash 2) $
  と表せます（$t < 0$では、まだ状態がないので0とします）。#h(1.2pt)$abs(psi)^2 = ee^(-Gamma t)$が残る確率です。この振幅を、いろいろなエネルギー$E$の振動$ee^(-ii E t)$の重ね合わせ
  $ psi(t) = integral A(E) ee^(-ii E t) (dif E) / (2 pi), quad A(E) = integral_0^infinity psi(t) ee^(ii E t) dif t $
  に分けます（#box[第10巻第5節]のフーリエ変換で、$x$を$t$に、$k$を$-E$にかえたものです。#box[第10巻第10節]の減衰振動のスペクトルと同じ計算です）。積分すると
  $ A(E) = integral_0^infinity ee^(ii (E - M) t - Gamma t slash 2) dif t = 1 / (Gamma slash 2 - ii (E - M)) $
  なので
  $ abs(A(E))^2 = 1 / ((E - M)^2 + Gamma^2 slash 4) $
  です。崩れる状態は、ただ1~つのエネルギー$M$ではなく、$M$のまわりに広がったエネルギーをもっています。
]

#step(4, [山の幅から寿命を読む])[
  $abs(A)^2$を、全体の積分が1になるようにそろえます。$E - M = (Gamma slash 2) tan theta$とおくと
  $ integral_(-infinity)^infinity (dif E) / ((E - M)^2 + Gamma^2 slash 4) = 2 / Gamma integral_(-pi slash 2)^(pi slash 2) dif theta = (2 pi) / Gamma $
  なので、エネルギーの分布は
  $ f(E) = (Gamma slash (2 pi)) / ((E - M)^2 + Gamma^2 slash 4) $
  です。#box[第44巻第10節]の共鳴散乱の断面積と同じ形なので、これもブライト-ウィグナーの式と呼びます。

  $f$は$E = M$で最大の$2 slash (pi Gamma)$をとり、$(E - M)^2 = Gamma^2 slash 4$、つまり$E = M plus.minus Gamma slash 2$で半分になります（図2.1）。山の半分の高さでの幅が、ちょうど崩壊幅$Gamma$です。

  崩れたあとの粒子から、もとの粒子の質量を1~つずつ求めると、値は$M$のまわりに幅$Gamma$で散らばります。

  その幅を測れば、寿命が$tau = 1 slash Gamma$で求まります。
]

#zu("2.1", fig21, [ブライト-ウィグナーの分布。$E = M$で最大になり、半分の高さでの全体の幅が$Gamma$になる。寿命が短い（$Gamma$が大きい）ほど、山は低く広くなる。])

#readeq[
  - #strong[時間とエネルギーの幅]：寿命$tau$と幅$Gamma$の積は$Gamma tau = 1$（SIでは$ℏ$）です。時間の幅が狭い振動ほど、振動数（エネルギー）の幅が広くなるという、フーリエ変換の性質の表れです。
  - #strong[幅の大きさ]：Δ#super[++]（$Gamma = 117$~MeV）の寿命は約$6 times 10^(-24)$~s、cと$overline(c)$でできたJ/ψ（$Gamma = 92.6$~keV）の寿命は約$7 times 10^(-21)$~sです。
]

#part[不変質量で粒子を見つける]

#step(5, [崩れたあとの粒子の不変質量])[
  質量$M$の粒子が、粒子$1, 2, dots$に崩れたとします。4#sym.wj;元運動量の保存から、崩れたあとの粒子の4#sym.wj;元運動量の和は、もとの粒子の4#sym.wj;元運動量に等しいので、その不変質量の2#sym.wj;乗は
  $ (E_1 + E_2 + dots)^2 - (bold(p)_1 + bold(p)_2 + dots)^2 = M^2 $
  です。この値は、もとの粒子がどんな速さで動いていても、どの慣性系で計算しても同じです。そこで、出てきた粒子のエネルギーと運動量を測り、1~回ごとに不変質量を計算して、その数を数えます。

  もとの粒子を通ってできた組は、$M$のところに幅$Gamma$の山をつくり、もとの粒子を通らずにできた組は、なだらかな背景になります（図2.2）。

  2~つの粒子の質量が無視できる（$E = abs(bold(p))$）ときは、なす角を$theta$として
  $ M^2 = (E_1 + E_2)^2 - (bold(p)_1 + bold(p)_2)^2 = 2 E_1 E_2 (1 - cos theta) $
  です。1974~年に見つかったJ/ψ は、電子と陽電子の対の不変質量の、3.1~GeVのとても狭い山として現れました。
]

#zu("2.2", fig22, [ミュー粒子の対の不変質量の分布（模式図）。Zボソンを通ってできた対は、$M_"Z" = 91.19$~GeVに幅$Gamma_"Z" = 2.50$~GeVの山をつくり、ほかの対は、なだらかな背景になる。])

#step(6, [2~つに崩れるときの運動量と、進む距離])[
  止まった質量$M$の粒子が、質量$m_1$、$m_2$の2~つに崩れるとき、運動量の保存から、2~つの運動量は大きさ$p$が等しく、向きが逆です。

  エネルギーの保存と$E_i^2 = p^2 + m_i^2$から
  $ E_1 + E_2 = M, quad E_1^2 - E_2^2 = m_1^2 - m_2^2 $
  です。2~つめの式を1~つめでわると$E_1 - E_2 = (m_1^2 - m_2^2) slash M$なので
  $ E_1 = (M^2 + m_1^2 - m_2^2) / (2 M), quad p^2 = E_1^2 - m_1^2 = ([M^2 - (m_1 + m_2)^2][M^2 - (m_1 - m_2)^2]) / (4 M^2) $
  です。$p^2$の分子は、$(M^2 + m_1^2 - m_2^2)^2 - (2 M m_1)^2$を2#sym.wj;乗の差として2~回分け、かっこを組みなおしたものです。2~つに崩れると、出てくる粒子のエネルギーは1~つの値に決まります（#box[第56巻第7節]のα崩壊と同じです）。

  動いている粒子の寿命は、粒子の固有時で$tau$です。4#sym.wj;元速度の時間成分から、実験室の時間は$upright(d) t slash upright(d) tau = gamma = E slash m$~倍に延びるので、崩れるまでに進む距離の平均は
  $ L = v gamma tau = p / m tau quad (upright("SI では ") (p c) / (m c^2) c tau) $
  です。
]

#stuck[
  #qa(
    [崩壊幅$Gamma$はエネルギーなのに、なぜ崩れる速さを表すのですか。],
    [自然単位系では$ℏ = 1$なので、1~秒あたりの回数（速さ）に$ℏ$をかけた量と同じものとみなしているからです。SIでは、速さ$1 slash tau$に$ℏ$をかけた$ℏ slash tau$が崩壊幅で、単位はエネルギーです。],
  )
  #qa(
    [崩れたあとの粒子から計算した不変質量が、ちょうど$M$にならず散らばるのはなぜですか。],
    [もとの粒子の質量そのものが、幅$Gamma$で広がっているからです（ステップ3・4）。実験では、測定の誤差による散らばりを差し引いて$Gamma$を求めます。],
  )
]

#misread[
  「寿命が短い粒子ほど、質量がはっきり決まる」は逆です。寿命が短いほど$Gamma = 1 slash tau$が大きく、質量の分布は広がります。

  寿命の長い中性子やミュー粒子の幅は$10^(-9)$~eVより小さく、質量の分布の広がりは測れないほどです。

  逆に、寿命が$10^(-23)$秒ほどの粒子は数十MeVの幅をもち、質量が山として見えるほどぼやけます。
]

#summary[崩壊幅$Gamma = 1 slash tau$は部分幅の和で、分岐比はその割合です。\ 崩れる粒子の質量は幅$Gamma$の山に広がり、不変質量の分布で見つけられます。]

#exercise("E2-0", [山の高さから幅を求める],kind:[例題])[
共鳴の山がブライト-ウィグナーの分布に従います。高さが最大値の5#sym.wj;分の1になる点は、中心の両側にあり、間隔は12~MeVです。全幅と、分岐比が0.25の経路の部分幅を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  崩壊幅と分岐比を計算します（$ℏ = 6.582 times 10^(-22)$~#box[MeV·s]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　部分幅が$Gamma_1 = 3.0$~MeVと$Gamma_2 = 1.0$~MeVの2~つの行き先をもつ粒子の寿命と、それぞれの分岐比を求めなさい。],
    [(2)　ある粒子の寿命は$1.0 times 10^(-10)$~sで、ある行き先への分岐比は64%です。その部分幅をeVで求めなさい。],
    [(3)　タウ粒子が電子と2~つのニュートリノに崩れる速さは、ミュー粒子と同じ形で、質量の5#sym.wj;乗に比例するとします（#box[第56巻第8節]の$Q^5$と同じ）。ミュー粒子の寿命$2.197 times 10^(-6)$~sと、タウ粒子のこの行き先への分岐比17.8%から、タウ粒子の寿命を見積もりなさい（$m_mu = 105.66$~MeV、$m_tau = 1776.9$~MeV）。],
  )
]

#exercise("s2.2", [2.2])[
  ブライト-ウィグナーの分布$f(E) = (Gamma slash (2 pi)) slash ((E - M)^2 + Gamma^2 slash 4)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$t >= 0$の振幅$psi(t) = ee^(-ii M t) ee^(-Gamma t slash 2)$から$A(E)$を求め、#h(1.2pt)$abs(A(E))^2$の山の半分の高さでの幅が$Gamma$であることを示しなさい。],
    [(2)　ρ中間子（$Gamma = 149$~MeV）の寿命を秒で求め、その間に光が進む距離をfmで求めなさい（$ℏ c = 197.3$~#box[MeV·fm]）。],
    [(3)　$E$が$M - Gamma$から$M + Gamma$のあいだにある割合を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  不変質量と2~つに崩れるときの運動量を使います。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　止まった Λ（1115.68~MeV）が陽子（938.27~MeV）と$pi^-$（139.57~MeV）に崩れるとき、陽子の運動量の大きさを求めなさい。],
    [(2)　1.0~GeVずつの2~光子に崩れた$pi^0$（134.98~MeV）で、なす角を求めなさい。],
    [(3)　運動量10~GeVの$pi^+$（139.57~MeV、$c tau = 7.80$~m）が、崩れるまでに進む距離の平均を求めなさい。],
  )
]

#deepdive[
  ブライト-ウィグナーの分布を導くとき、崩壊前の状態に残る確率が時間とともに指数関数的に減ると仮定しました。相対論を使うと、分布は$1 slash ((E^2 - M^2)^2 + M^2 Gamma^2)$に比例します。$E$が$M$に近いところでは、ステップ4と同じ形になります。

  これは、#box[第7節]「粒子の交換と伝搬関数」の伝搬関数に、幅を加えた形です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([崩壊幅・部分幅・分岐比を使って、崩れる速さと割合を計算できる], [ステップ1・2、定義（崩壊幅と分岐比）、#study-ref("read-2")[解説例「Zボソンの幅と、ニュートリノの種類の数」]、確認問題2.1]),
  ([ブライト-ウィグナーの形を導き、山の幅から寿命を読める], [ステップ3・4、図2.1、式を読む、確認問題2.2]),
  ([不変質量と、2~つに崩れるときの運動量・進む距離を計算できる], [ステップ5・6、図2.2、確認問題2.3]),
)

#nextsec([第3節　離散的な対称性])[
  空間の反転・粒子と反粒子の入れかえ・時間の反転という3~つの対称性を調べ、そこから掛け算で決まる量子数が出てくることを学びます。
]
]
