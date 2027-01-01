#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：長方形のヒステリシス曲線。右の辺（H = H_c）で上へ、左の辺（H = −H_c）で下へ。右と左の帯は、∫H dB の H_c × 2B_s（それぞれ、縦軸までの長方形）
#let fig-loop = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (hc, bs, ext) = (1.5, 1.15, 2.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  let o = (paint: c.orange, thickness: 1.5pt)
  rect((0, -bs), (hc, bs), fill: c.orange-l, stroke: none)
  rect((-hc, -bs), (0, bs), fill: c.blue-l, stroke: none)
  line((-3.1, 0), (3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 1.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$H$])
  content((0, 1.9), anchor: "south", lab(size: 8pt, fill: c.sub)[$B$])
  line((-ext, -bs), (hc, -bs), (hc, bs), (ext, bs), stroke: o)
  line((ext, bs), (-hc, bs), (-hc, -bs), (-ext, -bs), stroke: o)
  arr((hc, 0.35), (hc, 0.75), color: c.orange, w: 1.5pt, s: 0.6)
  arr((-hc, -0.35), (-hc, -0.75), color: c.orange, w: 1.5pt, s: 0.6)
  arr((0.8, bs), (0.45, bs), color: c.orange, w: 1.5pt, s: 0.6)
  arr((-0.8, -bs), (-0.45, -bs), color: c.orange, w: 1.5pt, s: 0.6)
  content((hc + 0.08, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$H_upright(c)$])
  content((-hc - 0.08, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-H_upright(c)$])
  content((0.08, bs + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$B_upright(s)$])
  content((0.08, -bs - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$-B_upright(s)$])
  content((hc / 2, -0.55), anchor: "center", lab(size: 8pt, fill: c.orange)[$2 H_upright(c) B_upright(s)$])
  content((-hc / 2, 0.55), anchor: "center", lab(size: 8pt, fill: c.blue)[$2 H_upright(c) B_upright(s)$])
})

