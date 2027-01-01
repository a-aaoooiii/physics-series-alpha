#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 電子が受ける横向きの電場のパルス。横 Vt/b、縦 E_⊥÷(e/4πε0b²)：γ/(1+γ²u²)^{3/2}（γ=1 と γ=2.5）。面積はどちらも2
// 右 もらうエネルギー（(1) の答え）を距離 b の関数として、両方とも対数の目盛りで：b_min と b_max で区切る
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  let pl(g, u) = g / calc.pow(1 + g * g * u * u, 1.5)
  line((-2.6 * sx, 0), (2.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.8 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 2.9), anchor: "south", lab(size: 8pt, fill: c.sub)[横向きの電場])
  curve(u => (u * sx, pl(1.0, u) * sy), -2.5, 2.5, n: 120, stroke: (paint: c.green, thickness: 1.3pt, dash: "dashed"))
  curve(u => (u * sx, pl(2.5, u) * sy), -2.5, 2.5, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.32, 2.2), anchor: "west", lab(size: 8pt, fill: c.blue)[速い（$gamma = 2.5$）])
  content((0.95 * sx, 0.62), anchor: "west", lab(size: 8pt, fill: c.green)[遅い（$gamma approx 1$）])
  // 右
  let ox = 4.7
  let h = 2.5
  line((ox - 0.1, 0), (ox + 4.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.1), (ox, h + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 4.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$b$])
  content((ox, h + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[1個のもらうエネルギー])
  rect((ox + 0.85, 0), (ox + 3.45, h), fill: c.orange-l, stroke: none)
  line((ox + 0.85, 0), (ox + 0.85, h), stroke: (paint: c.orange, thickness: 0.9pt))
  line((ox + 3.45, 0), (ox + 3.45, h), stroke: (paint: c.orange, thickness: 0.9pt))
  line((ox + 0.45, 2.42), (ox + 4.0, 0.29), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dotted"))
  line((ox + 0.1, 2.18), (ox + 0.85, 2.18), stroke: (paint: c.blue, thickness: 1.4pt))
  line((ox + 0.85, 2.18), (ox + 3.45, 0.62), stroke: (paint: c.blue, thickness: 1.4pt))
  content((ox + 0.85, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$b_"min"$])
  content((ox + 3.45, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$b_"max"$])
  content((ox + 0.98, 0.78), anchor: "west", lab(size: 8pt, fill: c.blue)[$1 \/ b^2$ に比例])
})

