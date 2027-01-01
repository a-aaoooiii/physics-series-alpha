#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：水の速さ f(s)（b = 2a。縦は aΩ を1とする）。内側だけを同じ角速度で回る円板とみた Ωs（灰の破線）も描く
#let fig-f = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.6, 2.2)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (2.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.4 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a Omega$])
  line((-0.06, sy), (0.06, sy), stroke: st)
  for (k, tx) in ((1, [$a$]), (2, [$2 a$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  line((0, 0), (sx, sy), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  curve(x => (x * sx, (4 / x - x) / 3 * sy), 1, 2, n: 60, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(x => (x * sx, sy / x), 1, 2.25, n: 60, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dotted"))
  line((sx, 0), (sx, sy), stroke: (paint: c.line, thickness: 0.5pt))
  content((0.5 * sx - 0.12, 0.5 * sy + 0.05), anchor: "south-east", lab(fill: c.sub)[内側の円筒 $Omega s$])
  content((1.3 * sx, 0.42 * sy), anchor: "north-east", lab(fill: c.blue)[水 $f(s)$])
  content((1.6 * sx, 0.66 * sy), anchor: "south-west", lab(fill: c.orange)[$b -> infinity$ のとき])
})

#solution([8], level: "hyojun", title: [回る2つの円筒のあいだの水], aim: [向きが場所で変わるベクトル場のラプラシアンを、公式で正しく計算すること。回転を、となり合う円の循環の差として読み、羽根車の回る向きを説明すること。], fuda: "16-2, 16-6, 16-7", back: [第7節の回転の回転の公式、第6節の円筒座標の回転、第2節の羽根車])[
  #plan[
    $hat(bold(phi))$ は場所によって向きが変わるので、$f$ のラプラシアンに $hat(bold(phi))$ をつけただけでは、$nabla^2 bold(v)$ になりません。円筒座標の回転の式を2回使い、公式から計算します。

    (2) では、方程式を展開せずに $((1 \/ s)(s f)')' = 0$ の形のまま2回積分すると、早く解けます。(3) の説明では、内側の円と外側の円の循環を比べます。
  ]
  #solve[
    #strong[(1)]　$bold(v)$ の成分は $v_phi = f(s)$ だけです。円筒座標の回転の式で残るのは、$bold(e)_z$ 成分だけです。
    $ op("rot") bold(v) = g(s) bold(e)_z, quad g(s) = 1 / s (s f)' $
    もう1回、回転をとります。$z$ 成分だけの場 $g(s) bold(e)_z$ では、$hat(bold(s))$ 成分 $(1 \/ s) partial g \/ partial phi$ は0で、$hat(bold(phi))$ 成分 $-partial g \/ partial s$ が残ります。
    $ op("rot") (op("rot") bold(v)) = -g' hat(bold(phi)) $

    発散の式で残るのは $(1 \/ s) partial f \/ partial phi$ の項ですが、$f$ は $phi$ によらないので、発散は0です。公式を $nabla^2 bold(v)$ について解きます。
    $ nabla^2 bold(v) = nabla (op("div") bold(v)) - op("rot") (op("rot") bold(v)) = g' hat(bold(phi)) $
    積の微分から $g = f' + f \/ s$ です。もう1回 $s$ で微分すると、示す式が得られます。
    $ g' = f'' + f' / s - f / s^2 $

    $f$ だけのラプラシアンは $nabla^2 f = f'' + f' \/ s$ です。$-f \/ s^2$ は、$hat(bold(phi))$ の向きが場所で変わることから来ます。$x$ 成分で見ると、$v_x = -f sin phi$ は、$s$ だけでなく $phi$ にもよります。円筒座標のラプラシアンの $phi$ の項は
    $ 1 / s^2 (partial^2) / (partial phi^2) (-f sin phi) = (f sin phi) / s^2 = -1 / s^2 (-f sin phi) $
    で、$v_x$ の $-1 \/ s^2$ 倍です。$y$ 成分 $f cos phi$ でも同じなので、合わせて $-(f \/ s^2) hat(bold(phi))$ になります。
    #kotae[公式から $nabla^2 bold(v) = ((s f)' \/ s)' hat(bold(phi))$。$-f \/ s^2$ は、$hat(bold(phi))$ の向きが $phi$ とともに変わる分。]

    #strong[(2)]　$nabla^2 bold(v) = bold(0)$ は $((1 \/ s)(s f)')' = 0$ です。かっこの中は定数なので、$2 A$ とおきます（$A$、$B$ は定数）。両辺に $s$ をかけて、もう1回積分します。
    $ 1 / s (s f)' = 2 A, quad (s f)' = 2 A s, quad s f = A s^2 + B $
    したがって $f = A s + B \/ s$ です。

    定数は、円筒の表面の条件から決めます。外側の表面は止まっているので、$f(b) = 0$ から $B = -A b^2$ です。内側の表面の速さは $a Omega$ なので
    $ f(a) = A a - (A b^2) / a = -(A (b^2 - a^2)) / a = a Omega, quad A = -(a^2 Omega) / (b^2 - a^2) $
    です。$A$ と $B$ を戻すと、次の答えになります。
    $ f(s) = (a^2 Omega) / (b^2 - a^2) (b^2 / s - s) $
    #kotae[$f(s) = (a^2 Omega \/ (b^2 - a^2)) (b^2 \/ s - s)$。]

    #strong[(3)]　回転の $bold(e)_z$ 成分は、(1) の $g = (1 \/ s)(s f)'$ で、(2) から $2 A$ です。
    $ op("rot") bold(v) = -(2 a^2 Omega) / (b^2 - a^2) bold(e)_z $
    場所によらず、水の中のどこでも同じです。羽根車の角速度は、軸の向きの回転の成分の半分なので、$A$ です。$b = 2 a$ では
    $ A = -(a^2 Omega) / (4 a^2 - a^2) = -Omega / 3 $
    です。負なので、時計回りに、内側の円筒の3分の1の速さで回ります。

    理由を、$z$ 軸を中心とする半径 $s$ の円の循環 $2 pi s f(s)$ で説明します。内側の表面では $2 pi a times a Omega = 2 pi a^2 Omega$ で、外側の表面では水が止まっているので0です。外へ行くほど、循環は減ります。

    2つの円にはさまれた領域にストークスの定理を使うと、回転の面積分は「外側の循環 $-$ 内側の循環」で、$-2 pi a^2 Omega$ です。負なので、水の回転は時計回りの向きになります。

    羽根車の腕で言うと、円にそった腕は、流れが曲がっているので反時計回りに $f \/ s$ で回されます。けれども、半径の向きの腕は、外ほど流れが遅いので時計回りに回され、こちらのほうが速いのです（図2）。
    #zu([2], fig-f, [$b = 2 a$ のときの水の速さ $f(s)$（青）。$b -> infinity$ のときの $a^2 Omega \/ s$（橙の点線）より、速く0へ減る。])
    #kotae[$op("rot") bold(v) = -(2 a^2 Omega \/ (b^2 - a^2)) bold(e)_z$。羽根車は時計回りに $Omega \/ 3$。円の循環が、内側の $2 pi a^2 Omega$ から外側の0へ減るから。]

    #strong[(4)]　(2) の式の分子と分母を $b^2$ で割ると
    $ f(s) = (a^2 Omega) / (1 - a^2 \/ b^2) (1 / s - s / b^2) $
    です。$b -> infinity$ では、$a^2 \/ b^2$ も $s \/ b^2$ も0に近づくので、$f -> a^2 Omega \/ s$ です。これは、$z$ 軸のまわりの渦の場です。回転 $-2 a^2 Omega \/ (b^2 - a^2)$ は、分母が限りなく大きくなるので、0に近づきます。
    #kotae[$f -> a^2 Omega \/ s$（渦の場）、回転は0に近づく。]
  ]
  #verify(
    unit: [$a^2 \/ (b^2 - a^2)$ には単位がなく、$b^2 \/ s - s$ は m なので、$f$ は $Omega$ の 1/s に m をかけた m/s です。回転は $Omega$ と同じ 1/s です。],
    limit: [すきまがとても狭い（$b$ が $a$ に近い）ときは、$b^2 - s^2$ を $2 a (b - s)$ で、$b^2 - a^2$ を $2 a (b - a)$ で近似できます。すると $f approx a Omega (b - s) \/ (b - a)$ で、速さは $a Omega$ から0まで、まっすぐに減ります。],
    number: [$b = 2 a$ で、水の断面積は $pi (4 a^2 - a^2) = 3 pi a^2$ です。回転 $-2 Omega \/ 3$ をかけると $-2 pi a^2 Omega$ で、内側の円と外側の円の循環の差と一致します。],
  )
  #pitfall[
    #slip([(2) で、$nabla^2 f = f'' + f' \/ s = 0$ を解き、$f = a Omega ln(b \/ s) \/ ln(b \/ a)$ とする], [$hat(bold(phi))$ の向きが変わる分 $-f \/ s^2$ を落としています。], [$b = 2 a$、$s = 1.5 a$ では約 $0.42 a Omega$ で、正しい値の約 $0.39 a Omega$ と近く、値を見ても気づけません。2つの円筒が同じ角速度 $Omega$ で回る場合を考えます。水は全体が $f = Omega s$ で回るはずですが、これは $f'' + f' \/ s = Omega \/ s$ となり、誤った方程式を満たしません。])
    #slip([(3) で、水が反時計回りに流れているから、羽根車も反時計回りだとする], [羽根車が回る向きは、流れの向きではなく、となりどうしの流れのちがいで決まります。], [半径の向きの腕の、両端の水の速さを図2で比べます。])
  ]
  #further[
    2つの円筒を同じ角速度で回せば回転は $2 Omega$、外側を限りなく遠ざければ0、外側を止めれば負です。内側と外側の円の循環を決めると、あいだの回転が決まります。(2) で認めた $nabla^2 bold(v) = bold(0)$ は、水の粘りけを入れた運動方程式から出ます（第59巻第7節「ナビエ-ストークス方程式」）。
  ]
]
