#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ω0 の線（青）と 2ω0 の線（橙の破線）。横は山からのずれ（γ を単位）、縦は断面積（ω0 の山の高さを1）
#let fig-lines = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.78
  let sy = 2.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-5.6 * sx, 0), (6.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.08), (0, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[山からのずれ])
  content((0, sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[散乱断面積])
  for (k, tx) in ((-4, [$-4 gamma$]), (-2, [$-2 gamma$]), (2, [$2 gamma$]), (4, [$4 gamma$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  curve(q => (q * sx, sy / (1 + 4 * q * q)), -5.4, 5.4, n: 300, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(q => (q * sx, sy * 0.25 / (1 + q * q / 4)), -5.4, 5.4, n: 200, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  // 半分の高さの幅
  let dm = (start: "stealth", end: "stealth", scale: 0.35)
  line((-0.5 * sx, sy / 2), (0.5 * sx, sy / 2), stroke: (paint: c.blue, thickness: 0.7pt), mark: dm + (fill: c.blue))
  content((0.5 * sx + 0.1, sy / 2 + 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[幅 $gamma$（$omega_0$ の線）])
  line((-2 * sx, sy / 8), (2 * sx, sy / 8), stroke: (paint: c.orange, thickness: 0.7pt), mark: dm + (fill: c.orange))
  content((2 * sx + 0.12, sy / 8 + 0.16), anchor: "south-west", lab(size: 8pt, fill: c.orange)[幅 $4 gamma$（$2 omega_0$ の線）])
})

#solution([9], level: "hyojun", title: [1本の線が散らす光の総量：どの色でも同じ], aim: [共鳴の山を近くの近似で積分し、線全体の強さを求めること。短いパルスでたたいたときのエネルギーから同じ値を出し、時間で見る道と振動数で見る道を結ぶこと。], fuda: "28-6, 28-8, 10-10", back: [第6節の束縛された電子の散乱、第8節の放射減衰、第10巻第10節の時間のフーリエ変換とスペクトル])[
  #plan[
    白い光に対する散乱の強さは、山の高さではなく、線の面積で決まります。(1) では、線が細いことを使って、$omega_0$ の近くだけで成り立つ簡単な形に直してから積分します。(2) では、すべての角振動数を同じだけ含む光、つまり短いパルスを使います。たたかれた電子のエネルギーは、運動量の変化から1行で求まるので、共鳴の形を知らなくても面積が出ます。
  ]
  #solve[
    #strong[(1)]　分母の $omega_0^2 - omega^2$ を因数分解します。$omega$ が $omega_0$ に近いので、和のほうは $omega_0 + omega approx 2 omega_0$ とおけます。
    $ omega_0^2 - omega^2 = (omega_0 - omega)(omega_0 + omega) approx 2 omega_0 (omega_0 - omega) $
    差のほうは、山の形を決めるので残します。ほかの $omega$ は $omega_0$ とおきます。
    $ sigma(omega) approx (sigma_upright(T) omega_0^4) / (4 omega_0^2 (omega - omega_0)^2 + gamma^2 omega_0^2) = (sigma_upright(T) omega_0^2 \/ 4) / ((omega - omega_0)^2 + gamma^2 \/ 4) $
    線は細く、端ではもう小さいので、積分の範囲を $-infinity$ から $infinity$ までのばしてもほとんど変わりません。$u = omega - omega_0$、$beta = gamma \/ 2$ として
    $ Sigma = (sigma_upright(T) omega_0^2) / 4 times (2 pi) / gamma = (pi sigma_upright(T) omega_0^2) / (2 gamma) = (pi sigma_upright(T)) / (2 tau) $
    です。$gamma = omega_0^2 tau$ を入れたところで、$omega_0$ が消えました。$sigma_upright(T) = (8 pi \/ 3) r_e^2$ と $tau = 2 r_e \/ (3 c)$ から
    $ Sigma = pi / 2 times (8 pi r_e^2) / 3 times (3 c) / (2 r_e) = 2 pi^2 r_e c $
    #kotae[$Sigma = 2 pi^2 r_e c$。$omega_0$ によらない。]

    #strong[(2)]　パルスは $1 \/ omega_0$ よりずっと短いので、たたかれるあいだに、ばねは電子をほとんど動かしません。電子が受けとる運動量は、力の時間積分 $-e integral E dif t = -e cal(A)$ です。静止していた電子がもらうエネルギーは、運動量の2乗を $2 m$ で割った $e^2 cal(A)^2 \/ (2 m)$ です。

    次に、光の側です。1 m² を通るエネルギーは、瞬間の流れ $c epsilon_0 E^2$ を時間で積分したものです。デルタ関数のフーリエ変換は、どの $omega$ でも $tilde(E) = cal(A)$ なので
    $ integral_(-infinity)^infinity c epsilon_0 E^2 dif t = integral_0^infinity c epsilon_0 cal(A)^2 (dif omega) / pi $
    です。パルスは、1 m² あたり、1 rad/s あたり $c epsilon_0 cal(A)^2 \/ pi$ のエネルギーを、どの色でも同じだけ運びます。これが白い光の $I_omega$ の役をします。

    電子は放射だけで弱まるので、受けとったエネルギーは、すべて線の光として出ていきます。散乱されるエネルギーは（1 rad/s あたりのエネルギー）× $Sigma$ なので
    $ (e^2 cal(A)^2) / (2 m) = (c epsilon_0 cal(A)^2) / pi Sigma quad "より" quad Sigma = (pi e^2) / (2 epsilon_0 m c) $
    です。$e^2 \/ (epsilon_0 m) = 4 pi r_e c^2$ を入れると、$2 pi^2 r_e c$ で、(1) と同じです。
    #kotae[電子のエネルギーは $e^2 cal(A)^2 \/ (2 m)$、パルスは 1 m²・1 rad/s あたり $c epsilon_0 cal(A)^2 \/ pi$。割り算して $Sigma = 2 pi^2 r_e c$。]

    #strong[(3)]　(1) の式で $omega = omega_0$ とすると、山の高さは
    $ sigma(omega_0) = (sigma_upright(T) omega_0^2) / gamma^2 = sigma_upright(T) / (omega_0 tau)^2 $
    です。高さが半分になるのは $(omega - omega_0)^2 = gamma^2 \/ 4$ のところなので、幅は $gamma = omega_0^2 tau$ です。$omega_0$ が2倍になると、高さは $1 \/ 4$ 倍、幅は4倍になります（図1）。

    速く振動する電子は、加速度が大きいので強く放射し、振動が早く弱まります。早く弱まる振動は、共鳴しても大きくゆれないので、山は低くなります。その代わり、少しずれた振動数にも応じるので、幅は広くなります。高さは $omega_0^2$ に反比例し、幅は $omega_0^2$ に比例するので、かけた面積は変わりません。
    #zu([1], fig-lines, [固有の角振動数が $omega_0$ の線（青）と、$2 omega_0$ の線（橙の破線）。山の位置をそろえて描いた。高さは $1 \/ 4$、幅は4倍で、曲線の下の面積は同じ。])
    #kotae[高さは $1 \/ 4$ 倍、幅は4倍（図1）。放射が強いほど、線は低く、広くなり、面積は変わらない。]

    #strong[(4)]　線の面積は
    $ Sigma = 2 pi^2 times 2.82 times 10^(-15) times 3.00 times 10^8 approx 1.67 times 10^(-5) $
    で、単位は m² に rad/s をかけたものです。散乱する電力は
    $ I_omega Sigma approx 3.3 times 10^(-13) times 1.67 times 10^(-5) "W" approx 5.5 times 10^(-18) "W" $
    です。$I_omega$ が同じなら、この値は、線がどの色にあっても変わりません。
    #kotae[約 $5.5 times 10^(-18)$~W。]
  ]
  #verify(
    unit: [$r_e c$ は m²/s です。rad には単位がないので、m² に rad/s をかけた $Sigma$ とそろいます。],
    limit: [$e -> 0$ では $r_e$ が0になり、$Sigma$ も0になります。電荷のない粒子は、光を散乱しません。],
    number: [面積を、高さと幅からも見積もります。山の高さは、共鳴での断面積 $3 lambda_0^2 \/ (2 pi)$ です。波長 589 nm なら約 $1.7 times 10^(-13)$~m² で、幅 $gamma approx 6.4 times 10^7$~rad/s をかけると約 $1.1 times 10^(-5)$ です。$Sigma$ の約 0.64 倍（$2 \/ pi$ 倍）で、すその分を足せば合います。],
  )
  #pitfall[
    #slip([$beta = gamma$ として積分する], [分母にあるのは $gamma^2 \/ 4$ なので、$beta$ は $gamma \/ 2$ です。], [$Sigma$ が半分の $pi^2 r_e c approx 8.3 times 10^(-6)$ になり、(2) の道の答えと合いません。])
    #slip([(2) で、$integral f^2 dif t = integral_0^infinity abs(tilde(f))^2 dif omega \/ (2 pi)$ とする], [$2 pi$ で割る式は、負の角振動数も含めて積分するときのものです。正の側だけなら、2倍して $pi$ で割ります。], [$Sigma$ が2倍の $4 pi^2 r_e c$ になり、(1) と合いません。])
    #slip([「高い山の線ほど、白い光を多く散乱する」と考える], [白い光は線の幅の全体に当たるので、散乱光の量を決めるのは面積です。], [(3) の2つの線で、高さは4倍違うのに、$Sigma$ は同じです。])
  ]
  #further[
    放射のほかにも振動を弱めるしくみがあり、減衰係数が $gamma$ の10倍になったらどうなるでしょうか。山の高さは $1 \/ 100$ 倍、幅は10倍で、散乱される分は $1 \/ 10$ に減ります。残りの $9 \/ 10$ は熱などに変わり、合わせると、やはり $2 pi^2 r_e c$ です。1つの電子が光から取り出せる総量は、弱まり方によらず決まっているのです。実際の原子の線の強さと幅は、第55巻第9節「スペクトル線の幅」で扱います。
  ]
]
