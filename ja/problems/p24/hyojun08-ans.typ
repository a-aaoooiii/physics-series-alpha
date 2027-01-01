#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：1年の変化の、深さごとの温度のずれ（平均からのずれを、地上の振れ幅で割ったもの）。ℓ = 2.24 m。
// 真夏 ωt = 0（赤）e^(−z/ℓ)cos(z/ℓ)、真冬 ωt = π（青の破線）はその符号を変えたもの。灰の点線は ±e^(−z/ℓ)
#let fig-soil = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 1.35
  let l = 2.24
  let st = (paint: c.sub, thickness: 0.5pt)
  let yb = -1.42 * sy
  line((0, 0), (9.2, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, yb), (9.6, yb), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, yb), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.66, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[深さ $z$（m）])
  content((0, 1.3 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[温度のずれ])
  for k in (2, 4, 6, 8) {
    line((k * sx, yb - 0.05), (k * sx, yb + 0.05), stroke: st)
    content((k * sx, yb - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (v, t) in ((1, [$1$]), (0, [$0$]), (-1, [$-1$])) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for s in (1, -1) {
    curve(z => (z * sx, s * sy * calc.exp(-z / l)), 0, 9.2, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  }
  curve(z => (z * sx, sy * calc.exp(-z / l) * calc.cos(z / l)), 0, 9.2, n: 160, stroke: (paint: c.red, thickness: 1.2pt))
  curve(z => (z * sx, -sy * calc.exp(-z / l) * calc.cos(z / l)), 0, 9.2, n: 160, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  content((0.42, 1.12 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[地上が真夏のとき])
  content((0.42, -1.12 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[地上が真冬のとき])
  content((3.1, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[振れ幅 $ee^(-z \/ ell)$])
  arr((7.03, 0.8), (7.03, 0.12), color: c.ink, w: 0.6pt, s: 0.35)
  content((7.03, 0.86), anchor: "south", lab(size: 8pt)[$pi ell approx 7.0$~m：季節が逆])
})

#solution([8], level: "hyojun", title: [地面の温度と、銅の中の磁場], aim: [マクスウェル方程式から拡散方程式を導き、表皮効果を「しみこむのに時間がかかること」として読み直すこと。まったく違う2つの現象を、同じ式で見積もること。], fuda: "24-7, 15-9", back: [第7節のよい導体と表皮の深さ、第15巻第9節の拡散方程式と広がる時間の見積もり])[
  #plan[
    磁場の回転から電流、電流から電場、電場の回転から磁場の時間変化、とたどると、$B$ だけの方程式になります。$partial bold(D) \/ partial t$ を落としたので、時間の微分は1回しか出てきません。これが拡散方程式の形です。形が同じなら、解も、広がる時間の見積もりも、$D$ を置きかえるだけで使い回せます。
  ]
  #solve[
    #strong[(1)]　磁場は $x$ 成分だけで、$z$ と $t$ だけによります。$bold(H) = bold(B) \/ mu$ なので、$op("rot") bold(H)$ で残るのは、$H_x$ を $z$ で微分する $y$ 成分だけです。
    $ (op("rot") bold(H))_y = (partial H_x) / (partial z) = 1 / mu (partial B) / (partial z) $
    これが $J_y = sigma E_y$ に等しいので、電場は $y$ 成分だけで
    $ E_y = 1 / (mu sigma) (partial B) / (partial z) $
    です。次に、$op("rot") bold(E) = -partial bold(B) \/ partial t$ の $x$ 成分を書きます。$E_z = 0$ なので
    $ (op("rot") bold(E))_x = (partial E_z) / (partial y) - (partial E_y) / (partial z) = -(partial E_y) / (partial z) = -(partial B) / (partial t) $
    です。$E_y$ を入れて、両辺の符号を変えると、$B$ だけの方程式になります。
    $ (partial B) / (partial t) = 1 / (mu sigma) (partial^2 B) / (partial z^2) $
    温度の拡散方程式と同じ形です。
    #kotae[$partial B \/ partial t = (1 \/ mu sigma) thin partial^2 B \/ partial z^2$。$D$ にあたるのは $1 \/ (mu sigma)$。]

    #strong[(2)]　$zeta = z \/ ell$ とおくと、$u = ee^(-zeta) cos(zeta - omega t)$ です。$t$ で微分すると
    $ (partial u) / (partial t) = omega ee^(-zeta) sin(zeta - omega t) $
    です。$z$ での微分は、$zeta$ での微分に $1 \/ ell$ をかけたものです。積の微分を1回すると
    $ (partial u) / (partial z) = -1 / ell ee^(-zeta) [cos(zeta - omega t) + sin(zeta - omega t)] $
    です。もう1回微分すると、$cos$ の項は打ち消し合い、$sin$ の項だけが残ります。
    $ (partial^2 u) / (partial z^2) &= 1 / ell^2 ee^(-zeta) [cos + sin] - 1 / ell^2 ee^(-zeta) [-sin + cos] \ &= 2 / ell^2 ee^(-zeta) sin(zeta - omega t) $
    （1行目の $cos$、$sin$ の中は、どれも $zeta - omega t$ です。）

    拡散方程式が成り立つには、$omega = 2 D \/ ell^2$ であればよく、これは $ell = sqrt(2 D \/ omega)$ そのものです。$z = 0$ では $u = cos(-omega t) = cos omega t$ で、表面の条件も満たします。

    導体では、$D$ を $1 \/ (mu sigma)$ に置きかえます。すると、$ell$ は表皮の深さそのものになります。
    $ ell = sqrt(2 / omega dot 1 / (mu sigma)) = sqrt(2 / (mu sigma omega)) = delta $
    #kotae[両辺がどちらも $omega ee^(-z \/ ell) sin(z \/ ell - omega t)$ になるので、たしかに解。$D = 1 \/ (mu sigma)$ とすると $ell = delta$。]

    #strong[(3)]　角振動数は、$2 pi$ を周期で割ったものです。1年の変化では
    $ omega = 6.28 / (3.15 times 10^7) approx 1.99 times 10^(-7) "rad/s", quad ell = sqrt((2 times 5.0 times 10^(-7)) / (1.99 times 10^(-7))) approx sqrt(5.0) approx 2.2 "m" $
    です。1日の変化では
    $ omega = 6.28 / (8.64 times 10^4) approx 7.27 times 10^(-5) "rad/s", quad ell = sqrt((1.0 times 10^(-6)) / (7.27 times 10^(-5))) approx sqrt(1.38 times 10^(-2)) approx 0.12 "m" $
    です。昼と夜の違いは、10 cm あまりの深さで弱まります。

    温度は、平均の値に、$u$ に比例する振れを足したものです（定数を足しても、拡散方程式の解のままです）。深さ $z$ の温度は、地上より位相が $z \/ ell$ だけ遅れます。地上と逆になるのは、遅れが $pi$ のときなので
    $ z = pi ell approx 3.14 times 2.24 approx 7.0 "m" $
    です。そこでの振れ幅は、地上の $ee^(-pi) approx 0.043$ 倍です（図1）。地上で上下に 10 ℃ ずつ変わっても、そこでは 0.4 ℃ ずつしか変わりません。
    #kotae[1年の変化で約 2.2 m、1日の変化で約 0.12 m。季節が逆になるのは深さ約 7.0 m で、振れ幅は地上の約 4%。]

    #strong[(4)]　$D$ にあたるのは $1 \/ (mu sigma)$ なので、時間は次のとおりです。
    $ L^2 / D = mu sigma L^2 = 4 pi times 10^(-7) times 6.0 times 10^7 times (1.0 times 10^(-2))^2 approx 7.5 times 10^(-3) "s" $
    約 8 ms です。真空の中の光が 1.0 cm 進む時間 $3.3 times 10^(-11)$~s の、およそ2億倍もかかります。

    真空の中では、変わる電場と変わる磁場が、互いを作りながら進みます。よい導体の中では、電場ができると、すぐに電流が流れます。この電流は、磁場の変化を打ち消す向きの磁場を作るので、変化はまず表側の近くだけに止められます。電流が抵抗で弱まると、そのぶんだけ、磁場の変化が奥へしみこみます。

    式で見ると、時間の微分が2回の波動方程式ではなく、1回の拡散方程式です。決まった速さで進む山はなく、しみこむ深さは時間の平方根に比例してしか伸びません。
    #kotae[約 8 ms。導体の中では、変化を打ち消す電流が流れ、それが弱まるにつれてしみこむだけなので、決まった速さで進む波にならない。]
  ]
  #zu([1], fig-soil, [1年の変化での、深さごとの温度のずれ（平均からのずれを、地上の振れ幅で割ったもの）。赤は地上が真夏のとき、青の破線は真冬のとき。深いほど弱く、遅れる。])
  #verify(
    unit: [$mu sigma$ の単位は (H/m)(S/m) です。H·S = s なので、$1 \/ (mu sigma)$ は m²/s で、熱拡散率と同じです。],
    limit: [$omega -> 0$ では $ell -> infinity$ です。ゆっくりした変化ほど深く入り、変わらない磁場は、銅を素通りします。],
    number: [$ell$ は周期の平方根に比例します。1年は365日なので、比は $sqrt(365) approx 19$ です。(3) の比 $2.24 \/ 0.117 approx 19$ と合います。],
    other: [(4) は、表皮の深さからも見積もれます。$delta$ が 1.0 cm になる振動数は約 42 Hz、その周期は約 24 ms です。それより速い変化は裏まで届きにくいので、数 ms から数十 ms という大きさは、もっともらしい値です。],
  )
  #pitfall[
    #slip([1年は1日の365倍だから、1年の変化は365倍深くまで届くとする], [$ell$ は周期ではなく、周期の平方根に比例します。], [$0.117 times 365 approx 43$~m となり、$ell = sqrt(2 D \/ omega)$ に直接入れた 2.2 m と合いません。])
    #slip([$omega$ のところに、振動数 $f$（1 ÷ 周期）をそのまま入れる], [$cos omega t$ の $omega$ は角振動数で、$2 pi f$ です。], [季節が逆になる深さが、約 7 m ではなく約 18 m と出ます（$ell approx 5.6$~m）。$z = 0$ の $cos omega t$ が、1年でちょうど1周期になっているかを確かめると気づけます。])
  ]
  #further[
    地下 10 m ほどでは、温度は1年を通してほとんど変わりません。深い井戸の水が、夏は冷たく、冬は温かく感じられるのはこのためです。表面の温度が勝手な形で変わるときの解き方は、第26巻第2節「拡散方程式を解く」で学びます。
  ]
]
