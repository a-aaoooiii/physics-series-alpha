#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 薄い層を通りぬけるもとの光（赤）と、層の電子が両側へ出す波（橙の破線）。右 複素振幅の足し算（χ_e が実数で正のとき）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：層と波
  rect((-0.13, -1.15), (0.13, 1.15), fill: c.blue-l, stroke: 0.6pt + c.blue)
  content((0, 1.25), anchor: "south", lab(size: 8pt, fill: c.blue)[薄い層（厚さ $d$）])
  arr((-2.3, 0.55), (2.3, 0.55), color: c.red, w: 1.1pt, s: 0.5)
  content((-1.3, 0.65), anchor: "south", lab(size: 8pt, fill: c.red)[もとの光])
  let ds = (paint: c.orange, thickness: 1.1pt, dash: "dashed")
  line((0.2, -0.3), (2.2, -0.3), stroke: ds, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line((-0.2, -0.3), (-2.2, -0.3), stroke: ds, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((1.35, -0.42), anchor: "north", lab(size: 8pt, fill: c.orange)[電子が出す波])
  content((-1.35, -0.42), anchor: "north", lab(size: 8pt, fill: c.orange)[電子が出す波])
  line((-2.3, -1.15), (2.45, -1.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.52, -1.15), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  // 右：複素振幅の足し算
  let ox = 4.2
  let oy = -0.75
  let L = 3.0
  let h = 0.95
  line((ox - 0.15, oy), (ox + L + 0.75, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.15), (ox, oy + 1.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + L + 0.8, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[実部])
  content((ox, oy + 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[虚部])
  arr((ox, oy), (ox + L, oy), color: c.red, w: 1.4pt, s: 0.5)
  content((ox + 0.55 * L, oy - 0.1), anchor: "north", lab(size: 8pt, fill: c.red)[もとの光 $E_0$])
  line((ox + L, oy), (ox + L, oy + h), stroke: ds, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  content((ox + L + 0.1, oy + 0.62 * h), anchor: "west", lab(size: 8pt, fill: c.orange)[足した波])
  arr((ox, oy), (ox + L, oy + h), color: c.blue, w: 1.4pt, s: 0.5)
  content((ox + 0.5 * L, oy + 0.5 * h + 0.16), anchor: "south-east", lab(size: 8pt, fill: c.blue)[和])
  arc((ox + 1.35, oy), start: 0deg, stop: calc.atan(h / L), radius: 1.35, stroke: 0.6pt + c.ink)
  content((ox + 1.45, oy + 0.21), anchor: "west", lab(size: 8pt)[位相の遅れ])
})

#solution([1], level: "hatten", title: [薄い板の電子が出す波を重ねると、光は遅れる], aim: [物質の中の光を、真空の中を進む波の重ね合わせとして計算し、屈折率と吸収が、足した波の位相から生まれることを確かめること。], fuda: "23-1, 23-2, 23-5, 23-6", back: [第1節の真空のマクスウェル方程式、第2節の平面電磁波の電場と磁場、第5節の屈折率、第6節の複素屈折率と電気感受率])[
  #plan[
    面の両側は真空なので、場は「出ていく平面電磁波」の形に決まっています。残るのは振幅だけで、面をはさむ薄い長方形に、ファラデーの法則とアンペール-マクスウェルの法則を使えば決まります。

    次に、層の分極電流を面電流に読みかえて (1) を使い、もとの波に足します。$chi_upright(e)$ が小さいので、1枚のはたらきは「1に小さな複素数を足す」形になり、その向き（実部か虚部か）が、弱まるか遅れるかを決めます。何枚も重ねると、足し算ではなくかけ算が続き、指数関数になります。
  ]
  #solve[
    #strong[(1)]　面の両側は真空なので、場は速さ $c$ で進む波です。$ee^(ii (k_0 z - omega t))$ は $+z$ へ、$ee^(ii (-k_0 z - omega t))$ は $-z$ へ進みます。波は面から出ていくだけなので、$A$、$B$ を定数として、次の形に書けます。
    $ tilde(E)(z) = A ee^(ii k_0 z) quad (z > 0), quad tilde(E)(z) = B ee^(-ii k_0 z) quad (z < 0) $

    磁場は、進む向き $hat(bold(k))$ の平面電磁波で $bold(B) = hat(bold(k)) times bold(E) \/ c$ です。右側では $bold(e)_z times bold(e)_x = bold(e)_y$、左側では $(-bold(e)_z) times bold(e)_x = -bold(e)_y$ なので、磁場の $y$ 成分の複素振幅は
    $ tilde(B)(z) = A / c ee^(ii k_0 z) quad (z > 0), quad tilde(B)(z) = -B / c ee^(-ii k_0 z) quad (z < 0) $
    です。進む向きが逆なので、左側では符号が逆になります。

    #strong[電場のつながり]　面をはさむ、$x z$ 平面の薄い長方形にファラデーの法則を使います。厚さを0に近づけると、長方形をつらぬく磁束は0に近づくので、電場を1周足したものも0です。つまり電場の $x$ 成分は面の両側で等しく、$A = B$ です。

    #strong[磁場の跳び]　アンペール-マクスウェルの法則を、面をはさむ $y z$ 平面の薄い長方形（$y$ の向きの長さ $w$）に使います。電流の向き $+x$ に右ねじが進むのは、$y$ から $z$ へ向かう回り方です。面のすぐ左（$z < 0$）の辺を $+y$ の向きに、すぐ右の辺を $-y$ の向きにたどります。

    厚さを0に近づけると、変わる電場の項は0に近づき、電流 $tilde(K) w$ だけが残るので
    $ tilde(B)(0^-) w - tilde(B)(0^+) w = mu_0 tilde(K) w $
    です（$0^-$、$0^+$ は、面のすぐ左とすぐ右の値を表します）。

    上の磁場の式を入れ、$A = B$ を使うと
    $ -A / c - A / c = mu_0 tilde(K), quad "つまり" quad A = -(mu_0 c) / 2 tilde(K) $
    です。$z > 0$ の $ee^(ii k_0 z)$ と $z < 0$ の $ee^(-ii k_0 z)$ は、まとめて $ee^(ii k_0 abs(z))$ と書けるので、示す式になります。

    #kotae[電場は面でつながり、磁場は $mu_0 tilde(K)$ だけ跳ぶ。跳びを両側で半分ずつ受けもつので、$tilde(E)(z) = -(mu_0 c \/ 2) tilde(K) ee^(ii k_0 abs(z))$。]

    #strong[(2)]　層の中の電子が感じる電場を決めます。層は波長よりずっと薄いので、もとの波の電場は、層の中のどこでも $E_0 ee^(ii k_0 z) approx E_0$ です。電子が出す波の電場も加わりますが、下で見るとおり $k_0 d chi_upright(e)$ 倍と小さいので、1次の近似では $E_0$ だけを考えれば足ります。

    分極の複素振幅は $epsilon_0 chi_upright(e) E_0$ です。分極が変わると、分極電流 $partial bold(P) \/ partial t$ が流れます。複素表示では、時刻での微分は $-ii omega$ をかけることなので、電流密度は $-ii omega epsilon_0 chi_upright(e) E_0$ です。これが厚さ $d$ に一様に流れるので、面電流密度は、厚さをかけたものです。
    $ tilde(K) = -ii omega epsilon_0 chi_upright(e) E_0 d $

    (1) の式に入れると、向こう側（$z > 0$）へ出る波の複素振幅は
    $ -(mu_0 c) / 2 (-ii omega epsilon_0 chi_upright(e) E_0 d) ee^(ii k_0 z) = (ii mu_0 epsilon_0 c omega d chi_upright(e)) / 2 E_0 ee^(ii k_0 z) = (ii k_0 d chi_upright(e)) / 2 E_0 ee^(ii k_0 z) $
    です。最後の等号で、$mu_0 epsilon_0 = 1 \/ c^2$ と $k_0 = omega \/ c$ を使いました。もとの波 $E_0 ee^(ii k_0 z)$ に足すと、次のようになります。
    $ tilde(E)(z) = (1 + (ii k_0 d chi_upright(e)) / 2) E_0 ee^(ii k_0 z) $

    #strong[屈折率と比べる]　屈折率 $n$ の層の中では、波数が $n k_0$ です。厚さ $d$ を通るあいだに、位相は $k_0 d$ ではなく $n k_0 d$ だけ進むので、層がないときと比べた振幅は $ee^(ii (n - 1) k_0 d)$ 倍です。$(n - 1) k_0 d$ は小さいので、1次の近似 $ee^(ii theta) approx 1 + ii theta$ から
    $ ee^(ii (n - 1) k_0 d) approx 1 + ii (n - 1) k_0 d $
    です。電子の波を足した結果と見比べると $n - 1 = chi_upright(e) \/ 2$ です。これは、$n = sqrt(1 + chi_upright(e))$ の1次の近似と同じです。

    #strong[なぜ遅れるのか]　足した波は、もとの波の $ii k_0 d chi_upright(e) \/ 2$ 倍です。$ee^(-ii omega t)$ の約束では、$ii = ee^(ii pi \/ 2)$ をかけることは、位相を $pi \/ 2$（4分の1周期）遅らせることです。もとの波に、位相が $pi \/ 2$ 遅れた小さな波を足すと、図1の右のように、大きさはほとんど変わらず、位相だけが少し遅れます。

    #zu([1], fig1, [左：もとの光は層を通りぬけ、層の電子は両側へ波を出す。どれも真空の中の波で、速さは $c$。右：$chi_upright(e)$ が正の実数のときの、向こう側の複素振幅の足し算（足した波は大きく描いた）。位相が $pi \/ 2$ 遅れた波を足すと、和の位相が $k_0 d chi_upright(e) \/ 2$ だけ遅れる。])

    もとの光も、電子が出した波も、真空の中を速さ $c$ で進み、どこでも止まりません。電子は光を受けとめて止めるのではなく、位相の遅れた波を足しているだけです。層を通るたびに和の位相が少しずつ遅れるので、山の進み方が $c \/ n$ に遅く見えます。

    #kotae[$1 + ii k_0 d chi_upright(e) \/ 2$ 倍。$chi_upright(e)$ が実数のとき $n = 1 + chi_upright(e) \/ 2$。\
    光は止まらず、位相が $pi \/ 2$ 遅れた波が足されて、和の位相が遅れる。]

    #strong[(3)]　2枚目の層には、1枚目を通った波が当たります。後ろへ出る波を無視すれば、どの層も、当たった波を同じ $1 + ii k_0 d chi_upright(e) \/ 2$ 倍にします。$M$ 枚では、この数を $M$ 回かけます。$d = ell \/ M$ なので
    $ (1 + q / M)^M, quad q = (ii k_0 ell chi_upright(e)) / 2 $
    倍です。$q$ は複素数なので、絶対値と偏角に分けて極限を調べます。$q = q_1 + ii q_2$（$q_1$、$q_2$ は実数）とおきます。

    絶対値の2乗は $(1 + q_1 \/ M)^2 + (q_2 \/ M)^2 = 1 + 2 q_1 \/ M + (q_1^2 + q_2^2) \/ M^2$ です。$x$ が小さいとき $ln(1 + x) approx x$ なので、$M$ 乗した数の絶対値の対数は
    $ M / 2 ln (1 + (2 q_1) / M + (q_1^2 + q_2^2) / M^2) approx M / 2 dot (2 q_1) / M = q_1 $
    に近づきます。1回ごとの偏角は $q_2 \/ M$ に近づくので、$M$ 回かけた偏角は $q_2$ に近づきます。

    まとめると、絶対値 $ee^(q_1)$、偏角 $q_2$ の複素数、つまり $ee^(q_1 + ii q_2) = ee^q$ です。向こう側の複素振幅は、気体がないときの
    $ ee^(ii k_0 ell chi_upright(e) \/ 2) = ee^(-k_0 ell op("Im") chi_upright(e) \/ 2) ee^(ii k_0 ell op("Re") chi_upright(e) \/ 2) $
    倍です。大きさは指数関数で減り、位相は $k_0 ell op("Re") chi_upright(e) \/ 2$ だけ遅れます。

    #strong[1枚で減る強度]　当たる波の強度は $I = c epsilon_0 E_0^2 \/ 2$ です。1枚を通った強度は、振幅の倍率の絶対値の2乗をかけたものです。$k_0 d$ の1次までで
    $ abs(1 + (ii k_0 d chi_upright(e)) / 2)^2 = (1 - (k_0 d op("Im") chi_upright(e)) / 2)^2 + ((k_0 d op("Re") chi_upright(e)) / 2)^2 approx 1 - k_0 d op("Im") chi_upright(e) $
    なので、減る強度は、$k_0 = omega \/ c$ を使うと、次のようになります。
    $ Delta I = k_0 d op("Im") chi_upright(e) times (c epsilon_0 E_0^2) / 2 = 1 / 2 epsilon_0 omega (op("Im") chi_upright(e)) E_0^2 d $

    #strong[電場がする仕事率]　体積 1 m³ あたりの仕事率は $bold(J) dot bold(E)$ です。同じ角振動数の積の平均は、一方の共役をとってかけ、実部の半分をとるので、面積 1 m²、厚さ $d$ の層では
    $ 1 / 2 op("Re")[-ii omega epsilon_0 chi_upright(e) E_0 dot E_0] d = 1 / 2 epsilon_0 omega (op("Im") chi_upright(e)) E_0^2 d $
    です。$-ii chi_upright(e)$ の実部が $op("Im") chi_upright(e)$ であることを使いました。これは $Delta I$ と同じです。向こう側の光が弱まった分は、ちょうど、電場が電子にした仕事になっています。

    #kotae[$ee^(ii k_0 ell chi_upright(e) \/ 2)$ 倍。1枚で減る強度も、電場がする仕事率の平均も、1 m² あたり $epsilon_0 omega (op("Im") chi_upright(e)) E_0^2 d \/ 2$ で等しい。]
  ]
  #verify(
    unit: [$mu_0 c K$ の単位は (T·m/A)(m/s)(A/m) = T·m/s で、T = V·s/m² なので V/m になり、電場とそろいます。$k_0 d chi_upright(e)$ は (1/m) × m で単位がなく、1に足せます。],
    limit: [$chi_upright(e) = 0$（真空）では、足す波は0で、光は何も変わりません。$op("Im") chi_upright(e) = 0$ なら、(3) の倍率の絶対値は1で、強度は減りません。],
    number: [$chi_upright(e) = 5.6 times 10^(-4)$ の気体では $n - 1 = 2.8 times 10^(-4)$ で、$sqrt(1 + chi_upright(e))$ を直接計算した値との差は $4 times 10^(-8)$ しかありません。1次の近似で足りています。],
    other: [(1) の面電流を流し続けるには、電場にさからって、1 m² あたり平均 $-op("Re")[tilde(K) overline(tilde(E)(0))] \/ 2 = mu_0 c abs(tilde(K))^2 \/ 4$ の仕事率が要ります。両側へ出ていく強度の合計は $2 times c epsilon_0 abs(A)^2 \/ 2 = mu_0 c abs(tilde(K))^2 \/ 4$ で、一致します。],
  )
  #pitfall[
    #slip([(1) で、磁場の跳びを片側だけで受けもたせ、$A = -mu_0 c tilde(K)$ とする], [面電流は両側へ同じ大きさの波を出し、磁場は左右で逆向きです。跳びは、両側の磁場の大きさの和です。], [このままだと (2) が $n - 1 = chi_upright(e)$ になり、$sqrt(1 + chi_upright(e))$ の1次の近似の2倍になります。上の気体なら $5.6 times 10^(-4)$ です。両側の磁場の差をとると、$2 mu_0 tilde(K)$ になることでも気づけます。])
    #slip([(2) で、分極をそのまま電流とみなし、$-ii omega$ をかけ忘れる], [電流になるのは、分極そのものではなく、分極の変わる速さです。], [分極は C/m²、電流密度は A/m² で、単位が合いません。また、$chi_upright(e)$ が実数でも、足す波が実数倍になり、透明なはずの層で光が弱まります。])
    #slip([(3) で、層ごとの変化を足し算して、$1 + ii k_0 ell chi_upright(e) \/ 2$ 倍とする], [2枚目に当たるのは、もとの波ではなく、1枚目を通った波です。], [$chi_upright(e)$ が実数で $k_0 ell chi_upright(e) \/ 2 = 1$ のとき、強度が2倍になり、透明な気体が光のエネルギーを増やしてしまいます。])
  ]
  #further[
    層の1つ1つの電子が出す波は、あらゆる向きへ広がります。平らな層に並んだ電子の波を重ねると、前と後ろへ進む平面波だけが残るのです。1つの電子が出す波は、第28巻第3節「双極子放射の場」で求めます。
  ]
]
