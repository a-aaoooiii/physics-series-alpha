#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：σx(0)σx(t) の下限。横は ωt、縦は下限 ÷ (ℓ²/2)。力なし：ωt（橙の破線）、ばね：|sin ωt|（青）。0 になるのは ωt = π、2π
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (6.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.92 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega t$])
  line((0, -0.1), (0, 1.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.97 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[積の下限])
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$ell^2 \/ 2$])
  for (v, t) in ((calc.pi / 2, [$pi \/ 2$]), (calc.pi, [$pi$]), (3 * calc.pi / 2, [$3 pi \/ 2$]), (2 * calc.pi, [$2 pi$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  fplot(u => u, 0, 1.75, sx: sx, sy: sy, n: 10, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(u => calc.abs(calc.sin(u)), 0, 6.5, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.85 * sx, 1.72 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[力を受けないとき])
  content((5.15 * sx, 1.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[ばねにつないだとき])
})

#solution([5], level: "hatten", title: [2回目の位置は、どこまで言い当てられるか], aim: [2回の測定を、1つの状態での2つの観測量とみなし、違う時刻の演算子どうしの交換子から、言い当てられる限界を読むこと。], fuda: "40-2, 40-7, 40-8, 39-8", back: [第8節のハイゼンベルク描像と、自由な粒子・ばねの $hat(x)_"H" (t)$、第7節の一般の不確定性関係と同時固有状態、第2節の測ったあとの状態、第39巻第8節の $sigma_x sigma_p >= ℏ \/ 2$])[
  #plan[
    ハイゼンベルク描像では、状態は1回目の直後のまま止まり、演算子のほうが動きます。すると、1回目と2回目の広がりは、同じ状態での $hat(x)$ と $hat(x)_"H" (t)$ の標準偏差です。2つの演算子の交換子が0でなければ、一般の不確定性関係で積に下限がつきます。

    (2) は、交換子が0になる時刻を探します。(3) は、1回目の測定のあとの固有状態が、$hat(A)_"H" (t)$ の固有状態でもあるための条件を考えます。
  ]
  #solve[
    #strong[(1)]　力を受けないとき、$hat(p)_"H"$ は一定で、$hat(x)_"H" (t) = hat(x) + hat(p) t \/ m$ です。$hat(x)$ どうしは交換するので、交換子に残るのは $hat(p)$ の項だけです。
    $ [hat(x)_"H" (t), hat(x)] = t / m [hat(p), hat(x)] = -(ii ℏ t) / m $
    違う時刻の位置は、交換しません。1回目の直後の状態で、$hat(x)$ の標準偏差は $sigma_x (0)$、$hat(x)_"H" (t)$ の標準偏差は $sigma_x (t)$ です。一般の不確定性関係を、この2つに使います。
    $ sigma_x (0) thin sigma_x (t) >= 1 / 2 abs(chevron.l [hat(x)_"H" (t), hat(x)] chevron.r) = (ℏ t) / (2 m) $
    交換子が数なので、右辺は状態によりません。どんな形の波動関数でも成り立ちます。

    もし、2つとも $sqrt(ℏ t \/ (2 m))$ より小さければ、積は $ℏ t \/ (2 m)$ より小さくなり、矛盾します。だから、少なくとも一方は $sqrt(ℏ t \/ (2 m))$ 以上です。

    #strong[鏡]　$m = 10$~kg、$t = 1.0 times 10^(-3)$~s です。
    $ sqrt((1.055 times 10^(-34) times 1.0 times 10^(-3)) / (2 times 10)) "m" = sqrt(5.275 times 10^(-39)) "m" approx 7.3 times 10^(-20) "m" $

    #strong[電子]　$m = 9.11 times 10^(-31)$~kg、$t = 1.0 times 10^(-15)$~s です。
    $ sqrt((1.055 times 10^(-34) times 1.0 times 10^(-15)) / (2 times 9.11 times 10^(-31))) "m" = sqrt(5.79 times 10^(-20)) "m" approx 2.4 times 10^(-10) "m" $
    鏡では、原子核の大きさ（$10^(-15)$~m くらい）よりはるかに小さい値です。電子では原子の大きさほどになり、2回とも原子より細かく位置を決めることはできません。

    #kotae[$sigma_x (0) thin sigma_x (t) >= ℏ t \/ (2 m)$。少なくとも一方は $sqrt(ℏ t \/ (2 m))$ 以上で、鏡では $7.3 times 10^(-20)$~m、電子では $2.4 times 10^(-10)$~m。]

    #strong[(2)]　#strong[下限がなくなる間隔]　ばねにつなぐと、ハイゼンベルクの運動方程式の解は、古典のばねと同じ形です。
    $ hat(x)_"H" (t) = hat(x) cos omega t + hat(p) / (m omega) sin omega t $
    (1) と同じように交換子を計算し、下限を求めます。
    $ [hat(x)_"H" (t), hat(x)] = -(ii ℏ) / (m omega) sin omega t, quad sigma_x (0) thin sigma_x (t) >= ℏ / (2 m omega) abs(sin omega t) = ell^2 / 2 abs(sin omega t) $
    $sin omega t = 0$ となるいちばん短い間隔は、半周期の $t = pi \/ omega$ です（図1）。このとき $hat(x)_"H" = -hat(x)$ なので、2回目には、1回目の値の符号を変えた値が、同じ大きさのばらつきで出ます。

    #zu([1], fig1, [積 $sigma_x (0) thin sigma_x (t)$ の下限。短い時間では2つの場合が同じで、ばねの力の影響はまだ無視できる。ばねでは、半周期ごとに下限が0に戻る。])

    理由は、運動量の影響が消えるからです。1回目の測定で運動量が乱れても、ばねでは、はじめの運動量の大きさによらず、半周期後にちょうど反対側の点へ集まります。

    #strong[エネルギー]　$sigma_x (0) = ell \/ 10$ なら、$sigma_x sigma_p >= ℏ \/ 2$ から $sigma_p >= 5 ℏ \/ ell$ です。$chevron.l p^2 chevron.r >= sigma_p^2$、$chevron.l x^2 chevron.r >= sigma_x^2$ なので、$ℏ^2 \/ (m ell^2) = m omega^2 ell^2 = ℏ omega$ を使うと
    $ chevron.l E chevron.r = (chevron.l p^2 chevron.r) / (2 m) + (m omega^2 chevron.l x^2 chevron.r) / 2 >= 25 / 2 ℏ omega + 1 / 200 ℏ omega approx 12.5 ℏ omega $
    です。いちばん低い準位の $ℏ omega \/ 2$ の約25倍で、ほとんどが運動エネルギーです。

    #strong[4分の1周期後]　$omega t = pi \/ 2$ では $hat(x)_"H" = hat(p) \/ (m omega)$ なので、広がりは $sigma_p \/ (m omega)$ です。
    $ sigma_x (t) = sigma_p / (m omega) >= (5 ℏ) / (m omega ell) = 5 ell $
    はじめの50倍に広がっています。半周期後にねらった点へ集まるかわりに、途中では大きく広がり、エネルギーも多くもらっています。

    #kotae[半周期 $t = pi \/ omega$。2回目には、1回目の値の符号を変えた値が出る。\ エネルギーの期待値は少なくとも $12.5 ℏ omega$、4分の1周期後の広がりは少なくとも $5 ell$。]

    #strong[(3)]　#strong[条件]　1回目に値 $a$ が出ると、直後の状態は、$hat(A)$ の固有値 $a$ の固有ケット $|a chevron.r$ になります。2回目に出る値は、この状態で $hat(A)_"H" (t)$ を測ったときの値です。それが確実に1つに決まるのは、$|a chevron.r$ が $hat(A)_"H" (t)$ の固有ケットでもあるときです。

    出た値 $a$ だけから2回目の値がわかるには、その固有値が $a$ だけで決まっていなければなりません。つまり、$hat(A)_"H" (t)$ が、$hat(A)$ だけの関数（$hat(A) + "定数"$、$-hat(A)$ など）で書けることが条件です。このとき、違う時刻の $hat(A)_"H" (t)$ と $hat(A)$ は、必ず交換します。逆に、$[hat(A)_"H" (t), hat(A)] != 0$ となる時刻があれば、2つに共通の固有ケットの完全な組はないので、どの値が出ても言い当てられる、とはいきません。

    #strong[3つの場合]　$hat(H)$ は自分自身と交換するので、どの場合も $hat(H)$ のまま変わりません。一様な力（$V = -F x$）では、運動方程式を解くと、次のようになります。
    $ hat(p)_"H" (t) = hat(p) + F t, quad hat(x)_"H" (t) = hat(x) + hat(p) / m t + F / (2 m) t^2 $
    ばねの運動量は $hat(p)_"H" (t) = hat(p) cos omega t - m omega hat(x) sin omega t$ です。まとめると、次の表です。

    #align(center, table(
      columns: (auto, auto, auto, auto),
      stroke: 0.5pt + c.line,
      inset: (x: 8pt, y: 6pt),
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      fill: (_, y) => if y == 0 { c.gray-l } else { none },
      [], [力なし], [一様な力], [ばね],
      [$hat(x)$], [×　$hat(p)$ が混ざる], [×　$hat(p)$ が混ざる], [×　$hat(p)$ が混ざる],
      [$hat(p)$], [○　$hat(p)$ のまま], [○　$hat(p) + F t$], [×　$hat(x)$ が混ざる],
      [$hat(H)$], [○　$hat(H)$ のまま], [○　$hat(H)$ のまま], [○　$hat(H)$ のまま],
    ))

    ばねの $hat(x)$ と $hat(p)$ も、半周期の整数倍の間隔で測るときだけは、言い当てられます。「$t$ がいくつでも」という条件は満たしません。

    #strong[保存される量だけか]　正しくありません。一様な力を受ける物体の運動量は、保存されませんが、$hat(p)_"H" = hat(p) + F t$ なので、1回目の値に $F t$ を足せば、2回目の値を確実に言い当てられます。大切なのは、値が変わらないことではなく、変わり方に、$hat(A)$ と交換しない量が入ってこないことです。

    #kotae[$hat(A)_"H" (t)$ が、どの $t$ でも $hat(A)$ だけの関数で書ける観測量（このとき $[hat(A)_"H" (t), hat(A)] = 0$）。表のとおり、$hat(H)$ はいつも、$hat(p)$ は力なしと一様な力のとき。\ 「保存される量だけ」は正しくない。一様な力のときの $hat(p)$ が反例。]
  ]
  #verify(
    unit: [$ℏ t \/ m$ は J·s·s ÷ kg で、J = kg·m²/s² を入れると m² です。積 $sigma_x (0) thin sigma_x (t)$ の単位と合い、平方根は m になります。],
    limit: [$omega -> 0$ では $(sin omega t) \/ omega -> t$ なので、ばねの下限 $ℏ abs(sin omega t) \/ (2 m omega)$ は、力なしの $ℏ t \/ (2 m)$ に戻ります。$t -> 0$ では下限は0で、続けてすぐに測れば同じ値が出ることと合います。],
    number: [$t_0 = 2 m sigma^2 \/ ℏ$ とすると、はじめの幅が $sigma$ の実数のガウス型の波束では、積は $sigma^2 sqrt(1 + (t \/ t_0)^2)$ です。これは $sigma^2 t \/ t_0 = ℏ t \/ (2 m)$ より必ず大きく、(1) を満たします。],
  )
  #pitfall[
    #slip([(1) を、ガウス型の波束の式から求めて、「2回目の広がりは $sqrt(ℏ t \/ m)$ より小さくできない」とする], [波動関数が実数のときの下限です。右にあるほど左向きの運動量をもつ状態なら、2回目までにもっと縮みます。], [交換子から出した積の下限には、$sigma_x (t)$ だけの下限がありません。$sigma_x (0)$ が大きければ、$sigma_x (t)$ はいくらでも小さくてよいのです。])
    #slip([(2) で、「1周期後に測るのがいちばん短い」とする], [1周期後には同じ値に戻りますが、言い当てるのに、同じ値である必要はありません。], [下限の式 $(ell^2 \/ 2) abs(sin omega t)$ は、$omega t = pi$ でも0です。図1で0になる点を数えると気づけます。])
    #slip([(3) で、「$chevron.l A chevron.r_t$ が計算できるから、言い当てられる」とする], [期待値は、たくさん測ったときの平均です。1回の値が決まるのは、標準偏差が0のときだけです。], [力を受けない物体の $chevron.l x chevron.r_t$ は、いつでも計算できます。それでも (1) では、2回目の値がばらつきました。])
  ]
  #further[
    (1) の下限には、ちょうど等号になる状態があります。中心へ集まる向きの運動量をもつガウス型の波束で、はじめの幅を $sqrt(ℏ t \/ (2 m))$ にとると、2回とも、広がりがちょうど $sqrt(ℏ t \/ (2 m))$ になります。
  ]
]
