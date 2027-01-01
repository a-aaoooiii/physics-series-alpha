#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸に温度、下向きに深さ。融点の線 1400 + 5.407 z、岩の線 1650 − 0.392(100 − z)、交点 z = 42.0 km、1627 K
#let fig-rock = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0125
  let sy = 0.042
  let Q(T, z) = ((T - 1350) * sx, -z * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  let (m, a) = (5.407, 0.392)
  let zs = 42.03
  line(Q(1350, 0), Q(1990, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(1350, 0), Q(1350, 112), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(1995, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[温度（K）])
  content(Q(1350, 114), anchor: "north", lab(size: 8pt, fill: c.sub)[深さ（km）])
  for T in (1400, 1500, 1600, 1700, 1800, 1900) {
    line((Q(T, 0).at(0), -0.05), (Q(T, 0).at(0), 0.05), stroke: st)
    content((Q(T, 0).at(0), 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  for z in (20, 40, 60, 80, 100) {
    line((-0.05, Q(0, z).at(1)), (0.05, Q(0, z).at(1)), stroke: st)
    content((-0.12, Q(0, z).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#z$])
  }
  // 融点の線
  line(Q(1400, 0), Q(1400 + m * 100, 100), stroke: 1.3pt + c.red)
  content((Q(1800, 74).at(0) + 0.1, Q(1800, 74).at(1) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[融点の線])
  // 岩：断熱で上がる
  line(Q(1650, 100), Q(1650 - a * (100 - zs), zs), stroke: 1.6pt + c.blue)
  line(Q(1650 - a * 28, 72), Q(1650 - a * 32, 68), stroke: 1.6pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.6))
  // もし融けなければ
  line(Q(1650 - a * (100 - zs), zs), Q(1650 - a * 100, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  // 融けながら上がる（融点の線の上）
  line(Q(1400 + m * zs, zs), Q(1400 + m * 30, 30), stroke: 2.6pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.7))
  circle(Q(1400 + m * zs, zs), radius: 0.07, fill: c.ink, stroke: none)
  line(Q(1350, zs), Q(1400 + m * zs, zs), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.15, Q(0, zs).at(1) - 0.06), anchor: "north-west", lab(size: 8pt)[42 km で融けはじめる])
  circle(Q(1650, 100), radius: 0.06, fill: c.blue, stroke: none)
  content((Q(1650, 100).at(0) - 0.12, Q(1650, 98).at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[岩（はじめ）])
  content(Q(1360, 27), anchor: "west", lab(size: 8pt, fill: c.blue)[融けながら])
  content(Q(1880, 30), lab(size: 8.5pt)[液体])
  content(Q(1480, 78), lab(size: 8.5pt)[固体])
})

#solution([5], level: "hyojun", title: [上がってくる岩は、冷えながら融けはじめる], aim: [断熱の温度変化と、融点の圧力変化を比べて、どこで相が変わるかを決めること。相が変わりながら進む可逆な変化を、エントロピーの収支で追うこと。], fuda: "33-4, 33-7", back: [第4節の応答係数（体膨張率）、第7節のクラウジウス-クラペイロンの式、第3節のマクスウェルの関係式])[
  #plan[
    岩が上がると、圧力が下がります。圧力が下がると、岩の温度も、岩の融点も下がります。どちらが速く下がるかで、融けるかどうかが決まります。

    岩の温度は「エントロピーが変わらない」ことから、融点は共存曲線の傾きから求めます。融けはじめたあとは、岩の温度は融点の線から離れられません。そこで生まれる余りの熱が、融解に使われます。
  ]
  #solve[
    #strong[(1)]　まず、1 km 分の圧力の差を求めておきます。
    $ rho g times 1 "km" = 3.3 times 10^3 times 9.8 times 1.0 times 10^3 "Pa" approx 3.23 times 10^7 "Pa" $

    次に、岩の温度の変化です。1 kg の体積は $1 \/ rho$ です。エントロピーの変化を、温度の分と圧力の分に分けると、圧力の分は、マクスウェルの関係式 $(partial S \/ partial P)_T = -(partial V \/ partial T)_P$ から $-(alpha \/ rho) dif P$ です。熱が入らず可逆なので、合計は0です。
    $ c_P / T dif T - alpha / rho dif P = 0 quad "より" quad ((partial T) / (partial P))_S = (T alpha) / (rho c_P) $
    数を入れると
    $ (1.6 times 10^3 times 3.0 times 10^(-5)) / (3.3 times 10^3 times 1.2 times 10^3) "K/Pa" approx 1.21 times 10^(-8) "K/Pa" $
    です。1 km 上がると、$1.21 times 10^(-8) times 3.23 times 10^7 approx 0.39$~K だけ冷えます。

    最後に融点です。固体から液体へ変わるとき、1 kg あたりの体積の差は
    $ Delta v = 1 / (2.9 times 10^3) - 1 / (3.3 times 10^3) approx 4.18 times 10^(-5) space "m"^3"/kg" $
    で、正です。クラウジウス-クラペイロンの式を逆さにして
    $ (dif T) / (dif P) = (T Delta v) / L = (1.6 times 10^3 times 4.18 times 10^(-5)) / (4.0 times 10^5) "K/Pa" approx 1.67 times 10^(-7) "K/Pa" $
    です（1 kg あたりの値でそろえれば、比は 1 mol あたりと同じです）。1 km 浅くなると、融点は $1.67 times 10^(-7) times 3.23 times 10^7 approx 5.4$~K 下がります。融点のほうが、10倍以上も速く下がります。
    #kotae[岩の温度は約 0.39 K 下がり、融点は約 5.4 K 下がる。]

    #strong[(2)]　深さを $z$（km）とします。融点は、地表の $1.40 times 10^3$~K から、深くなるほど高くなります。
    $ T_"融" = 1400 + 5.41 z $
    岩の温度は、深さ 100 km の $1.65 times 10^3$~K から、上がるほど下がります。
    $ T_"岩" = 1650 - 0.39 (100 - z) $
    深さ 100 km での融点は約 1941 K なので、はじめの岩は、たしかに全部が固体です。

    2つが等しくなる深さで、融けはじめます。
    $ 1400 + 5.41 z = 1611 + 0.39 z quad "より" quad z = 211 / 5.02 approx 42 $
    そのときの温度は、$1400 + 5.41 times 42 approx 1.63 times 10^3$~K です。岩は、はじめの $1.65 times 10^3$~K より冷えています。
    #zu([1], fig-rock, [岩の温度（青）と融点（赤）。深さ 42 km で2本の線が出会う。破線は、もし融けなければたどる線。融けはじめたあとは、融点の線にそって上がる。])
    #kotae[深さ約 42 km（温度は約 $1.63 times 10^3$~K）。]

    #strong[(3)]　固体と液体が共存しているあいだ、岩の温度は、その深さの融点に決まります。だから、1 km 上がるごとに 5.41 K ずつ冷えます。熱を通さずに冷えるだけなら 0.39 K です。残りの $5.41 - 0.39 approx 5.0$~K 分の熱が、融解に使われます。

    エントロピーの収支で確かめます。1 kg のうち、割合 $dif x$ が新しく融けると、エントロピーは $(L \/ T) dif x$ 増えます。融けた分が少ないあいだは、残りの変化は固体の岩とほぼ同じなので
    $ c_P / T dif T - alpha / rho dif P + L / T dif x = 0 $
    です。$T \/ L$ をかけて $dif x$ について解くと、上の考え方と同じ形になります。
    $ dif x = c_P / L ((T alpha) / (rho c_P) dif P - upright(d) T) = c_P / L (-0.39 + 5.41) "K" approx (1.2 times 10^3 times 5.0) / (4.0 times 10^5) = 0.015 $
    #kotae[1 km 上がるごとに、約1.5%。]

    #strong[(4)]　(1) と図1から、岩の温度は、上がるあいだずっと下がり続けています。熱くなるところは、どこにもありません。融けはじめるのは、岩の融点が、岩の温度よりもずっと速く下がって、岩の温度に追いつくからです。

    融けはじめたあとも、岩は冷え続けます。融解に使われる熱は、外から来るのではなく、岩が冷えることで、岩の中から出てきます。
    #kotae[岩は、上がるにつれて冷えている。\ 「圧力が下がると、融点が、岩の温度より速く下がる。それが岩の温度と等しくなった深さで融けはじめる」が正しい。]
  ]
  #verify(
    unit: [$T alpha$ には単位がなく、$rho c_P$ は (kg/m³)(J/(kg·K)) $=$ J/(m³·K) $=$ Pa/K です。だから、$T alpha \/ (rho c_P)$ は K/Pa です。$c_P Delta T \/ L$ には単位がありません。],
    limit: [体膨張率を0とすると、岩は冷えずに上がります。それでも融点の線は下がるので、深さ $250 \/ 5.41 approx 46$~km で融けはじめます。断熱で冷えることは、融けはじめる深さを、4 km ほど浅くしているだけです。],
    number: [融けはじめてから 1 km 上がったところで、エネルギーを数えます。岩 1 kg が、同じ圧力で 5.0 K 冷えるときに出す熱は $1.2 times 10^3 times 5.0 = 6.0 times 10^3$~J です。これは 0.015 kg を融かす熱 $0.015 times 4.0 times 10^5 = 6.0 times 10^3$~J と合います。],
  )
  #pitfall[
    #slip([「上がると圧力の分の仕事をしてもらうので、温まる」と考える], [上がると、まわりの圧力が下がって、岩はふくらみます。仕事は、岩がまわりにするほうです。], [$(partial T \/ partial P)_S$ の式で、$alpha > 0$ なら符号は正です。圧力が下がれば、温度も下がります。])
    #slip([融けはじめたあとも、岩は 1 km あたり 0.39 K しか冷えないとする], [固体と液体が共存しているあいだは、温度は融点から離れられません。], [図1の破線をたどることになり、地表では、岩が融点より約 211 K も熱いのに固体のまま、という状態になります。])
  ]
  #further[
    (3) の割合をそのまま地表まで延ばすと、42 km で6割あまりが融けることになります。実際の岩はいくつもの鉱物の集まりで、決まった1つの融点をもたず、融けた分は先に抜けていきます。1種類の物質とみなす模型が使えるのは、融けはじめのあたりだけです。
  ]
]
