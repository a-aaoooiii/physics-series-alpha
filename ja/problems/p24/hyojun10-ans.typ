#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：c k_z/ω = 0.60 のときの、断面の中のエネルギー密度の分布（電場の最大を1とする）。
// 電場 sin²(πx/a)（青）、磁場 0.36 sin² + 0.64 cos²（橙の破線）。平均はどちらも 1/2（点線）
#let fig-dens = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 1.9
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((sx, 0), (sx, sy + 0.2), stroke: (paint: c.ink, thickness: 1.2pt))
  line((0, 0), (0, sy + 0.2), stroke: (paint: c.ink, thickness: 1.2pt))
  content((sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー密度])
  for (v, t) in ((0, [$0$]), (0.5, [$a \/ 2$]), (1, [$a$])) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, sy / 2), (sx, sy / 2), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((sx + 0.12, sy / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[どちらの平均も同じ])
  curve(t => (t * sx, sy * calc.pow(calc.sin(calc.pi * t), 2)), 0, 1, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(t => (t * sx, sy * (0.36 * calc.pow(calc.sin(calc.pi * t), 2) + 0.64 * calc.pow(calc.cos(calc.pi * t), 2))), 0, 1, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((0.5 * sx, sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[電場])
  content((0.5 * sx, 0.36 * sy - 0.06), anchor: "north", lab(size: 8pt, fill: c.orange)[磁場])
})

#solution([10], level: "hyojun", title: [エネルギーは、本当に群速度で進むか], aim: [場の式から、たまっているエネルギーと流れるエネルギーを計算し、その比が群速度になることを確かめること。], fuda: "24-8, 21-4", back: [第8節の $"TE"_10$ 波と群速度、第21巻第4節のポインティングベクトル（時間平均は第3巻第10節）])[
  #plan[
    1秒に断面を通るエネルギーは、「長さ 1 m あたりのエネルギー」×「1秒に進む長さ」です。だから、流れ $P$ と、1 m あたりのエネルギーを別々に計算して割り算すれば、エネルギーの進む速さが出ます。磁場には、横の成分 $B_x$ と、進む向きの成分 $B_z$ があります。両方を数えることが大切です。断面での積分は、$sin^2$ と $cos^2$ の平均が $1 \/ 2$ になることだけで済みます。
  ]
  #solve[
    #strong[(1)]　はじめに、時間平均をとります。$tilde(E)_y$ とその複素共役をかけると、$ee^(ii (k_z z - omega t))$ は消えるので
    $ chevron.l E_y^2 chevron.r = 1 / 2 E_0^2 sin^2 (pi x) / a $
    です。$y$ によらないので、$y$ の積分は $b$ 倍です。$x$ の積分は、$sin^2$ の平均が $1 \/ 2$ なので $a \/ 2$ です。これらをかけると、長さ 1 m あたりの電場のエネルギー $W_E$ が求まります。
    $ W_E = epsilon_0 / 2 dot E_0^2 / 2 dot a / 2 dot b = (epsilon_0 E_0^2 a b) / 8 $

    磁場は、2つの成分の2乗を足します。$tilde(B)_z$ についている $-ii$ の大きさは1なので、2乗の平均には影響しません。
    $ chevron.l B_x^2 + B_z^2 chevron.r = E_0^2 / (2 omega^2) [k_z^2 sin^2 (pi x) / a + (pi / a)^2 cos^2 (pi x) / a] $
    断面で積分すると、$sin^2$ も $cos^2$ も $a \/ 2$ になります。長さ 1 m あたりの磁場のエネルギー $W_B$ は
    $ W_B = 1 / (2 mu_0) dot E_0^2 / (2 omega^2) dot (a b) / 2 [k_z^2 + (pi / a)^2] $
    です。角振動数と波数の関係から、最後のかっこは $omega^2 \/ c^2$ です。$1 \/ (mu_0 c^2) = epsilon_0$ も使うと
    $ W_B = (E_0^2 a b) / (8 mu_0 c^2) = (epsilon_0 E_0^2 a b) / 8 $
    で、$W_E$ と等しくなります。

    図1は、$c k_z \/ omega = 0.60$ の例です。電場のエネルギーは管のまん中に、磁場のエネルギーは両側の壁の近くに多くあります。振動数を上げて $k_z$ が $pi \/ a$ より大きくなると、磁場のエネルギーも、まん中のほうが多くなります。場所ごとの分かれ方は変わっても、断面の全体では、いつも電場と磁場が等しいのです。
    #kotae[$W_E = W_B = epsilon_0 E_0^2 a b \/ 8$。磁場は、$B_x$ と $B_z$ の両方を足して、はじめて電場と等しくなる。]

    #zu([1], fig-dens, [断面の中のエネルギー密度（時間平均）。$c k_z \/ omega = 0.60$ のとき。電場の最大を1とした。])

    #strong[(2)]　$bold(E)$ は $y$ 成分だけなので、$bold(E) times bold(B)$ の $z$ 成分は $E_x B_y - E_y B_x = -E_y B_x$ です。時間平均は
    $ chevron.l S_z chevron.r = -1 / (2 mu_0) op("Re")[tilde(E)_y thin overline(tilde(B)_x)] = (k_z E_0^2) / (2 mu_0 omega) sin^2 (pi x) / a $
    です。$B_x$ の式のマイナスと打ち消し合って、正になりました。エネルギーは $+z$ の向きに流れています。

    断面で積分すると、$sin^2$ の積分が $a \/ 2$、$y$ の積分が $b$ なので、示す式になります。
    $ P = (k_z E_0^2) / (2 mu_0 omega) dot (a b) / 2 = (k_z E_0^2 a b) / (4 mu_0 omega) $
    #kotae[$chevron.l S_z chevron.r = -chevron.l E_y B_x chevron.r \/ mu_0$ を断面で積分すると、$P = k_z E_0^2 a b \/ (4 mu_0 omega)$。]

    #strong[(3)]　エネルギーが速さ $v$ で進むなら、1秒のあいだに断面を通るのは、断面の手前の長さ $v$ の部分にあったエネルギーです。1 m あたりのエネルギーは $W = W_E + W_B = epsilon_0 E_0^2 a b \/ 4$ なので、$P = W v$ です。割り算をすると、$E_0^2 a b \/ 4$ が約分されて
    $ v = P / W = k_z / (mu_0 epsilon_0 omega) = (c^2 k_z) / omega $
    です。一方、$omega^2 = c^2 [k_z^2 + (pi \/ a)^2]$ の両辺を $k_z$ で微分すると、$2 omega thin upright(d) omega \/ upright(d) k_z = 2 c^2 k_z$ なので
    $ v_upright(g) = (upright(d) omega) / (upright(d) k_z) = (c^2 k_z) / omega $
    で、2つは一致します。

    振動数を遮断振動数に近づけると、$k_z -> 0$ です。$W = epsilon_0 E_0^2 a b \/ 4$ は $k_z$ によらないので変わりませんが、$P$ は $k_z$ に比例するので0に近づきます。管の中にはエネルギーがたまっているのに、流れなくなるのです。
    #kotae[$v = P \/ W = c^2 k_z \/ omega = v_upright(g)$。遮断振動数に近づくと、$W$ は同じままで、$P$ だけが0に近づく。]

    #strong[(4)]　(2) の式を $E_0^2$ について解き、$k_z \/ omega = 0.60 \/ c$ を入れます。
    $ E_0^2 = (4 mu_0 omega P) / (k_z a b) = (4 mu_0 c P) / (0.60 a b) = (4 times 377 times 1.0 times 10^3) / (0.60 times 2.0 times 10^(-4)) approx 1.26 times 10^10 $
    （単位は V²/m²）なので、$E_0 approx 1.12 times 10^5$~V/m です。放電が始まる目安の約27分の1です。

    $P$ は $E_0^2$ に比例します。電場を $3 times 10^6$~V/m まで大きくできるなら、$P$ は次の値まで増やせます。
    $ 1.0 "kW" times ((3 times 10^6) / (1.12 times 10^5))^2 approx 7 times 10^2 "kW" $
    #kotae[$E_0 approx 1.1 times 10^5$~V/m。放電の目安までなら、およそ 700 kW。]
  ]
  #verify(
    unit: [$epsilon_0 E_0^2$ は J/m³ で、面積 $a b$ をかけると J/m、つまり 1 m あたりのエネルギーです。$P$ は W = J/s なので、$P \/ W$ は (J/s) ÷ (J/m) = m/s で、速さになります。],
    limit: [管がとても広い（$a -> infinity$）と、$k_z -> omega \/ c$ で $v -> c$ です。真空の中の平面電磁波と同じ速さになります。],
    number: [$c k_z \/ omega = 0.60$ のとき、磁場のエネルギーのうち、$B_x$ の分は $0.60^2 = 0.36$、$B_z$ の分は $1 - 0.36 = 0.64$ の割合です。足すとちょうど1で、電場の分と等しくなります。],
  )
  #pitfall[
    #slip([磁場のエネルギーに、$B_x$ だけを入れる], [$"TE"_10$ 波の磁場には、進む向きの成分 $B_z$ があります。電場が進む向きに垂直なので、磁場も垂直だと思いこみやすいところです。], [$c k_z \/ omega = 0.60$ では、$W_B$ が $W_E$ の 0.36 倍になり、速さが約 $0.88 c$ と出て、群速度 $0.60 c$ と合いません。])
    #slip([エネルギーでは時間平均の $1 \/ 2$ を入れ、$P$ では忘れる], [$S_z$ も2つの場の積なので、時間平均で $1 \/ 2$ がかかります。], [速さが2倍の $2 c^2 k_z \/ omega$ になります。$c k_z \/ omega = 0.60$ では $1.2 c$ で、$c$ をこえてしまいます。])
  ]
  #further[
    $B_z$ は $E_y$ と位相が $90 degree$ ずれているので、横（$x$）の向きの流れ $E_y B_z \/ mu_0$ は、時間平均すると0です。エネルギーは、壁のあいだを横に行ったり来たりしながら、管にそって進みます。斜めに往復する平面波の、行きと帰りの横向きの流れが、打ち消し合っているのです。
  ]
]
