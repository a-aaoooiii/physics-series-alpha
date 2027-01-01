#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) S で見た電子と、角 θ の向きに進む光子。(b) 電子が止まって見える系：光子は前から来るように見え、当たったあとは、どの向きにも反対の向きと同じ割合で出る
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  content((0.2, 1.75), anchor: "south", lab(size: 8.5pt)[S])
  line((-1.9, 0), (2.4, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: 0.12, fill: c.blue, stroke: none)
  arr((0.15, 0), (1.7, 0), color: c.blue, w: 1.3pt)
  content((1.75, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[電子 $beta c$])
  let th = 125deg
  // 光子は、電子に向かって角 θ の向きに進む
  arr((-1.75 * calc.cos(th), -1.75 * calc.sin(th)), (-0.2 * calc.cos(th), -0.2 * calc.sin(th)), color: c.orange, w: 1.3pt)
  content((-1.75 * calc.cos(th) + 0.08, -1.75 * calc.sin(th) + 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[光子 $epsilon$])
  line((0, 0), (1.25 * calc.cos(th), 1.25 * calc.sin(th)), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  arc((0.5, 0), start: 0deg, stop: 125deg, radius: 0.5, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.68 * calc.cos(62deg), 0.68 * calc.sin(62deg)), anchor: "south-west", lab(size: 8.5pt)[$theta$])
  // (b)
  let ox = 6.4
  content((ox + 0.2, 1.75), anchor: "south", lab(size: 8.5pt)[電子が止まって見える系])
  arr((ox + 2.3, -0.28), (ox + 0.2, -0.03), color: c.orange, w: 1.6pt)
  content((ox + 2.35, -0.28), anchor: "west", lab(size: 8pt, fill: c.orange)[光子 $epsilon_upright(e)$])
  for d in (25, 70, 115, 160, 205, 250, 295) {
    let t = d * 1deg
    arr((ox + 0.2 * calc.cos(t), 0.2 * calc.sin(t)), (ox + 1.15 * calc.cos(t), 1.15 * calc.sin(t)), color: c.purple, w: 0.8pt, s: 0.4)
  }
  circle((ox, 0), radius: 0.12, fill: c.blue, stroke: none)
  content((ox - 0.1, -1.3), anchor: "north", lab(size: 8pt, fill: c.purple)[出ていく光子（どれもエネルギー $epsilon_upright(e)$）])
})

#solution([5], level: "hatten", title: [弱い光を、速い電子がはね返す], aim: [動いている電子との散乱を、内積の式と、系の乗りかえの2通りで扱い、1回ごとの散乱を、向きの平均で、エネルギーの減り方に結びつけること。], fuda: "30-1, 30-4, 30-6, 28-6", back: [第6節のコンプトン散乱と光子の4元運動量の変換、第4節の4元運動量保存、第28巻第6節のトムソン散乱])[
  #plan[
    (1) は、散乱のあとの電子を測らないので、その4元運動量だけを片側に残して内積をとります。

    (2) は、散乱が単純になる、電子が止まって見える系で考えます。光子のエネルギーをその系へ変換し、散乱のあとで S に戻します。電子が失うのは、出ていく光子と、入ってきた光子のエネルギーの差です。回数をかけ、向きについて平均します。
  ]
  #solve[
    #strong[(1)]　#strong[4元運動量保存]　電子の4元運動量を前と後で $P^mu$、$P'^mu$、光子を $k^mu$、$k'^mu$ とし、出ていく光子のエネルギーを $epsilon'$ とします。保存則を $P' = P + k - k'$ と書き、両辺それぞれで自分自身との内積をとります。$P_mu P^mu = P'_mu P'^mu = -m^2 c^2$、$k_mu k^mu = k'_mu k'^mu = 0$ なので、残るのは次の式です。
    $ P_mu k^mu = P_mu k'^mu + k_mu k'^mu $
    電子の進む向きに $x$ 軸をとると、時間成分と $x$ 成分は
    $ P^mu = gamma m c (1, beta), quad k^mu = epsilon / c (1, -1), quad k'^mu = epsilon' / c (1, 1) $
    です（ほかの成分は0）。時間成分の積にマイナスをつけて内積を計算すると
    $ P_mu k^mu = -gamma m epsilon (1 + beta), quad P_mu k'^mu = -gamma m epsilon' (1 - beta), quad k_mu k'^mu = -(2 epsilon epsilon') / c^2 $
    です。上の式に入れ、$-c^2$ をかけて $epsilon'$ について解きます。
    $ epsilon' = (gamma m c^2 (1 + beta) epsilon) / (gamma m c^2 (1 - beta) + 2 epsilon) $

    #strong[$gamma$ が大きいとき]　$1 + beta approx 2$ です。$1 - beta$ は0に近いので、0とせずに、$(1 - beta)(1 + beta) = 1 \/ gamma^2$ から $1 - beta approx 1 \/ (2 gamma^2)$ とします。
    $ epsilon' approx (2 gamma m c^2 epsilon) / (m c^2 \/ (2 gamma) + 2 epsilon) = (4 gamma^2 epsilon) / (1 + 4 gamma epsilon \/ (m c^2)) $
    最後に、分子と分母に $2 gamma \/ (m c^2)$ をかけました。

    #strong[数値]　$gamma = 5110 \/ 0.511 = 1.0 times 10^4$ です。これを使うと
    $ 4 gamma^2 epsilon = 5.0 times 10^8 "eV", quad (4 gamma epsilon) / (m c^2) = (5.0 times 10^4) / (5.11 times 10^5) = 0.098 $
    です。出ていく光子のエネルギーは次の値です。
    $ epsilon' = (5.0 times 10^8 "eV") / 1.098 = 4.55 times 10^8 "eV" = 455 "MeV" $
    目に見える光に近い 1.25~eV の光子が、電子のエネルギーの約9%をもつガンマ線になります。

    #kotae[$epsilon' = 4 gamma^2 epsilon \/ (1 + 4 gamma epsilon \/ (m c^2))$。数値では 455~MeV。]

    #strong[(2)]　#strong[1回の散乱]　角 $theta$ の向きに進む光子の4元運動量は、時間成分が $epsilon \/ c$、$x$ 成分が $(epsilon \/ c) cos theta$ です。電子が止まって見える系で測ったエネルギーは、時間成分の変換から
    $ epsilon_upright(e) = gamma epsilon (1 - beta cos theta) $
    です。$gamma epsilon$ が $m c^2$ よりずっと小さいので、$epsilon_upright(e)$ も $m c^2$ よりずっと小さく、電子のはね返りは無視できます。散乱のあとも、光子のエネルギーは $epsilon_upright(e)$ です（図1）。

    出ていく光子の $x$ 成分の運動量を $p_x$ とします。S に戻すと、エネルギーは $gamma (epsilon_upright(e) + beta c p_x)$ です。どの向きにも、反対の向きと同じ割合で出るので、$p_x$ の平均は0です。したがって、出ていく光子のエネルギーの平均は次のとおりです。
    $ gamma epsilon_upright(e) = gamma^2 epsilon (1 - beta cos theta) $

    #zu([1], fig1, [左：S で、電子の進む向きと角 $theta$ をなす向きに進む光子。右：電子が止まって見える系。電子が速いと、光子はほとんど正面から来る。出ていく向きは前後で同じ割合なので、運動量の平均は0になる。])

    #strong[1秒あたり]　まず、角 $theta$ の光子だけが数密度 $n$ であるとします。1秒あたりの回数は $sigma_upright(T) c (1 - beta cos theta) n$ で、1回ごとに、エネルギー $epsilon$ の光子が消え、平均 $gamma^2 epsilon (1 - beta cos theta)$ の光子が出ていきます。差は、電子が失ったものです。$s = cos theta$ と書くと、1秒あたりに失うエネルギーは次のとおりです。
    $ sigma_upright(T) c n epsilon [gamma^2 (1 - beta s)^2 - (1 - beta s)] $

    #strong[向きの平均]　光はあらゆる向きから一様に来るので、これを向きで平均します。立体角は $2 pi sin theta dif theta$ に比例するので、$s$ は $-1$ から $1$ までを同じ重みで平均します。$s$ の平均は0、$s^2$ の平均は $1 \/ 3$ なので
    $ (1 - beta s)^2 " の平均" = 1 + beta^2 / 3, quad (1 - beta s) " の平均" = 1 $
    です。$n epsilon$ は、すべての光子について足すとエネルギー密度 $w$ になります。いろいろなエネルギーの光子がまざっていても、入るのは $w$ だけです。$gamma^2 - 1 = gamma^2 beta^2$ を使ってまとめます。
    $ sigma_upright(T) c w [gamma^2 (1 + beta^2 / 3) - 1] = sigma_upright(T) c w (gamma^2 beta^2 + (gamma^2 beta^2) / 3) = 4 / 3 sigma_upright(T) c w gamma^2 beta^2 $

    #kotae[1秒あたり $(4 \/ 3) sigma_upright(T) c w gamma^2 beta^2$。]

    #strong[(3)]　#strong[はじめの減り方]　$beta = 1$、$gamma = 1.0 times 10^4$ とすると、1秒あたりに失うエネルギーは
    $ 4 / 3 times 6.65 times 10^(-29) times 3.0 times 10^8 times 4.2 times 10^(-14) times 10^8 = 1.12 times 10^(-25) "W" $
    です。電子のエネルギーは $E_0 = 5.11 times 10^9 times 1.60 times 10^(-19) = 8.18 times 10^(-10)$~J です。

    #strong[半分になるまで]　失う割合は $gamma^2$、つまりエネルギー $E$ の2乗に比例します。$b$ を定数として $dif E \/ upright(d) t = -b E^2$ と書き、変数分離で解きます。
    $ -(dif E) / E^2 = b dif t quad "より" quad 1 / E - 1 / E_0 = b t $
    $E = E_0 \/ 2$ になるのは $b t = 1 \/ E_0$ のときです。はじめに1秒あたり失うエネルギーは $b E_0^2$ なので
    $ t = 1 / (b E_0) = E_0 / (b E_0^2) = (8.18 times 10^(-10)) / (1.12 times 10^(-25)) = 7.3 times 10^15 "s" $
    で、$3.16 times 10^7$~s で割ると約 $2.3 times 10^8$~年、2.3億年です。$t$ は $E_0$ に反比例するので、エネルギーが10倍（51.1~GeV）なら、10分の1の2300万年です。

    #strong[遠くの銀河から]　$1 \/ E = 1 \/ E_0 + b t$ の $1 \/ E_0$ は正なので、時間 $t$ だけ飛んだあとのエネルギーは、はじめがどんなに高くても $1 \/ (b t)$ より小さくなります。5.11~GeV の電子で $1 \/ b = 5.11 "GeV" times 2.32 times 10^8$~年なので、1000万光年を飛ぶ $t = 1.0 times 10^7$~年では
    $ E < 1 / (b t) = 5.11 "GeV" times (2.32 times 10^8) / (1.0 times 10^7) approx 120 "GeV" $
    です。電子は電荷をもつので、途中の磁場で曲げられると、もっと長い道のりを飛び、もっと失います。

    ただし、(2) の式が使えるのは $gamma epsilon$ が $m c^2$ よりずっと小さいときです。平均の光子では $gamma$ が $8 times 10^8$、電子のエネルギーで $4 times 10^14$~eV よりずっと低い範囲にあたります。この範囲で出た電子なら、120~GeV をこえるエネルギーのまま、1000万光年先からじかに届くとは期待できません。高いエネルギーの電子が見つかれば、出どころは近くにあると考えられます。

    #kotae[約2.3億年。10倍のエネルギーなら、約2300万年。\ (2) の式が使える範囲では、はじめがどんなに高くても、1000万年飛ぶと 120~GeV より低くなる。そのため、とても高いエネルギーの電子は、遠くの銀河からじかには届かない。]
  ]
  #verify(
    unit: [$sigma_upright(T) c w$ は $"m"^2 dot ("m/s") dot ("J/m"^3) = "J/s"$ で、W です。$4 gamma epsilon \/ (m c^2)$ は、エネルギーどうしの比で、単位がありません。],
    limit: [(2) は $beta = 0$ で0になります。止まっている電子は、光子の向きを変えるだけで、平均ではエネルギーを失いません。(1) は、$gamma epsilon$ が $m c^2$ よりずっと大きいとき $epsilon' -> gamma m c^2$ で、電子のエネルギーをほとんど全部もらいます。もとの電子より多くはもらえません。],
    number: [(1) を、電子が止まって見える系を通って確かめます。光子は $2 gamma epsilon = 25$~keV に見え、真後ろにはね返ると $25 \/ (1 + 2 times 25 \/ 511) = 22.8$~keV です。S に戻すと $2 gamma$ 倍の 455~MeV で、合っています。],
  )
  #pitfall[
    #slip([(1) で、電子が止まって見える系の散乱では、光子のエネルギーは変わらないとする], [25~keV は 511~keV の約5%で、電子のはね返りで答えが約1割変わります。], [$4 gamma^2 epsilon = 500$~MeV になります。$epsilon$ を大きくしていくと、電子のエネルギーをこえてしまうことで気づけます。])
    #slip([(2) で、入ってきた光子のエネルギーを引き忘れる], [電子が失うのは、出ていく光子と入ってきた光子のエネルギーの差です。], [$sigma_upright(T) c w gamma^2 (1 + beta^2 \/ 3)$ になります。$gamma$ が大きいとほとんど同じ値なので、(3) の数値では気づけません。$beta = 0$ で0にならないことで気づけます。])
    #slip([(2) で、当たる回数の $1 - beta cos theta$ を忘れる], [正面から来る光子は、うしろから来る光子より、当たる回数が多く、もらうエネルギーも大きいのです。], [失うエネルギーが $sigma_upright(T) c w gamma^2 beta^2$ と、正しい値の $3 \/ 4$ になり、半分になる時間が3.1億年にのびます。どちらの答えも $beta = 0$ で0になるので、極限だけでは気づけません。回数の式を使ったかを見直します。])
  ]
  #further[
    失う割合は、同じエネルギーなら、粒子の質量の4乗に反比例します（断面積が質量の2乗に反比例し、$gamma^2$ も質量の2乗に反比例するため）。陽子では電子の約 $10^13$ 分の1なので、陽子は、宇宙の遠くからでもエネルギーを保って飛んで来られます。いっぽう、電子にはね返された光は、電荷がないので曲がらずに届き、遠くに速い電子があることを教えてくれます。
  ]
]
