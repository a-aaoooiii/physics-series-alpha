#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：軸の上の B/(μ0M)（青の実線）と H/M（橙の破線）。横軸は z/a。ℓ = 0.75a。磁石の中（灰色の帯）で H = B − 1
#let fig-bh = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.6, 2.6)
  let l = 0.75
  let st = (paint: c.sub, thickness: 0.5pt)
  let b(z) = 0.5 * ((z + l) / calc.sqrt((z + l) * (z + l) + 1) - (z - l) / calc.sqrt((z - l) * (z - l) + 1))
  rect((-l * sx, -0.72 * sy), (l * sx, 0.78 * sy), fill: c.gray-l, stroke: none)
  line((-2.7 * sx, 0), (2.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75 * sy), (0, 0.88 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z \/ a$])
  for (k, tx) in ((-2, [$-2$]), (-1, [$-1$]), (1, [$1$]), (2, [$2$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for (y, tx) in ((0.6, [$0.60$]), (-0.4, [$-0.40$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
  }
  content((0.1, 0.6 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$0.60$])
  content((0.1, -0.4 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$-0.40$])
  curve(z => (z * sx, b(z) * sy), -2.6, 2.6, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  let hs = (paint: c.orange, thickness: 1.6pt, dash: "dashed")
  curve(z => (z * sx, (b(z) - 1) * sy), -l, l, n: 60, stroke: hs)
  curve(z => (z * sx, b(z) * sy), l, 2.6, n: 60, stroke: hs)
  curve(z => (z * sx, b(z) * sy), -2.6, -l, n: 60, stroke: hs)
  for sg in (-1, 1) {
    line((sg * l * sx, (b(l) - 1) * sy), (sg * l * sx, b(l) * sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
    circle((sg * l * sx, b(l) * sy), radius: 0.05, fill: c.blue, stroke: none)
    circle((sg * l * sx, (b(l) - 1) * sy), radius: 0.05, fill: c.orange, stroke: none)
  }
  content((l * sx + 0.1, b(l) * sy + 0.04), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$0.42$])
  content((l * sx + 0.1, (b(l) - 1) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$-0.58$])
  content((-2.6 * sx, 0.62 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[実線：$B \/ (mu_0 M)$])
  content((-2.6 * sx, -0.5 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[破線：$H \/ M$])
  content((0, 0.88 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[灰色は磁石の中])
})

#solution([7], level: "hyojun", title: [棒磁石の中で、$B$ と $H$ は逆を向く], aim: [磁化電流から $bold(B)$ を先に求め、$bold(H) = bold(B) \/ mu_0 - bold(M)$ で $bold(H)$ に直すこと。端での跳びと循環から、$bold(H)$ が中で逆を向くことを納得すること。], fuda: "22-6, 22-7, 19-5", back: [第6節の磁化電流、第7節の磁場の強さ H とその循環、第19巻第5節の円電流を並べたソレノイド])[
  #plan[
    「自由な電流がないから $bold(H) = bold(0)$」とは言えません。そこで、すべての電流（ここでは磁化電流）で決まる $bold(B)$ を先に求めます。側面の磁化電流は、巻き数の多い短いソレノイドと同じなので、円電流の磁場を積分すれば、軸の上の $bold(B)$ が出ます。

    そのあとで $H = B \/ mu_0 - M$（中）と $H = B \/ mu_0$（外）を使います。(4) では、$B$ の積分に $M$ の分を引いて、$H$ の積分を作ります。
  ]
  #solve[
    #strong[(1)]　磁化は一様なので $op("rot") bold(M) = bold(0)$ で、内部に磁化電流はありません。端の面では、法線が $bold(M)$ と平行なので、$bold(M) times hat(bold(n)) = bold(0)$ です。側面では、法線が軸から外向きなので、$bold(M) times hat(bold(n))$ の大きさは $M$ です。向きは、$bold(M)$ と右手の関係で、側面を軸のまわりに回る向きです。

    側面のうち、$z'$ と $z' + dif z'$ のあいだの帯には、電流 $M dif z'$ が流れています。これは半径 $a$ の円電流です。軸の上の点 $z$ までの、軸にそった距離は $abs(z' - z)$ なので、与えられた式から、すべての帯の磁場を足すと
    $ B(z) = (mu_0 M a^2) / 2 integral_(-ell)^ell (dif z') / (a^2 + (z' - z)^2)^(3\/2) $
    です。$u = z' - z$ とおくと、$dif u = upright(d) z'$ で、$u$ は $-ell - z$ から $ell - z$ まで動きます。与えられた微分の式から、積分は $u \/ (a^2 sqrt(a^2 + u^2))$ の端の値の差です。
    $ B(z) = (mu_0 M) / 2 ((ell - z) / sqrt((ell - z)^2 + a^2) - (-ell - z) / sqrt((ell + z)^2 + a^2)) $
    2つの項の順を入れかえて、$ell - z = -(z - ell)$ と書き直すと、示す式になります。
    #kotae[磁化電流は側面だけを、$bold(M)$ と右手の関係の向きに、長さあたり $M$ で流れる。\ 円電流 $M dif z'$ の磁場を $-ell$ から $ell$ まで足して、示せた。]

    #block[#set par(justify: false);#strong[(2)]　真ん中（$z = 0$）では、2つの項が等しくなります。$ell = (3\/4) a$ のとき $sqrt(ell^2 + a^2) = (5\/4) a$ なので]
    $ B(0) = mu_0 M ell / sqrt(ell^2 + a^2) = mu_0 M (3\/4) / (5\/4) = 0.60 mu_0 M $
    です。端の面（$z = ell$）では、2つ目の項が0になります。1つ目の項に $2 ell = (3\/2) a$ を入れます。
    $ B(ell) = (mu_0 M) / 2 (2 ell) / sqrt((2 ell)^2 + a^2) = (mu_0 M) / 2 (3\/2) / sqrt(13\/4) = 3 / (2 sqrt(13)) mu_0 M approx 0.42 mu_0 M $

    次に、$H = B \/ mu_0 - M$ で磁場の強さに直します。$M$ を引くのは、磁石の中だけです。真ん中の $H$ は、$0.60 M - M = -0.40 M$ です。

    端の面では、$B$ の式は中と外で同じなので、$B$ は跳びません。$H$ は、すぐ内側では $0.42 M - M = -0.58 M$、すぐ外側では $M$ を引かないので $+0.42 M$ です。$H$ の跳びは、ちょうど $M$ です。
    #kotae[$B$ は、真ん中で $0.60$ 倍、端の面で約 $0.42$ 倍。\ $H$ は、真ん中で $-0.40$ 倍、すぐ内側で約 $-0.58$ 倍、すぐ外側で約 $+0.42$ 倍。]

    #strong[(3)]　$B(z)$ は $z$ を $-z$ に変えても同じ値で、真ん中でいちばん大きく、遠くで0に近づきます。$H \/ M$ は、磁石の外では $B \/ (mu_0 M)$ と重なり、中では、それを1だけ下げたものです。(2) の値を目印にして描くと、図2になります。
    #kotae[図2。$B$ はなめらかにつながる山形、$H$ は端の面で $M$ だけ跳び、中で負になる。]

    #zu([2], fig-bh, [$ell = (3\/4) a$ の磁石の、軸の上の $B \/ (mu_0 M)$（青の実線）と $H \/ M$（橙の破線）。外では2つが重なる。端の面で $B$ はつながり、$H$ は1だけ跳ぶ。$H$ のグラフの、軸より上の面積と下の面積は等しい。])

    #strong[(4)]　まず、$B$ を大きな $Z$ について $-Z$ から $Z$ まで積分します。$(z + ell) \/ sqrt((z + ell)^2 + a^2)$ の原始関数は $sqrt((z + ell)^2 + a^2)$、もう1つの項も同じ形なので
    $ integral_(-Z)^Z B dif z = (mu_0 M) / 2 lr([sqrt((z + ell)^2 + a^2) - sqrt((z - ell)^2 + a^2)])_(-Z)^Z $
    です。$Z$ がとても大きいと、$sqrt((Z + ell)^2 + a^2)$ は $Z + ell$ に、$sqrt((Z - ell)^2 + a^2)$ は $Z - ell$ に限りなく近づきます。かっこの中は、上の端で $2 ell$、下の端で $-2 ell$ に近づくので
    $ integral_(-infinity)^infinity B dif z = (mu_0 M) / 2 (2 ell - (-2 ell)) = 2 ell mu_0 M $
    です。$H$ は、$B \/ mu_0$ から、磁石の中（長さ $2 ell$）だけ $M$ を引いたものです。したがって、$H$ の積分は0になります。
    $ integral_(-infinity)^infinity H dif z = 2 ell M - M times 2 ell = 0 $

    循環で考えます。軸の上を遠くまで進み、大きな半円を通って戻る閉じた道をとります。遠くの磁場は距離の3乗に反比例して弱まり、半円の長さは距離に比例するので、半円に沿う線積分は0に近づきます。自由な電流がないので、$bold(H)$ の循環は0です。だから、軸にそった積分も0になります。

    磁石の外の軸の上では、$bold(H) = bold(B) \/ mu_0$ は $+z$ の向きなので、外の部分の積分は正です。合計を0にするには、中の部分の積分が負でなければなりません。だから、$bold(H)$ は磁石の中で $bold(M)$ と逆を向くのです。軸の上では、(1) の式のかっこの中が2より小さいので $B < mu_0 M$ で、中のどの点でも $H < 0$ です。
    #kotae[$integral B dif z = 2 ell mu_0 M$ なので、$integral H dif z = 2 ell M - 2 ell M = 0$。\ 外では $bold(H)$ が $+z$ の向きなので、循環が0になるには、中で逆を向くしかないから。]

    #strong[(5)]　真ん中では
    $ H(0) = B(0) / mu_0 - M = -M (1 - ell / sqrt(ell^2 + a^2)) $
    です。長くすると（$ell \/ a -> infinity$）、$ell \/ sqrt(ell^2 + a^2)$ は1に近づくので、$H$ は0に近づきます。短くすると（$ell \/ a -> 0$）、$ell \/ sqrt(ell^2 + a^2)$ は0に近づくので、$H$ は $-M$ に近づきます。
    #kotae[長い棒では0、うすい円板では $-M$ に近づく。]
  ]
  #verify(
    unit: [$M$ と $H$ はどちらも A/m です。$mu_0 M$ は $"T·m/A" times "A/m" = "T"$ で、$B$ の単位になります。],
    limit: [(5) の長い棒は $B = mu_0 M$、$H = 0$ で、長いソレノイドの中の磁場と同じです。うすい円板は $B = 0$、$H = -M$ で、面に垂直に分極した広い板の電場 $-bold(P) \/ epsilon_0$ を置きかえたものと合います。],
    number: [遠くの点 $z = 10 a$ でも確かめます。(1) の式の値は、約 $7.47 times 10^(-4) mu_0 M$ です。一方、磁石全体を、磁気モーメント $m = 2 ell pi a^2 M$ の双極子とみると、軸の上の磁場は $mu_0 m \/ (2 pi z^3) = 7.50 times 10^(-4) mu_0 M$ です。ほぼ同じ値になります。],
  )
  #pitfall[
    #slip([(2) で、中の磁場を $B = mu_0 M$、$H = 0$ とする], [これは、限りなく長い円柱の結果です。この磁石は、長さが直径の $3 \/ 4$ しかありません。], [真ん中の $B$ が $1.0 mu_0 M$ となり、$0.60 mu_0 M$ と合いません。$H$ が中で0なら、外の正の積分が残るので、(4) の合計が0になりません。])
    #slip([「外では N極から S極へ向くので、磁石の中の $bold(B)$ も同じように逆を向く」とする], [中で逆を向くのは $bold(H)$ で、$bold(B)$ ではありません。$bold(B)$ の流線は閉じていて、中を $bold(M)$ の向きに通ります。], [端の面で、$bold(B)$ の法線成分は跳ばずにつながります。すぐ外で $+0.42 mu_0 M$ なら、すぐ内側でも $+0.42 mu_0 M$ です。])
    #slip([(5) で「長い磁石ほど磁化電流の合計が大きいので、中の $H$ も大きくなる」とする], [大きくなって $mu_0 M$ に近づくのは $B$ です。$H$ は、そこから $M$ を引いた残りです。], [$H(0) = -M (1 - ell \/ sqrt(ell^2 + a^2))$ で $ell$ を大きくすると、かっこの中が0に近づくことを確かめます。])
  ]
  #further[
    一様に磁化した球の中では、$H = -M \/ 3$ です。円柱の真ん中で同じ値になるのは $ell \/ sqrt(ell^2 + a^2) = 2 \/ 3$、つまり $ell = 2 a \/ sqrt(5) approx 0.89 a$ のときです。長さが直径の約 0.89 倍の、球に近いずんぐりした円柱です。磁石を細長く作ると、中で逆を向く $H$ が弱くなり、磁化を保ちやすくなります。
  ]
]
