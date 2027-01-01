#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": odot, resistor, battery
#import "@preview/cetz:0.5.3"

// 図2：(左) 渦電流の道すじの見立て、(右) 同じものを回路で描いた図
#let fig-model = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let s = 1.0
  rect((-s / 2, -s / 2), (s / 2, s / 2), fill: c.green.lighten(85%), stroke: (paint: c.green, thickness: 1pt))
  odot((-0.32, 0.32), r: 0.07)
  odot((-0.32, -0.32), r: 0.07)
  // 正方形の中の電流（右向き＝半径の外向き）と、上下を回って戻る道
  for yy in (-0.12, 0.12) { arr((-0.42, yy), (0.45, yy), color: c.orange, w: 1.1pt, s: 0.5) }
  let loop(sg) = range(37).map(i => { let t = calc.pi * i / 36; (0.62 * calc.cos(t) * 1.25, sg * (0.12 + 0.95 * calc.sin(t))) })
  for sg in (-1, 1) {
    line(..loop(sg), stroke: (paint: c.orange, thickness: 1pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  }
  arr((1.15, -0.4), (1.15, 0.4), color: c.red, w: 1pt)
  content((1.23, 0.25), anchor: "west", lab(fill: c.red)[$v$])
  arr((-1.15, 0.4), (-1.15, -0.4), color: c.purple, w: 1.2pt)
  content((-1.23, -0.25), anchor: "east", lab(fill: c.purple)[$F$])
  // 回路
  let x0 = 3.5
  let (w, h) = (2.3, 1.3)
  let y0 = -0.65
  battery((x0, y0), (x0 + 1.05, y0))
  resistor((x0 + 1.05, y0), (x0 + w, y0), len: 0.6)
  line((x0 + w, y0), (x0 + w, y0 + h), stroke: (paint: c.ink, thickness: 0.7pt))
  resistor((x0 + w, y0 + h), (x0, y0 + h), len: 0.6)
  line((x0, y0 + h), (x0, y0), stroke: (paint: c.ink, thickness: 0.7pt))
  rect((x0 + 0.15, y0 - 0.32), (x0 + w - 0.12, y0 + 0.3), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  content((x0 + 0.5, y0 - 0.38), anchor: "north", lab(size: 8pt)[$B v a$])
  content((x0 + 1.72, y0 - 0.38), anchor: "north", lab(size: 8pt)[$1 \/ (sigma h)$])
  content((x0 + w / 2, y0 + h + 0.16), anchor: "south", lab(size: 8pt)[戻る道 $1 \/ (sigma h)$])
  content((x0 + w + 0.12, y0 + h / 2), anchor: "west", lab(fill: c.orange)[$I$])
  arr((x0 + w, y0 + 0.45), (x0 + w, y0 + 0.9), color: c.orange, w: 1pt, s: 0.5)
})

#solution([8], level: "hyojun", title: [渦電流のブレーキを見積もる], aim: [複雑な電流の道を、電池と抵抗の簡単な回路に見立てて、力と時間の大きさを見積もること。見立てが使える範囲を確かめること。], fuda: "20-4, 7-1", back: [第4節のレールの上の導線のブレーキと渦電流、第7巻第1節の固定軸の回転、第5巻第9節の慣性モーメント])[
  #plan[
    磁場の中を動く正方形の部分は、レールの上を動く棒と同じはたらきをします。運動起電力と回路の抵抗から電流を、電流から力を求めます。

    力は速さに比例するので、回転の運動方程式は、速さに比例する抵抗力の運動と同じ形です。係数の比から、弱まる時間の目安を読みます。最後に、見立ての仮定が成り立つ速さの範囲を調べます。
  ]
  #solve[
    #strong[(1)]　正方形の中の電荷は、単位電荷あたり $bold(v) times bold(B)$ の力を受けます。$bold(v)$ は円の接線の向き、$bold(B)$ は面に垂直なので、力は円板の半径の向きです。長さ $a$ の辺にそって積分した起電力は $B v a$ です。

    電流は、正方形の中を長さ $a$ だけ進み、その断面は幅 $a$、厚さ $h$ です。内部の抵抗は
    $ a / (sigma times a h) = 1 / (sigma h) $
    です。戻る道の抵抗も同じと見立てたので、回路の抵抗の合計は $2 \/ (sigma h)$ です（図2）。電流は、起電力をこれで割って
    $ I = (B v a) / (2 \/ (sigma h)) = (sigma h a B v) / 2 $
    です。磁場の中の長さ $a$ の部分を流れる電流が受ける力は、運動を妨げる向きに
    $ F = I a B = (sigma h a^2 B^2) / 2 v $
    です。係数に数値を入れます。
    $ F / v = (3.5 times 10^7 times 1.0 times 10^(-3) times (2.0 times 10^(-2))^2 times 0.30^2) / 2 = 0.63 "kg/s" $
    #kotae[$F = sigma h a^2 B^2 v \/ 2$、$F \/ v = 0.63$~kg/s（N·s/m と同じ単位）。]

    #zu([2], fig-model, [渦電流の道すじの見立て（左）と、同じものを回路で描いた図（右）。左の図で、磁場（緑）は紙面の裏から表へ向く。力 $F$（紫）は、速度（赤）と逆向き。])

    #strong[(2)]　円板の慣性モーメントを $J$ と書きます（電流 $I$ と分けるためです）。一様な円板では（質量）×（半径）² の半分で、質量は $rho pi b^2 h$ なので
    $ J = 1 / 2 (rho pi b^2 h) b^2 = 1 / 2 pi rho h b^4 $
    です。力 $F$ は軸から $r_0$ のところで回転を妨げるので、トルクは $-r_0 F$ です。$v = r_0 omega$ を使うと、回転の運動方程式は
    $ J (dif omega) / (dif t) = -r_0 F = -(sigma h a^2 B^2 r_0^2) / 2 omega $
    です。右辺は $omega$ に比例するので、$omega = omega_0 ee^(-t \/ T)$ と弱まります（$omega_0$ ははじめの角速度）。時間の目安 $T$ は、$J$ を右辺の係数で割ったものです。
    $ T = (pi rho h b^4) / (sigma h a^2 B^2 r_0^2) = (pi rho b^4) / (sigma a^2 B^2 r_0^2) $
    $b^4 = 1.0 times 10^(-4) space "m"^4$、$a^2 = 4.0 times 10^(-4) space "m"^2$、$r_0^2 = 6.4 times 10^(-3) space "m"^2$ なので、次のようになります。
    $ T = (pi times 2.7 times 10^3 times 1.0 times 10^(-4)) / (3.5 times 10^7 times 4.0 times 10^(-4) times 0.30^2 times 6.4 times 10^(-3)) approx 0.848 / 8.06 approx 0.11 "s" $

    厚さ $h$ は約分で消えました。円板を2倍に厚くすると、抵抗が半分になって力は2倍になりますが、慣性モーメントも2倍になるからです。

    止まるまでに回る角は、$omega$ を時間で積分したものです。
    $ integral_0^infinity omega_0 ee^(-t \/ T) dif t = omega_0 T $
    回転の数に直しても同じ関係なので、毎秒5回転なら $5 times 0.105 approx 0.5$ 回転です。
    #kotae[$T = pi rho b^4 \/ (sigma a^2 B^2 r_0^2) approx 0.11$~s。止まるまでに、およそ 0.5 回転。\ 厚さ $h$ は、力にも慣性モーメントにも同じ因子としてかかるので消える。]

    #strong[(3)]　$F$ は $v$ に比例するので、止まっているときの力は0です。坂の途中では、重力が車を動かそうとしますが、車が動きださないかぎり、ブレーキの力は生まれません。車は動きだします。坂がゆるければ、ブレーキの力が重力の分とつり合う速さで、ゆっくり下り続けます。止めておくには、摩擦を使う別のブレーキが要ります。

    見立てを確かめます。毎秒5回転のとき、角速度は $omega_0 = 2 pi times 5 approx 31.4$~rad/s、速さは $v = 0.080 times 31.4 approx 2.5$~m/s です。
    $ mu_0 sigma h v = 4 pi times 10^(-7) times 3.5 times 10^7 times 1.0 times 10^(-3) times 2.5 approx 0.11 $
    1より小さいので、渦電流の磁場を無視した見積もりは使えます。円板はこのあと遅くなるので、値はさらに小さくなります。1になる速さは、次のとおりです。
    $ v = 1 / (mu_0 sigma h) = 1 / (4 pi times 10^(-7) times 3.5 times 10^7 times 1.0 times 10^(-3)) approx 23 "m/s" $

    この量が目安になる理由も見ておきます。正方形を流れる電流を幅 $a$ で割った面電流密度 $K$ は $sigma h B v \/ 2$ です。面電流は、そのそばに $mu_0 K \/ 2$ くらいの磁場をつくるので、もとの磁場 $B$ との比は $mu_0 sigma h v \/ 4$ くらいです。はじめの速さでも約 3% しかありません。
    #kotae[止めておけない。止まっているときは、力が0だから。\ はじめの $mu_0 sigma h v$ は約 0.11 で、見積もりは使える。1になるのは約 23 m/s。]
  ]
  #verify(
    unit: [$sigma h a^2 B^2$ は（S/m）×m×m²×T² です。S = A/V、T·m² = V·s を使うと、（A/V）×（V·s）²/m² = A·V·s²/m² = J·s/m² で、J = kg·m²/s² なので kg/s になります。力を速さで割った単位と同じです。],
    limit: [$B -> 0$ でも $r_0 -> 0$ でも $T -> infinity$ で、制動トルクは消えます。磁場がなければ力がなく、軸の近くに磁場をかけても、うでの長さが0で、円板の速さも0だからです。],
    number: [エネルギーで確かめます。慣性モーメントは $J approx 4.2 times 10^(-4) "kg" dot "m"^2$ で、はじめの回転の運動エネルギーは $J omega_0^2 \/ 2 approx 0.21$~J です。はじめの熱の仕事率は $F v = 0.63 times 2.51^2 approx 4.0$~W です。割ると約 0.053 s で、これは $T$ の半分です。エネルギーは $omega^2$ に比例し、$ee^(-2 t \/ T)$ で減るので、合っています。],
  )
  #pitfall[
    - (1) で、戻る道の抵抗を忘れる誤りです。力が2倍の $sigma h a^2 B^2 v$、時間が半分の約 0.053 s になります。桁は変わらないので、見積もりとしては大きく外れませんが、問題の見立てとは違います。図2のように回路を描くと気づけます。
    - (2) で、$T$ が短いのは円板が薄いからだと考える誤りです。式から $h$ が消えることを確かめます。ただし、円板が車輪や車体につながっているときは、$J$ が円板だけで決まらないので、厚い円板ほど制動が強くなります。
    - (3) で、毎秒5回転を角速度 5 rad/s と取り違える誤りです。速さが 0.40 m/s、$mu_0 sigma h v$ が約 0.018 になります。1回転は $2 pi$~rad なので、角速度は約 31 rad/s です。
  ]
  #further[
    実際の電流は、正方形の外で大きく広がって戻るので、戻る道の抵抗は、ここでの見立てと2倍くらい違うことがあります。それでも、力が $sigma h a^2 B^2 v$ に比例することは変わりません。速さが 23 m/s に近づくと、渦電流の磁場がもとの磁場を弱めるので、力は速さに比例しては増えなくなります。
  ]
]
