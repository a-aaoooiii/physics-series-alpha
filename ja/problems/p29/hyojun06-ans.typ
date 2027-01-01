#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：S の時空図。光が当たるできごとの列 ct = 0.60x は、β = 0.60 の S′ の x′ 軸そのもの。
// 点は x = 0 と x = 10 m（ct = 6.0 m）。目盛りは 1 cm = 2.5 m
#let fig-row = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.4
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.4, 0), (13.4 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.4), (0, 9.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((13.4 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 9.6 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  line((0, 0), (9.2 * s, 9.2 * s), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((9.2 * s + 0.08, 9.2 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[光の速さで動く線 $x = c t$])
  line((0, 0), (5.5 * s, 9.17 * s), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dotted"))
  content((5.4 * s, 9.17 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[$c t'$ 軸])
  line((0, 0), (12.6 * s, 7.56 * s), stroke: 1.5pt + c.blue)
  content((12.6 * s + 0.08, 7.56 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[光が当たるできごと $c t = 0.60 x$（$x'$ 軸）])
  for k in range(0, 6) { circle((2 * k * s, 1.2 * k * s), radius: 0.07, fill: if k == 0 or k == 5 { c.ink } else { c.blue }, stroke: none) }
  line((10 * s, 0), (10 * s, 6 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, 6 * s), (10 * s, 6 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((10 * s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[10 m])
  content((-0.12, 6 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[6.0 m])
})

#solution([6], level: "hyojun", title: [斜めの光が、スクリーンの上を走る], aim: [光より速く動く「場所」と、物や信号の速さを区別すること。空間的に離れたできごとの列を、それが全部同時になる系で見直すこと。], fuda: "29-5, 29-6, 29-7", back: [第5節の時空図と同時の線、第6節の空間的な間隔、第7節の速度の合成])[
  #plan[
    光が当たる場所は、物ではなく、できごとの列です。まず、パルスの面が進む距離と、当たる場所の動く距離の関係を、図から求めます。

    当たるできごとを時空図に並べると、傾きが $45 degree$ より寝た直線になります。このような直線は、ある慣性系の「同時の線」です。その系へ移ると、光は全部の場所に同時に当たるので、正面から来ているはずです。(3) の速度の合成と、(4) の山の数で、これを確かめます。
  ]
  #solve[
    #strong[(1)]　パルスの面は、面に垂直な向きに速さ $c$ で進みます。時間 $Delta t$ のあいだに当たる場所が $Delta x$ だけ動いたとします。$x$ 軸にそった $Delta x$ のうち、光の進む向きの成分は $Delta x sin theta$ で、これがパルスの進んだ距離 $c Delta t$ に等しくなります。
    $ Delta x sin theta = c Delta t quad "より" quad (Delta x) / (Delta t) = c / (sin theta) = c / 0.60 approx 1.67 c $

    ある場所に当たった光と、となりの場所に当たった光は、パルスの別の部分です。どちらもスクリーンに向かって速さ $c$ で進んできただけで、スクリーンの上を何かが走っていったわけではありません。先に当たった場所で起きたことが、次の場所に伝わることもないので、光より速い信号にはなりません。
    #kotae[約1.67倍（$1 \/ sin theta$ 倍）。当たるのは光の別の部分で、スクリーンの上を進む物や信号はないから。]

    #strong[(2)]　$Delta x = 10$~m なら、$c Delta t = Delta x sin theta = 6.0$~m です。不変間隔は
    $ Delta s^2 = -(c Delta t)^2 + Delta x^2 = -36 + 100 = 64 space "m"^2 $
    で、正なので空間的な間隔です。

    時刻0に $x = 0$ に当たるので、位置 $x$ に当たるできごとは $c t = x sin theta = 0.60 x$ を満たします。時空図では、原点を通る、光の世界線より寝た直線です（図2）。速さ $beta c$ で動く S′ の $x'$ 軸（$t' = 0$ のできごと）は $c t = beta x$ でした。$beta = 0.60$ なら、この2つは同じ直線です。つまり、光が当たるできごとは、S′ ではすべて $t' = 0$ に、同時に起きます。

    同時なら $Delta s^2$ は距離の2乗に等しいので、S′ での距離は $sqrt(64) = 8.0$~m です。
    #zu([2], fig-row, [S の時空図。光が当たるできごとの列（青い点）は、$beta = 0.60$ の S′ の $x'$ 軸の上に並ぶ。黒い2つの点は $x = 0$ と $x = 10$~m のできごと。])
    #kotae[$Delta s^2 = 64 space "m"^2$ で空間的。列は $c t = 0.60 x$ の直線（図2）。\ $beta = 0.60$ の S′ で全部同時になり、2つのできごとの距離は $8.0$~m。]

    #strong[(3)]　S での光の速度は $(0.60 c, -0.80 c)$ です。これを S から S′ へ直す速度の合成の式に入れます。$V = 0.60 c$、$gamma = 1.25$ です。
    $ u'_x & = (0.60 c - 0.60 c) / (1 - 0.60 times 0.60) = 0 \
    u'_y & = (-0.80 c) / (1.25 times (1 - 0.60 times 0.60)) = (-0.80 c) / 0.80 = -c $
    S′ では、光はスクリーンに垂直に、真正面から速さ $c$ で来ます。正面から来る平面のパルスは、スクリーンのすべての点に同時に当たるので、(2) の結果と合っています。
    #kotae[真正面から（速度は $(0, -c)$）。平面のパルスが正面から来るので、全部の場所に同時に当たる。]

    #strong[(4)]　走る人は、S で時刻 $t$ に $x = 0.60 c t$ にいます。この $x$ を、問題文の「山が当たる時刻」の式に入れると、$n$ 番目の山を受ける時刻が求まります。
    $ t = n / f + 0.60 times 0.60 thin t quad "より" quad t = n / (0.64 f) $
    S で測ると、山を受ける間隔は $1 \/ (0.64 f)$ です。走る人の時計が刻むのは、この間隔の $1 \/ gamma$ 倍なので
    $ Delta tau = 1 / (1.25 times 0.64 f) = 1 / (0.80 f) $
    で、受ける光の振動数は $0.80 f$ です。$cos theta = 0.80$ なので、$f cos theta$ と同じ値です。

    ほかの角でも、$0.60$ をすべて $sin theta$ と書けば、同じ計算です。$beta = sin theta$ なので $gamma = 1 \/ cos theta$ で、振動数は次のようになります。
    $ gamma (1 - sin^2 theta) f = (cos^2 theta) / (cos theta) f = f cos theta $
    $theta$ が $90 degree$ より小さければ $sin theta < 1$ なので、斜めの光には、いつも、それを正面から受ける系 S′ があります。

    逆に、S′ で振動数 $f cos theta$ の正面の光があるとします。それを、S′ に対して $-x'$ の向きに速さ $c sin theta$ で走る人が受けると、角 $theta$、振動数 $f$ の斜めの光になります。「斜めの光」と「正面の光」は、同じ光を違う系で述べたものです。
    #kotae[$f cos theta = 0.80 f$。どの斜めの光にも、正面から来る系（$beta = sin theta$）がある。斜めか正面かは、光だけでなく、受ける系も決めて初めて決まる。]
  ]
  #verify(
    unit: [$c \/ sin theta$ は m/s、$Delta s^2$ は m² です。$(x sin theta) \/ c$ は s で、$n \/ f$ と同じ単位です。],
    limit: [$theta -> 0$ では、当たる場所の速さ $c \/ sin theta$ が限りなく大きくなり、$beta = sin theta -> 0$ です。はじめから正面の光なら、S のままで全部同時に当たります。],
    number: [S′ での距離を、ローレンツ変換でも確かめます。$Delta x' = gamma (Delta x - beta c Delta t)$ に数を入れると、$1.25 times (10 - 0.60 times 6.0) = 8.0$~m で、不変間隔から出した値と同じです。],
    other-label: [山の間隔],
    other: [運動に垂直な $y$ の向きに測った山の間隔は、S でも S′ でも同じです。S では $c \/ (f cos theta)$、正面から来る S′ では波長 $c \/ f'$ そのものなので、$f' = f cos theta$ となります。],
  )
  #pitfall[
    #slip([当たる場所の速さを、光の速度の $x$ 成分 $c sin theta = 0.60 c$ とする], [当たる場所は、1つの光を追ったものではなく、次々に当たる別の光をつないだものです。], [$theta -> 0$ では速さが0になり、「正面の光は全部の場所に同時に当たる」ことと合いません。])
    #slip([(3) の $u'_y$ で、分母の $gamma$ を落とす], [垂直な距離は変わりませんが、S′ とは時間の進み方が違うので、$gamma$ が要ります。], [$u'_y = -0.80 c \/ 0.64 = -1.25 c$ となり、光の速さが $c$ をこえます。])
    #slip([(4) で、時間の遅れを忘れて $0.64 f$ とする], [$1 \/ (0.64 f)$ は S の時計で測った間隔です。走る人の時計は、もっと短い時間しか刻みません。], [「山の間隔」の確かめで、$0.64 f$ では $y$ の向きの間隔が S と S′ で違ってしまいます。])
  ]
  #further[
    当たる場所の速さ $c \/ sin theta$ と、S′ の速さ $c sin theta$ をかけると、いつも $c^2$ です。光より速く動く「場所」を結ぶ直線は、どれも、ある慣性系の同時の線です。その系の速さは、$c^2$ を「場所」の速さで割った値です。遠くの月の面を、地上から向きを変えながら照らす光の点が、光より速く動いても困らないのも、同じ理由です。
  ]
]