#solution([3], level: "hatten", title: [速い粒子は、通り道にどれだけエネルギーを残すか], aim: [短い時間の力を力積で扱い、限りなく大きくなる足し算の両端を、物理の理由で区切って見積もること。], fuda: "31-5, 31-6, 28-5", back: [第6節の動く点電荷の電場と短いパルス、第5節の電磁場の変換、第28巻第5節の古典電子半径])[
  #plan[
    電子は、短い時間だけ電場を受けます。動かないうちに力が終わるので、力を時間で足した力積が、そのまま電子の運動量になります。

    足し算の両端は、「(1) の考えが、どこで使えなくなるか」で決めます。遠い電子では、力の続く時間が長くなり、ばねにつながれた電子がゆっくり押されて戻るだけになります。近い電子では、(1) の答えが、もらえるエネルギーの上限をこえます。
  ]
  #solve[
    #strong[(1)]　粒子が進む向きに $x$ 軸をとり、電子に最も近づく時刻を $t = 0$ とします。止まった電荷の電場をローレンツ変換すると、速さ $V$ で動く電荷が、道すじから距離 $b$ の点につくる電場の、道すじに垂直な成分は
    $ E_perp = e / (4 pi epsilon_0) (gamma b) / (gamma^2 V^2 t^2 + b^2)^(3 \/ 2) $
    です。道すじに平行な成分は、近づくときと遠ざかるときで向きが逆なので、時間で足すと打ち消し合います。粒子は磁場もつくりますが、電子はほとんど動かないので、磁場の力は無視できます。

    力の大きさ $e E_perp$ を時間で足します。$gamma V t = b tan w$ とおくと、分母のかっこの中は $b^2 \/ cos^2 w$、$dif t$ は $(b \/ (gamma V)) dif w \/ cos^2 w$ になるので
    $ integral_(-infinity)^infinity (gamma b) / (gamma^2 V^2 t^2 + b^2)^(3 \/ 2) dif t = 1 / (b V) integral_(-pi \/ 2)^(pi \/ 2) cos w dif w = 2 / (b V) $
    です。置きかえで出た $1 \/ gamma$ と、電場にあった $gamma$ が、ちょうど約分されます。電子のもらう運動量 $p$ は
    $ p = (2 e^2) / (4 pi epsilon_0 b V) $
    で、$gamma$ を含みません。運動エネルギーは $p^2 \/ (2 m)$ です。$e^2 \/ (4 pi epsilon_0) = r_upright(e) m c^2$ と $V = beta c$ を入れると、次のとおりです。
    $ p^2 / (2 m) = 1 / (2 m) ((2 r_upright(e) m c^2) / (b beta c))^2 = (2 r_upright(e)^2 m c^2) / (beta^2 b^2) $

    粒子が光に近い速さで動くと、電場は $gamma$ 倍に強くなりますが、続く時間が $1 \/ gamma$ 倍に短くなります（図1の左）。力積では打ち消し合い、残るのは、$V$ が大きいほど短い時間で通りすぎるという $1 \/ beta^2$ だけです。

    #kotae[$2 r_upright(e)^2 m c^2 \/ (beta^2 b^2)$。電場が $gamma$ 倍になる分と、続く時間が $1 \/ gamma$ 倍になる分が打ち消し合い、$gamma$ は現れない。]

    #strong[(2)]　#strong[足し算の形]　粒子が単位長さ進むあいだに、距離 $b$ から $b + dif b$ のあいだにある電子の数は、円筒の殻の体積 $2 pi b dif b$ に $N$ をかけたものです。(1) の答えをかけて足すと、単位長さあたりのエネルギーは
    $ integral_(b_"min")^(b_"max") (2 r_upright(e)^2 m c^2) / (beta^2 b^2) N 2 pi b dif b = (4 pi N r_upright(e)^2 m c^2) / beta^2 ln b_"max" / b_"min" $
    です。$b_"min" -> 0$ でも $b_"max" -> infinity$ でも、対数が限りなく大きくなります。

    #strong[遠くの端]　距離 $b$ の電子が力を受ける時間は、(1) の式の $gamma V t$ が $b$ と同じくらいのあいだなので、およそ $b \/ (gamma V)$ です。これが $1 \/ omega_0$ より短ければ、電子は、ばねに引き戻される前にたたかれ、自由な電子と同じようにエネルギーをもらいます。ずっと長ければ、ゆっくり押されて、ゆっくり戻るだけで、何も残りません。境目は、2つの時間が等しくなるところです。
    $ b_"max" / (gamma V) = 1 / omega_0 quad "より" quad b_"max" = (gamma V) / omega_0 $

    #strong[近くの端]　(1) の答えは $b$ が小さいほど大きくなりますが、もらえるエネルギーは $2 gamma^2 beta^2 m c^2$ をこえません。境目は、2つが等しくなるところです。
    $ (2 r_upright(e)^2 m c^2) / (beta^2 b_"min"^2) = 2 gamma^2 beta^2 m c^2 quad "より" quad b_"min" = r_upright(e) / (gamma beta^2) $
    これより内側の電子は、1個あたり上限までしか受けとりません。数は単位長さあたり $N pi b_"min"^2$ 個なので、合計は $2 pi N r_upright(e)^2 m c^2 \/ beta^2$ 以下です。対数に $1 \/ 2$ を足すことにしかならず、見積もりでは無視できます。

    #strong[まとめる]　2つの比は $b_"max" \/ b_"min" = gamma^2 beta^2 V \/ (r_upright(e) omega_0) = gamma^2 beta^3 c \/ (r_upright(e) omega_0)$ なので、次のとおりです。
    $ (4 pi N r_upright(e)^2 m c^2) / beta^2 ln (gamma^2 beta^3 c) / (r_upright(e) omega_0) $

    #zu([1], fig1, [左：電子が受ける横向きの電場。速い粒子では、高くて細いパルスになるが、曲線の下の面積は同じ。右：1個の電子がもらうエネルギー（縦も横も、目盛りは10倍ごとに等間隔）。橙の範囲だけを足す。])

    端の決め方が2倍ずれても、対数の値は $ln 2 approx 0.7$ しか変わりません。(3) の対数は7から16なので、答えの変化は1割くらいまでです。

    #strong[(1) の仮定は、近くの端でも使えるか]　(1) では、電子のもらう速さが $c$ よりずっと遅いとしました。(1) の $p$ が $m c$ より小さいのは $b > 2 r_upright(e) \/ beta$、つまり $b_"min"$ の $2 gamma beta$ 倍より外側だけです。$beta = 0.96$ では約7倍なので、それより内側では、この仮定が成り立ちません。それでも、運動エネルギーを $sqrt(p^2 c^2 + m^2 c^4) - m c^2$ に替えて足し直すと、対数が16から約1減るだけなので、答えの変化は1割より小さくなります。

    #kotae[$b_"max" = gamma V \/ omega_0$（力の続く時間が $1 \/ omega_0$ になるところ）、\ $b_"min" = r_upright(e) \/ (gamma beta^2)$（もらえる上限になるところ）。\
    単位長さあたり $(4 pi N r_upright(e)^2 m c^2 \/ beta^2) ln (gamma^2 beta^3 c \/ (r_upright(e) omega_0))$。]

    #strong[(3)]　共通の係数を先に計算します。
    $ 4 pi N r_upright(e)^2 m c^2 &= 4 pi times 3.3 times 10^29 times (2.8 times 10^(-15))^2 times 0.51 "MeV/m" \
      &approx 17 "MeV/m" = 0.17 "MeV/cm" $
    対数の中の $c \/ (r_upright(e) omega_0)$ は $3.0 times 10^8 \/ (2.8 times 10^(-15) times 1.1 times 10^17) = 9.7 times 10^5$ です。

    #strong[$beta = 0.96$]　$gamma^2 = 1 \/ (1 - 0.9216) = 12.8$、$gamma^2 beta^3 = 11.3$ なので、対数の中は $1.1 times 10^7$ です。$ln (1.1 times 10^7) approx 7 times 2.3 + 0.1 approx 16$ から
    $ 0.17 / 0.92 times 16 "MeV/cm" approx 3 "MeV/cm" $
    です。丸めずに計算すると 2.9 MeV/cm です。

    #strong[$beta = 0.10$]　$gamma^2$ は 1.01 で、$gamma^2 beta^3 = 1.0 times 10^(-3)$ なので、対数の中は $9.8 times 10^2$ です。$ln (9.8 times 10^2) approx 3 times 2.3 = 6.9$ から
    $ 0.17 / 0.010 times 6.9 "MeV/cm" approx 1.2 times 10^2 "MeV/cm" $
    です。丸めずに計算すると $1.1 times 10^2$~MeV/cm で、$beta = 0.96$ のときの約40倍です。

    #strong[遅い粒子ほど多く残す理由]　遅い粒子は、電子のそばを通りすぎるのに時間がかかります。力積は $1 \/ V$ に比例し、エネルギーはその2乗なので、$1 \/ beta^2$ に比例して大きくなります。

    #strong[光の速さに近づくと、ゆっくり増える理由]　$V$ は $c$ をこえないので、力積はもう小さくなりません。いっぽう、$gamma$ は増え続けます。パルスが短くなるので、より遠くの電子にもエネルギーが届き（$b_"max"$ が $gamma$ に比例）、近くの電子がもらえる上限も大きくなります（$b_"min"$ が $1 \/ gamma$ に比例）。ただし、どちらも対数の中なので、$gamma$ が10倍になっても、対数は $2 ln 10 = 4.6$ 増えるだけです。

    #kotae[$beta = 0.96$ で約 2.9 MeV/cm、$beta = 0.10$ で約 $1.1 times 10^2$~MeV/cm。\ 遅いほど力の続く時間が長いので多く残す。光の速さの近くでは、$gamma$ とともに、エネルギーの届く範囲が両端へ広がるので、対数の分だけゆっくり増える。]
  ]
  #verify(
    unit: [$N r_upright(e)^2 m c^2$ は (1/m³)(m²)(J) = J/m で、単位長さあたりのエネルギーです。$c \/ (r_upright(e) omega_0)$ は (m/s)/(m·(1/s)) で、単位がありません。],
    limit: [$beta << 1$ では $gamma -> 1$ で、対数の中は $V^3 \/ (c^2 r_upright(e) omega_0)$ になります。$c^2 r_upright(e) = e^2 \/ (4 pi epsilon_0 m)$ なので $c$ は消え、相対論を使わない計算と同じ答えになります。],
    number: [$beta = 0.96$ では $b_"max" = 9.4 times 10^(-9)$~m、$b_"min" = 8.5 times 10^(-16)$~m で、足す範囲は7けたにわたります。粒子が陽子（静止エネルギー 938~MeV）なら、運動エネルギーは約 $2.4 times 10^3$~MeV で、1 cm で失うのはその約0.1%です。速さがほとんど変わらないという仮定と合います。$beta = 0.10$ の陽子は 4.7~MeV しかないので、$1.1 times 10^2$~MeV/cm は、1 cm よりずっと短い距離での割合として読みます。],
  )
  #pitfall[
    #slip([電場が $gamma$ 倍強いから、もらうエネルギーは $gamma^2$ 倍になるとする], [力の強さだけを見て、続く時間が $1 \/ gamma$ 倍になることを忘れています。], [$beta = 0.96$ で約13倍の 37~MeV/cm になります。電場を時間で足した値を、$gamma = 1$ の場合と比べると気づけます。])
    #slip([遠くの端を、となりの電子までの距離 $N^(-1 \/ 3) approx 1.4 times 10^(-10)$~m にする], [電場は、となりの電子の先にも届きます。どこまで足すかを決めるのは、電子の間隔ではなく、力の続く時間です。], [$beta = 0.96$ で対数が 12 に減り、約 2.2~MeV/cm になります。その距離で力の続く時間は約 $1.4 times 10^(-19)$~s で、$1 \/ omega_0 = 9.1 times 10^(-18)$~s よりずっと短く、まだエネルギーが残るはずだと気づけます。])
    #slip([円筒の殻の体積 $2 pi b dif b$ の $b$ を落として、$integral dif b \/ b^2$ を計算する], [遠い電子ほど、殻の中の数が多いことを忘れています。], [近くの端だけで決まる答えになり、遠くの端が要らなくなります。単位も J/m にならないので、気づけます。])
  ]
  #further[
    止まる直前の粒子は、$1 \/ beta^2$ のために、短い距離でまとめてエネルギーを残します。陽子を使うがんの治療では、この性質を利用して、体の奥の決まった深さにエネルギーを集めます。
  ]
]
