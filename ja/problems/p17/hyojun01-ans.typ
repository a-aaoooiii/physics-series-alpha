#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：糸 A の向きに見た図。A は点（赤）、B は高さ d の横線。y の部分が受ける電場と、その上向きの成分
#let fig-side = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.5
  let y1 = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  // 糸 B
  line((-4.3, d), (4.3, d), stroke: (paint: c.blue, thickness: 1.4pt))
  line((-d, d), (d, d), stroke: (paint: c.blue, thickness: 4.2pt))
  content((-4.3, d + 0.12), anchor: "south-west", lab(fill: c.blue)[糸 B])
  // 糸 A
  circle((0, 0), radius: 0.1, fill: c.red, stroke: none)
  content((-0.18, -0.02), anchor: "east", lab(fill: c.red)[糸 A（紙面に垂直）])
  // d
  line((0, 0.12), (0, d - 0.1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((-0.08, 0.8), anchor: "east", lab[$d$])
  // s と小さな部分
  line((0.08, 0.05), (y1, d), stroke: st)
  content((1.28, 0.68), anchor: "north-west", lab[$s = sqrt(y^2 + d^2)$])
  circle((y1, d), radius: 0.09, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  // 電場
  let m = calc.sqrt(y1 * y1 + d * d)
  let L = 1.5
  let e = (y1 + L * y1 / m, d + L * d / m)
  arr((y1 + 0.08, d + 0.06), e, color: c.orange, w: 1.1pt)
  content((e.at(0) + 0.06, e.at(1)), anchor: "west", lab(fill: c.orange)[電場])
  arr((y1, d + 0.1), (y1, e.at(1)), color: c.green, w: 1.1pt)
  line((y1, e.at(1)), e, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((y1, e.at(1) + 0.06), anchor: "south", lab(fill: c.green)[残る成分])
  // y の印
  line((0, d + 0.62), (y1 - 0.05, d + 0.62), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  line((0, d + 0.1), (0, d + 0.72), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.9, d + 0.66), anchor: "south", lab[$y$])
  // −d、d
  content((-d, d + 0.13), anchor: "south", lab(size: 8pt, fill: c.sub)[$y = -d$])
  content((d, d + 0.13), anchor: "south", lab(size: 8pt, fill: c.sub)[$y = d$])
})

#solution([1], level: "hyojun", title: [十字に渡した2本の糸], aim: [計算の前に次元解析で答えの形を言い当て、積分で数の係数だけを決めること。「間隔によらない」という結果を、力の分布から説明すること。], fuda: "17-3, 2-8", back: [第3節の無限に長い直線の電場と置換積分、第2巻第8節の次元解析])[
  #plan[
    まず次元解析で、答えの形を決めます。残るのは数 $C$ だけです。$C$ は、B を小さな部分に分け、「その場所の電場×部分の電荷」を足して求めます。電場は A から遠ざかる向きなので、B の右側と左側で、B にそう成分が打ち消し合います。残る成分だけを積分します。角を変えるときも、変わるのは「A からの距離」の式だけです。
  ]
  #solve[
    #strong[(1)]　A がつくる電場は $lambda_1$ に比例し、B の各部分が受ける力は $lambda_2$ に比例します。そこで、力は $lambda_1 lambda_2$ に比例し、$F = C lambda_1 lambda_2 epsilon_0^a d^b$ と書けます。あとは $a$ と $b$ を、両辺の次元から決めます。

    長さ・質量・時間・電荷の次元を L、M、T、Q と書きます。力の次元は $"M" "L" "T"^(-2)$、線電荷密度の次元は $"Q" "L"^(-1)$ です。$epsilon_0$ は、クーロンの法則から「（電荷の2乗）÷（力×長さの2乗）」の次元をもつので
    $ [epsilon_0] = "Q"^2 / ("M" "L" "T"^(-2) times "L"^2) = ("Q"^2 "T"^2) / ("M" "L"^3) $
    です。両辺の次元を比べます。
    - 電荷 Q：左辺は0乗、右辺は $2 + 2 a$ 乗なので、$a = -1$ です。
    - 長さ L：左辺は1乗、右辺は $-2 - 3 a + b$ 乗です。$a = -1$ を入れると $1 = 1 + b$ なので、$b = 0$ です。
    質量 M（$1 = -a$）と時間 T（$-2 = 2 a$）も、$a = -1$ でそろいます。
    #kotae[$F = C lambda_1 lambda_2 \/ epsilon_0$。長さの次元は $lambda_1 lambda_2 \/ epsilon_0$ だけでそろうので、$d$ は入らない。]

    #strong[(2)]　A を $x$ 軸に置き、B を、高さ $z = d$ で $y$ 軸に平行な直線とします。B の上の点 $(0, y, d)$ から A までの距離は $s = sqrt(y^2 + d^2)$ です（図2）。この点にある長さ $dif y$ の部分は、電荷 $lambda_2 dif y$ をもち、A から遠ざかる向きに、大きさ
    $ dif F = lambda_1 / (2 pi epsilon_0 s) lambda_2 dif y $
    の力を受けます。

    $y$ と $-y$ の2つの部分を組にすると、B にそう成分（$y$ 成分）は打ち消し合います。残るのは $z$ 成分で、力の大きさの $d \/ s$ 倍です。これを B の全体で足すと、次の式になります。
    $ F = integral_(-infinity)^infinity (lambda_1 lambda_2) / (2 pi epsilon_0 s) d / s dif y = (lambda_1 lambda_2) / (2 pi epsilon_0) integral_(-infinity)^infinity (d dif y) / (y^2 + d^2) $

    #zu([2], fig-side, [糸 A の向きに見た図。B の小さな部分（白い丸）が受ける電場のうち、A と B を引きはなす向きの成分（緑）だけが、反対側の部分と打ち消し合わずに残る。太い青は、力の半分を受ける $|y| <= d$ の範囲。])

    積分を計算するために、$y = d tan beta$ とおきます。$dif y = d \/ cos^2 beta dif beta$、$y^2 + d^2 = d^2 \/ cos^2 beta$ なので、$d dif y \/ (y^2 + d^2) = upright(d) beta$ です。$y$ が $-infinity$ から $infinity$ まで動くと、$beta$ は $-pi \/ 2$ から $pi \/ 2$ まで動くので、積分は $pi$ です。
    $ F = (lambda_1 lambda_2) / (2 pi epsilon_0) times pi = (lambda_1 lambda_2) / (2 epsilon_0) $
    $d$ は、積分の変数を置きかえたときに消えました。(1) の予想のとおりです。
    #kotae[$C = 1 \/ 2$。同じ符号どうしなので、B は A から遠ざかる向き（$z$ の正の向き）に押される。]

    #strong[(3)]　A を $x$ 軸に置いたまま、B の向きを $(cos theta, sin theta, 0)$ に変えます。いちばん近い点から B にそって測った長さを $t$ とすると、B の上の点は $(t cos theta, t sin theta, d)$ です。A は $x$ 軸なので、この点から A までの距離は、$y$ 座標と $z$ 座標だけで決まります。
    $ s = sqrt(t^2 sin^2 theta + d^2) $
    A の電場は A に垂直なので、$x$ 成分はありません。$y$ 成分は、$t$ と $-t$ の部分で打ち消し合います。残るのは、(2) と同じく $z$ 成分（$d \/ s$ 倍）です。
    $ F = (lambda_1 lambda_2) / (2 pi epsilon_0) integral_(-infinity)^infinity (d dif t) / (t^2 sin^2 theta + d^2) $
    $u = t sin theta$ とおくと、$dif t = upright(d) u \/ sin theta$ で、残る積分は (2) と同じ $pi$ です。
    $ F = (lambda_1 lambda_2) / (2 pi epsilon_0) times pi / (sin theta) = (lambda_1 lambda_2) / (2 epsilon_0 sin theta) $

    $theta$ が0に近づくと、この力は限りなく大きくなります。間隔 $d$ で平行に置いた2本なら、B の長さあたりの力は、どこでも $lambda_1 lambda_2 \/ (2 pi epsilon_0 d)$ です。(3) の答えを、この「長さあたりの力」を使って書き直すと
    $ F = (lambda_1 lambda_2) / (2 pi epsilon_0 d) times (pi d) / (sin theta) $
    となります。交わる角が小さいほど、2本がほぼ平行に、近い距離で並んでいる部分が長くなり、その長さの目安が $pi d \/ sin theta$ なのです。$theta -> 0$ では、この長さが限りなくのびるので、力の合計も限りなく大きくなります。
    #kotae[$F = lambda_1 lambda_2 \/ (2 epsilon_0 sin theta)$。$theta$ が小さいほど、間隔が $d$ に近いまま並ぶ部分が長くなるから。]

    #strong[(4)]　(2) の積分を、$y = -d$ から $y = d$ までで止めてみます。$y = d tan beta$ なので、$beta$ の範囲は $-pi \/ 4$ から $pi \/ 4$ まで、積分は $pi \/ 2$ です。全体の $pi$ のちょうど半分なので、力の半分は、いちばん近い点の両側 $d$ 以内の部分が受けています。

    $d$ を半分にすると、この部分の電場はどこでも2倍になります。けれども、この部分の長さ $2 d$ も半分になるので、電荷も半分です。「電場×電荷」は変わりません。ほかの部分も同じで、$beta$ が同じ範囲にある部分どうしを比べると、電場は $1 \/ d$ に、長さは $d$ に比例します。
    #kotae[力の半分は $|y| <= d$ の部分が受ける。電場は $1 \/ d$ に比例して強くなるが、強い電場を受ける部分の長さが $d$ に比例して縮むので、力は変わらない。]

    #strong[(5)]　(2) の式に数を入れます。
    $ F = (1.0 times 10^(-6))^2 / (2 times 8.85 times 10^(-12)) approx 0.056 "N" $
    次に、$y$ の範囲が $-20 d$ から $20 d$ までのとき、$beta$ の範囲は $-1.52$ から $1.52$ までです。全体（$beta$ の幅が $pi$）に対する割合は、次のとおりです。
    $ (2 times 1.52) / pi approx 0.968 $
    #kotae[約 0.056 N。両側へ $20 d$ ずつの長さがあれば、その約97%になる。]
  ]
  #verify(
    unit: [$lambda_1 lambda_2 \/ epsilon_0$ は $("C"^2\/"m"^2) div ("C"^2"/(N" dot "m"^2")")$ で、N になります。(3) の $sin theta$ は次元をもたないので、単位は変わりません。],
    limit: [$theta = 90 degree$ とすると、(3) の式は (2) の $lambda_1 lambda_2 \/ (2 epsilon_0)$ にもどります。$theta -> 0$ では、平行な2本の糸の力が、長さが無限なら無限大になることと合います。],
    number: [(3) の「長さあたりの力×長さ $pi d$」で、(5) の値を出し直します。$d = 1.0$~cm なら、平行な2本の長さあたりの力 $lambda_1 lambda_2 \/ (2 pi epsilon_0 d)$ は約 1.8 N/m です。これに長さ $pi d approx 0.031$~m をかけると約 0.056 N で、合っています。],
  )
  #pitfall[
    #slip([(2) で、向きを考えずに、力の大きさ $dif F$ をそのまま足す], [B にそう成分は打ち消し合うのに、それも足しています。積分は $dif y \/ sqrt(y^2 + d^2)$ の形になり、糸が長いほど、いくらでも大きくなります。], [両側 $20 d$ までで止めても、答えは (5) の約 0.055 N の2倍以上（約 0.13 N）になります。$d$ によらない有限の値になるはず、という (1) とも合いません。])
    #slip([(3) で、A からの距離を $sqrt(t^2 + d^2)$ のままにする], [$t$ は B にそって測った長さで、A から横に離れた距離は $t sin theta$ です。], [答えが $theta$ によらず $lambda_1 lambda_2 \/ (2 epsilon_0)$ になります。平行に近づけても力が増えないのはおかしい、と気づけます。])
    #slip([(1) で、「近いほど電場が強いから、力は $d$ に反比例する」と決める], [電場の強さだけを見て、強い電場を受ける部分の長さが縮むことを忘れています。], [$lambda_1 lambda_2 \/ (epsilon_0 d)$ の単位は N/m で、力ではなく、長さあたりの力です。])
  ]
  #further[
    糸 A を、同じ平面の中に間隔 $w$ で平行に並べると、面電荷密度 $sigma = lambda_1 \/ w$ の平面になります。B の長さ $w$ ごとに A が1本ずつあり、どの A からの力も、距離によらず $lambda_1 lambda_2 \/ (2 epsilon_0)$ です。B の長さあたりの力は $lambda_1 lambda_2 \/ (2 epsilon_0 w) = lambda_2 times sigma \/ (2 epsilon_0)$ となり、無限に広い平面の電場 $sigma \/ (2 epsilon_0)$ が、距離によらないことも含めて出てきます。
  ]
]
