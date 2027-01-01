#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：エネルギーの地図。電場（青、下向き）、磁場（緑、紙面の表から裏）、S（赤、右向き）と、3つの閉じた面（紫の破線）
#let fig-k06a = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (X, h) = (4.0, 0.8)
  let ot(p, r: 0.1) = {
    let (x, y) = p
    let e = r * 0.68
    circle(p, radius: r, fill: white, stroke: (paint: c.green, thickness: 0.8pt))
    line((x - e, y - e), (x + e, y + e), stroke: (paint: c.green, thickness: 0.8pt))
    line((x - e, y + e), (x + e, y - e), stroke: (paint: c.green, thickness: 0.8pt))
  }
  rect((-X, -h), (-X + 0.35, h), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  rect((X - 0.35, -h), (X, h), fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  line((-X, h), (X, h), stroke: (paint: c.ink, thickness: 2.6pt))
  line((-X, -h), (X, -h), stroke: (paint: c.ink, thickness: 2.6pt))
  for xx in (-2.45, 0, 2.45) {
    arr((xx - 0.42, h - 0.1), (xx - 0.42, -h + 0.1), color: c.blue, w: 0.9pt, s: 0.45)
    ot((xx, h - 0.28))
    arr((xx - 0.22, -0.1), (xx + 0.62, -0.1), color: c.red, w: 1.4pt, s: 0.6)
  }
  content((-0.5, 0.05), anchor: "east", lab(fill: c.blue)[$bold(E)$])
  content((0.16, h - 0.28), anchor: "west", lab(fill: c.green)[$bold(B)$])
  content((0.2, -0.2), anchor: "north", lab(fill: c.red)[$bold(S)$])
  let ds = (paint: c.purple, thickness: 1pt, dash: "dashed")
  rect((-X - 0.25, -h - 0.25), (-X + 0.75, h + 0.25), stroke: ds)
  rect((-1.15, -h - 0.25), (1.15, h + 0.25), stroke: ds)
  rect((X - 0.75, -h - 0.25), (X + 0.25, h + 0.25), stroke: ds)
  content((-X + 0.25, h + 0.32), anchor: "south", lab(size: 8pt, fill: c.purple)[出ていく：$V I$])
  content((0, h + 0.32), anchor: "south", lab(size: 8pt, fill: c.purple)[入る $V I$、出る $V I$])
  content((X - 0.25, h + 0.32), anchor: "south", lab(size: 8pt, fill: c.purple)[入ってくる：$V I$])
  content((-X + 0.25, -h - 0.38), anchor: "north", lab(size: 8pt)[$bold(J) dot bold(E) < 0$])
  content((0, -h - 0.38), anchor: "north", lab(size: 8pt)[$bold(J) dot bold(E) = 0$])
  content((X - 0.25, -h - 0.38), anchor: "north", lab(size: 8pt)[$bold(J) dot bold(E) > 0$])
})