#solution([10], level: "hyojun", title: [鉄心を1周磁化する仕事：変圧器が温かくなるわけ], aim: [起電力に逆らって電流を流す仕事を、場の言葉 $integral H dif B$ に書きかえること。行きと帰りで道が違うとき、囲む面積が熱になることを読むこと。], fuda: "22-7, 20-2", back: [第7節の磁場の強さ H とヒステリシス、第20巻第2節のファラデーの電磁誘導の法則])[
  #plan[
    仕事を知るには、電源が何に逆らって電流を流しているかを見ます。磁場が増えると、導線には、電流を妨げる向きの起電力が生まれます。電源は、それに逆らって電荷を運びます。

    (1) の「体積あたり $H dif B$」ができたら、あとは、横軸 $H$、縦軸 $B$ の図の道にそって $integral H dif B$ を計算します。行きと帰りが同じ道なら合計は0、違う道なら、囲む面積が残ります。
  ]
  #solve[
    #strong[(1)]　1巻きを通る磁束は $B A$ です。$N$ 回巻いてあるので、時間 $dif t$ のあいだに磁場が $dif B$ 増えると、大きさ $N A dif B \/ upright(d) t$ の起電力が、電流を妨げる向きに生まれます。導線の抵抗は無視するので、電源は、これとちょうど同じ大きさのポテンシャルの差をかけて、電流 $I$ を流し続けます。

    時間 $dif t$ のあいだに、電源は電荷 $I dif t$ を運びます。仕事は（ポテンシャルの差）×（電荷）なので
    $ dif W = N A (dif B) / (dif t) times I dif t = N I A dif B $
    です。$N I = H ell$ を入れると $dif W = A ell H dif B$ です。$A ell$ は鉄心の体積なので、体積あたりの仕事は $H dif B$ です。
    #kotae[起電力 $N A dif B \/ upright(d) t$ に逆らう仕事 $N I A dif B$ に、$N I = H ell$ を入れて体積 $A ell$ で割ると、$H dif B$ となり、示せた。]

    #strong[(2)]　$H = B \/ mu$ を入れて、0から $B$ まで足します。積分の変数は $B'$ と書きます。
    $ integral_0^B B' / mu dif B' = B^2 / (2 mu) = 1 / 2 B H $
    磁場を0に戻すときは、同じ直線を逆にたどります。$H$ は正のままで $dif B$ が負なので、仕事は $-B^2 \/ (2 mu)$ です。行きに電源がした仕事は、帰りにそっくり電源へ戻ります。線形な物質では、仕事は磁場のエネルギーとしてたくわえられ、熱は出ません。

    誘電体のエネルギー密度 $D E \/ 2$ とは、$D$ と $B$、$E$ と $H$ を入れかえた形です。誘電体の仕事が $E dif D$、磁性体の仕事が $H dif B$ で、もとの形も対応しています。
    #kotae[$B^2 \/ (2 mu) = B H \/ 2$。磁場を0に戻すと、すべて電源へ戻る。$D E \/ 2$ と同じ形。]

    #strong[(3)]　曲線は、図1のように、右の辺を上へ、左の辺を下へ進む、反時計回りの長方形です。$integral H dif B$ は、$B$ が変わるところだけで値をもちます。

    - 右の辺：$H = H_upright(c)$ のまま、$B$ が $-B_upright(s)$ から $+B_upright(s)$ へ $2 B_upright(s)$ 増えます。仕事は $H_upright(c) times 2 B_upright(s)$ です。
    - 左の辺：$H = -H_upright(c)$ のまま、$B$ が $+B_upright(s)$ から $-B_upright(s)$ へ、$-2 B_upright(s)$ だけ変わります。仕事は $(-H_upright(c)) times (-2 B_upright(s)) = 2 H_upright(c) B_upright(s)$ です。
    - 上と下の水平な部分：$B$ が変わらないので、仕事は0です。

    合計は $4 H_upright(c) B_upright(s)$ で、曲線が囲む面積に等しくなります。正になるのは、磁化を裏返すときに、いつも $H$ を、$B$ を変えたい向きにかけなければならないからです。右の辺では $H$ も $dif B$ も正、左の辺ではどちらも負なので、積はどちらでも正です。1周すると鉄はもとの状態に戻るので、この仕事は鉄にたくわえられず、熱になって出ていきます。

    数を入れます。1周の仕事は、体積あたり
    $ 4 H_upright(c) B_upright(s) = 4 times 40 times 1.5 = 240 space "J/m"^3 $
    です。1秒に50周するので、1秒間に出る熱は、1 m³ あたり $240 times 50 = 1.2 times 10^4$~J です。これを、鉄 1 m³ の質量 $7.7 times 10^3$~kg で割ると、1 kg あたり $1.2 times 10^4 \/ (7.7 times 10^3) approx 1.6$~J です。
    #kotae[1周の仕事 $4 H_upright(c) B_upright(s)$ は、反時計回りの曲線が囲む面積。どちらの辺でも $H$ と $dif B$ の符号がそろうので正。\ 1秒間に、1 m³ あたり $1.2 times 10^4$~J、1 kg あたり約 1.6 J の熱。]

    #strong[(4)]　$B = mu_0 (H + M)$ から $dif B = mu_0 dif H + mu_0 dif M$ です。1周の仕事は、2つの部分に分かれます。
    $ integral.cont H dif B = mu_0 integral.cont H dif H + mu_0 integral.cont H dif M $
    第1項は、$H^2 \/ 2$ の、終わりの値とはじめの値の差です。1周すると $H$ はもとに戻るので0です。第2項は、(3) の計算で $B_upright(s)$ を $M_upright(s)$ に替えたものなので、$mu_0 times 4 H_upright(c) M_upright(s)$ です。値は
    $ 4 mu_0 M_upright(s) H_upright(c) = 4 times 1.5 times 8.0 times 10^5 = 4.8 times 10^6 space "J/m"^3 $
    で、(3) の $4.8 times 10^6 \/ 240 = 2.0 times 10^4$ 倍です。

    変圧器の鉄は、交流で1秒に何十回も磁化を裏返されます。1周ごとに出る熱を減らすには、囲む面積の小さい、つまり $H_upright(c)$ の小さい材料が向いています。永久磁石の材料をこの使い方にすると、同じ1秒50周で、2万倍の熱が出てしまいます。

    永久磁石では逆に、磁化が裏返っては困ります。磁石の中には、自分の磁化がつくる、磁化と逆向きの $bold(H)$ があり、外から逆向きの磁場がかかることもあります。$H_upright(c)$ が大きければ、それらに負けずに磁化を保てます。1周に大きな仕事が要ることは、磁化が裏返りにくいことと、同じことの表と裏です。
    #kotae[$integral.cont H dif H = 0$ なので $4 mu_0 M_upright(s) H_upright(c) = 4.8 times 10^6$~J/m³ で、$2.0 times 10^4$ 倍。\ 変圧器は熱を減らすために小さな $H_upright(c)$、永久磁石は磁化を保つために大きな $H_upright(c)$ が要る。]
  ]
  #zu([1], fig-loop, [変圧器の鉄のヒステリシスを表す長方形の曲線。矢印は進む向き。右の辺の仕事 $2 H_upright(c) B_upright(s)$（橙の地）と、左の辺の仕事 $2 H_upright(c) B_upright(s)$（青の地）が、どちらも正で足され、囲む面積になる。])
  #verify(
    unit: [$H dif B$ の単位は A/m と T の積です。$"T" = "N/(A·m)"$ なので N/m² = J/m³ で、体積あたりの仕事になります。$N A dif B \/ upright(d) t$ は T·m²/s = V です。],
    limit: [$H_upright(c) -> 0$ とすると、行きと帰りの道が重なり、囲む面積は0になります。線形な物質で、仕事がすべて戻ることと合います。],
    number: [(4) の分け方を (3) の鉄で確かめます。$H = 40$~A/m のとき $mu_0 H approx 5.0 times 10^(-5)$~T で、$1.5$~T と比べてとても小さく、$B$ の長方形と $mu_0 M$ の長方形はほとんど同じです。だから、(3) では $B$ のままで計算できました。],
  )
  #pitfall[
    #slip([(3) で「鉄はもとの状態に戻るので、1周の仕事は0」とする], [仕事が0になるのは、行きと帰りで同じ道を通るときです。ヒステリシスがあると、同じ $B$ を、行きと帰りで違う $H$ で通ります。], [左の辺の仕事の符号を確かめます。$H$ も $dif B$ も負なので、積は正です。右の辺の仕事と打ち消し合いません。])
    #slip([(3) で、1周の仕事を $2 H_upright(c) B_upright(s)$ とする], [右の辺だけ、つまり半周分しか数えていません。], [$120$~J/m³ と、正しい値の半分になります。長方形の横の長さは $H_upright(c)$ ではなく $2 H_upright(c)$ で、縦の長さも $2 B_upright(s)$ です。])
    #slip([(1) で、起電力を $A dif B \/ upright(d) t$ とする], [1巻き分の起電力です。$N$ 回巻いた導線では、$N$ 巻き分が足されます。], [体積あたりの仕事が $H dif B \/ N$ となり、巻き方によって鉄心の仕事が変わることになってしまいます。])
  ]
  #further[
    実際の変圧器では、この熱のほかに、鉄心の中の渦電流による熱も出ます。渦電流は、うすい板を絶縁して重ねると減らせますが、ヒステリシスの熱は、板をうすくしても減りません。材料を選んで $H_upright(c)$ を小さくするしかないので、変圧器には専用の鉄が使われます。
  ]
]