#solution([6], level: "kihon", title: [電池から抵抗まで、エネルギーの地図を描く], aim: [エネルギーが、電池から湧き出し、帯のあいだの空間を通って、抵抗に吸い込まれるようすを、閉じた面の出入りで勘定すること。], fuda: "21-4, 19-8", back: [第4節のポインティングの定理、第19巻の面電流の磁場])[
  #plan[2枚の帯を、逆向きの電流が流れる2枚の広い面とみなして、磁場を足します。電場は、2枚の帯の電位差を間隔で割れば出ます。向きは、図の上で右ねじを使って決めます。

  出ていくエネルギーは、$bold(S)$ が通る断面の面積 $w d$ をかけて求め、$bold(J) dot bold(E)$ の体積積分と比べます。]
  #solve[
    #strong[(1)]　帯の抵抗は0なので、静電ポテンシャルは、上の帯のどこでも電池の正の極と同じで、下の帯のどこでも負の極と同じです。あいだの電場は一様で、電位差 $V$ を間隔 $d$ で割って $E = V \/ d$ です。向きは、静電ポテンシャルの高い上の帯から下の帯へ、下向きです。

    磁場は、2枚の帯の分を足します。幅 $w$ に電流 $I$ が流れるので、面電流密度は $K = I \/ w$ で、1枚の磁場の大きさは $mu_0 I \/ (2 w)$ です。上の帯の電流は右向きなので、右ねじの向きから、帯の下側では、紙面の表から裏への向きです。下の帯の電流は左向きで、帯の上側では、やはり紙面の表から裏への向きです。帯のあいだでは2つが同じ向きなので、足して $B = mu_0 I \/ w$ になります。

    $bold(E)$ から $bold(B)$ へ右ねじを回すと、ねじは右へ進みます。$bold(E)$ と $bold(B)$ は垂直なので、大きさは次のとおりです。
    $ S = (E B) / mu_0 = 1 / mu_0 times V / d times (mu_0 I) / w = (V I) / (w d) $
    #kotae[$E = V \/ d$（下向き）、$B = mu_0 I \/ w$（紙面の表から裏）、$S = V I \/ (w d)$（右向き）。]

    #zu([2], fig-k06a, [エネルギーの地図。電場（青）、磁場（緑）、ポインティングベクトル（赤）と、3つの閉じた面（紫の破線）。])

    #strong[(2)]　$bold(S)$ が通るのは、帯のあいだの、面積 $w d$ の断面だけです。1つの断面を通るエネルギーは、毎秒 $S times w d = V I$ です。
    - 電池の板を囲む面：右側の断面から $V I$ が出ていきます。ほかからの出入りはないので、出ていくエネルギーは毎秒 $V I$ です。
    - 帯の途中を囲む面：左の断面から $V I$ が入り、右の断面から $V I$ が出るので、差し引き0です。
    - 抵抗の板を囲む面：左の断面から $V I$ が入るだけなので、出ていくエネルギーは毎秒 $-V I$ です。

    $bold(J) dot bold(E)$ と比べます。板の厚さを $delta$ とすると、板を通る電流密度の大きさは $I \/ (w delta)$、電場は $V \/ d$、体積は $w d delta$ なので、体積積分の大きさは、どちらの板でも
    $ I / (w delta) times V / d times w d delta = V I $
    です。抵抗の板では、電流も電場も下向きなので、$bold(J) dot bold(E)$ は正です。電池の板では、電流は、電場に逆らって上へ流れるので、負です。帯の中では、抵抗が0なので電場が0で、$bold(J) dot bold(E) = 0$ です。符号を変えると、上の3つの答えと合います。
    #kotae[電池の板から $V I$、帯の途中から0、抵抗の板から $-V I$（毎秒）。\ $bold(J) dot bold(E)$ は、電池で負、帯で0、抵抗で正なので、合っている。]

    #strong[(3)]　電池の向きを逆にすると、2枚の帯の静電ポテンシャルの高低が入れかわるので、$bold(E)$ は逆向きになります。電流も逆向きになるので、$bold(B)$ も逆向きになります。$bold(S)$ は2つの外積なので、負の符号が2回かかって、もとの向きのままです。
    $ 1 / mu_0 (-bold(E)) times (-bold(B)) = 1 / mu_0 bold(E) times bold(B) $

    交流では、電源の向きが、くり返し入れかわります。抵抗の板では、電流はいつも電圧と同時に向きを変えるので、$bold(E)$ と $bold(B)$ は、いつも一緒に逆になります。だから、$bold(S)$ はどの時刻でも抵抗のほうを向き、エネルギーは行ったり来たりしません。電流が往復することと、エネルギーが一方向に進むことは、矛盾しません。
    #kotae[$bold(E)$ と $bold(B)$ は逆向き、$bold(S)$ はそのまま。交流でも、抵抗では電圧と電流が同時に\ 向きを変えるので、$bold(E)$ と $bold(B)$ が一緒に逆になり、$bold(S)$ はいつも抵抗のほうを向く。]
  ]
  #verify(
    limit: [抵抗の板の抵抗をとても大きくすると、$I$ は0に近づきます。$B$ も $S$ も0に近づき、帯は、充電されたままのコンデンサーになります。電場があっても、磁場がなければ、エネルギーは流れません。],
    number: [電池の起電力を 6.0 V、電流を 0.50 A、帯の幅を 5.0 cm、間隔を 1.0 mm とします。電場は $6.0 times 10^3$~V/m、磁場は約 $1.3 times 10^(-5)$~T で、$S$ は $6.0 times 10^4 space "W/m"^2$ になります。断面積 $5.0 times 10^(-5)$~m² をかけると 3.0 W で、$V I = 6.0 times 0.50 = 3.0$~W と一致します。],
  )
  #pitfall[
    - 磁場を、1枚の帯の分の $mu_0 I \/ (2 w)$ だけにする→帯のあいだでは、2枚の磁場が同じ向きで足し合わさります。→断面を通るエネルギーが毎秒 $V I \/ 2$ になり、電池の仕事率 $V I$ の半分しか説明できないので、気づけます。
    - 「エネルギーは、帯の中を電流と一緒に流れる」→帯の抵抗は0なので、帯の中の電場は0で、$bold(S)$ も0です。→もし電流と一緒に流れるなら、下の帯では電池のほうへもどっていくことになり、抵抗に届くエネルギーの勘定が合いません。
  ]
  #further[抵抗の代わりに、コイルやコンデンサーをつなぐと、電圧と電流は同時に向きを変えません。$bold(E)$ と $bold(B)$ の片方だけが逆になる時間ができ、そのあいだ、$bold(S)$ は電源のほうを向きます。エネルギーは行ったり来たりして、1周期で平均すると0です。]
]
