#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：1番目の帯の E/E0 = (ka)² と Ka。gka = 3。破線：動かす前（cos Ka = F）。
// 青：動かした後（b = 0.05a、cos 2Ka = 2F² − 1 − 2g² sin² kb）。下の枝 ka = 1.97147〜2.37820、上の枝 2.53646〜3.15332（checks で確かめる）
#let F10(x) = calc.cos(x) + 3 * calc.sin(x) / x
#let G10(x) = 2 * calc.pow(F10(x), 2) - 1 - 2 * calc.pow(3 / x * calc.sin(0.05 * x), 2)
#let fig-split = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.58)
  let y0 = 3
  let st = (paint: c.sub, thickness: 0.5pt)
  let PI = calc.pi
  let cl(v) = calc.max(-1.0, calc.min(1.0, v))
  let Y(e) = (e - y0) * sy
  rect((0, Y(calc.pow(2.3782, 2))), (PI * sx, Y(calc.pow(2.53646, 2))), fill: c.gray-l, stroke: none)
  line((0, 0), (3.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.5 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$K a$])
  line((0, 0), (0, Y(10.9)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, Y(11.05)), anchor: "south", lab(size: 8pt, fill: c.sub)[$E \/ E_0$])
  for v in (4, 6, 8, 10) {
    line((-0.06, Y(v)), (0.06, Y(v)), stroke: st)
    content((-0.12, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  for (v, t) in ((0, [$0$]), (PI / 2, [$pi \/ 2$]), (PI, [$pi$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((PI / 2 * sx, 0), (PI / 2 * sx, Y(10.4)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((PI * sx, 0), (PI * sx, Y(10.4)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line(..range(0, 201).map(i => { let x = 1.97648 + (PI - 1.97648) * i / 200; (calc.acos(cl(F10(x))) / 1rad * sx, Y(x * x)) }), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line(..range(0, 201).map(i => { let x = 1.97147 + (2.3782 - 1.97147) * i / 200; (calc.acos(cl(G10(x))) / 1rad / 2 * sx, Y(x * x)) }), stroke: (paint: c.blue, thickness: 1.5pt))
  line(..range(0, 201).map(i => { let x = 2.53646 + (3.15332 - 2.53646) * i / 200; ((PI - calc.acos(cl(G10(x))) / 1rad / 2) * sx, Y(x * x)) }), stroke: (paint: c.blue, thickness: 1.5pt))
  content((0.12 * sx, Y(6.05)), anchor: "west", lab(size: 8pt, fill: c.sub)[新しい禁制帯])
  content((2.0 * sx, Y(4.6)), anchor: "west", lab(size: 8pt, fill: c.orange)[破線：動かす前])
  content((0.12 * sx, Y(8.4)), anchor: "west", lab(size: 8pt, fill: c.blue)[実線：動かした後])
})

#solution([10], level: "hyojun", title: [壁を2つずつ寄せると、帯のまんなかが割れる], aim: [くり返しの単位に壁が2つある列で、行列の積のトレースから、とれるエネルギーの条件を作ること。小さなずれで開くすき間の幅を、1次の近似で求めること。], fuda: "39-7", back: [第7節の波動関数の転送行列、トレースと許容帯の条件])[
  #plan[
    くり返しの単位は「$a + b$ の区間と壁」と「$a - b$ の区間と壁」の2つなので、1つ分の行列は $M(a - b) M(a + b)$ です。要るのはトレースだけなので、積の対角の成分だけを計算します。

    できた式を $F$ でまとめると、もとの帯の条件との違いが、$2 g^2 sin^2 k b$ という1つの項に集まります。あとは、その項のせいで $cos 2 K a$ が $-1$ より小さくなるところを探します。
  ]
  #solve[
    #strong[(1)]　$s_1 = a + b$、$s_2 = a - b$ と書くと、$s_1 + s_2 = 2 a$、$s_1 - s_2 = 2 b$ です。積 $M(s_2) M(s_1)$ の左上の成分は、$M(s_2)$ の1行目と $M(s_1)$ の1列目をかけて足したものです。
    $ (1 - ii g)^2 ee^(ii k (s_1 + s_2)) + (-ii g)(ii g) ee^(ii k (s_1 - s_2)) = (1 - ii g)^2 ee^(2 ii k a) + g^2 ee^(2 ii k b) $
    右下の成分も同じように計算すると、$(1 + ii g)^2 ee^(-2 ii k a) + g^2 ee^(-2 ii k b)$ です。これは左上の成分の複素共役なので、トレースは左上の実部の2倍です。

    $(1 - ii g)^2 = 1 - g^2 - 2 ii g$ なので、$(1 - ii g)^2 ee^(2 ii k a)$ の実部は $(1 - g^2) cos 2 k a + 2 g sin 2 k a$ です。$2 cos 2 K a = op("tr")$ の両辺を2で割ると
    $ cos 2 K a = (1 - g^2) cos 2 k a + 2 g sin 2 k a + g^2 cos 2 k b $
    です。右辺を $F$ で書くために、$2 F^2 - 1$ を計算しておきます。
    $ 2 F^2 - 1 &= 2 cos^2 k a - 1 + 4 g sin k a cos k a + 2 g^2 sin^2 k a \
    &= cos 2 k a + 2 g sin 2 k a + g^2 (1 - cos 2 k a) $
    2つの式をくらべると、$cos 2 K a$ は、$2 F^2 - 1$ より $g^2 (1 - cos 2 k b)$ だけ小さいことがわかります。最後に $1 - cos 2 k b = 2 sin^2 k b$ を使うと、示したい式になります。
    $ cos 2 K a = 2 F^2 - 1 - g^2 (1 - cos 2 k b) = 2 F^2 - 1 - 2 g^2 sin^2 k b $
    #kotae[$M(a - b) M(a + b)$ のトレースを $2 F^2 - 1$ でまとめると、残りが $-2 g^2 sin^2 k b$ になる。]

    #strong[(2)]　$b = 0$ では $cos 2 K a = 2 F^2 - 1$ です。左辺は $2 cos^2 K a - 1$ なので、$cos^2 K a = F^2$ です。$abs(F) <= 1$ のときだけ実数の $K$ があり、もとの帯と同じです。

    $b != 0$ のとき、右辺が $-1$ より小さくなると、実数の $K$ がなくなります。その条件は $2 F^2 - 2 g^2 sin^2 k b < 0$、つまり
    $ abs(F) < abs(g sin k b) $
    です。もとの帯では、$F$ は許容帯の中で1から $-1$ まで（または逆に）変わるので、途中で必ず0を通ります。$F = 0$ では、$sin k b != 0$ であるかぎり、この不等式が成り立ちます。もとの条件 $cos K a = F$ で言えば、$F = 0$ は $K a = pi \/ 2$、つまり帯のちょうどまんなかです。
    #kotae[$b = 0$ なら $cos^2 K a = F^2$ で、もとの帯と同じ。\ 新しい禁制帯は $abs(F) < abs(g sin k b)$ のところで、もとの帯のまんなか $K a = pi \/ 2$ に開く。]

    #strong[(3)]　$F = 0$ の近くでは、$k a$ が2.46から $delta$ だけずれると、1次の近似で $F approx -1.89 delta$ です。不等式の右側は、$k b = 0.05 times 2.46 = 0.123$ と、小さい角の $sin 0.123 approx 0.123$ から
    $ g sin k b approx 1.22 times 0.123 approx 0.150 $
    です。せまい範囲なので、この値は変わらないとみなします。禁制帯の端は
    $ 1.89 abs(delta) = 0.150, quad abs(delta) approx 0.079 $
    です。禁制帯は $k a = 2.46 - 0.08 = 2.38$ から $2.46 + 0.08 = 2.54$ までです。エネルギーは $E = (k a)^2 E_0$ なので、その幅は
    $ (2.54^2 - 2.38^2) E_0 = (2.54 + 2.38)(2.54 - 2.38) E_0 approx 0.79 E_0 $
    で、約 $0.8 E_0$ です。もとの禁制帯の幅は $(4.35^2 - pi^2) E_0$ で、約 $9 E_0$ です。新しい禁制帯は、その1割足らずです。

    動かす前の帯は、$K a = 0$ の $(1.98)^2 approx 3.9$ から、$K a = pi$ の $pi^2 approx 9.9$ まで、切れ目なく上がります（図2）。動かした後の (1) の式には、1つのエネルギーに $K a$ と $pi - K a$ の2つが合います。動かす前の曲線に近いほうをとると、$K a = pi \/ 2$ で切れて、5.7から6.4までのエネルギーがとれなくなります。
    #kotae[$k a = 2.38$ から $2.54$ まで。幅は約 $0.8 E_0$ で、もとの禁制帯（約 $9 E_0$）の1割足らず。グラフは図2。]

    #zu([2], fig-split, [1番目の許容帯の $E$ と $K a$ の関係（$g k a = 3$）。橙の破線は壁を動かす前、青の実線は $b = 0.05 a$ だけ動かした後。$K a = pi \/ 2$ で帯が2つに割れる。まんなかから離れると、ほとんど重なる。])

    #strong[(4)]　同じ $K$ で、動かす前と後の $F$ をくらべます。(1) の左辺は $2 cos^2 K a - 1$ なので
    $ F^2 = cos^2 K a + g^2 sin^2 k b $
    です。動かす前は、右辺の2つめの項がありません。$K$ が同じなら、動かした後のほうが $F^2$ が大きくなります。

    $K a$ が0から $pi \/ 2$ までの、下の半分の状態では $F > 0$ です。だから、$F$ は前より大きくなります。1番目の帯では、$k a$ が増えると $F$ は減るので、$F$ が大きくなるには、$k a$ が小さくならなければなりません。エネルギー $(k a)^2 E_0$ は下がります。とくに、まんなかの近くで大きく下がります（図2）。電子の入っている状態は、どれも下がるので、電子のエネルギーの合計も下がります。
    #kotae[下がる。どの $K$ でも $F^2$ が大きくなり、下の半分では $k a$ が小さくなるから。]
  ]
  #verify(
    unit: [$g$、$k a$、$k b$、$F$ は、どれも単位のない数です。エネルギーの幅は、$E_0$ を単位として表しています。],
    limit: [$b -> a$ とすると、壁が2つずつ重なり、間隔 $2 a$、強さ2倍（$g$ が2倍）の列になるはずです。(1) の途中の、$cos 2 k a$ と $cos 2 k b$ で書いた式に $b = a$ を入れると、$cos 2 K a = cos 2 k a + 2 g sin 2 k a$ となり、たしかに合います。],
    number: [近似を使わずに、$2 F^2 - 1 - 2 g^2 sin^2 k b = -1$ を数値で解くと、$k a = 2.378$ と2.536で、幅は $0.78 E_0$ です。1次の近似の値と、ほぼ一致します。],
  )
  #pitfall[
    #slip([$M(a + b)$ と $M(a - b)$ のトレースを、別々に求めてかける], [トレースは、行列の積では、それぞれの積になりません。], [$b = 0$ を入れても、$2 cos 2 K a = 4 F^2$ となり、$2 F^2 - 1$ に戻りません。$F = 1$ では $cos 2 K a = 2$ になってしまいます。])
    #slip([(3) で、$k a$ の片側のずれ0.079を、禁制帯の幅とする], [条件は $abs(F) < 0.150$ なので、$F = 0$ の上と下の両方に広がります。], [幅が $0.39 E_0$ と、半分になります。禁制帯の端が2つ出ることを、$F = +0.150$ と $F = -0.150$ で別々に確かめると気づけます。])
  ]
  #further[
    壁（原子）を動かすのにも、エネルギーが要ります。電子のエネルギーの下がり方のほうが大きければ、等しい間隔の列はひとりでに対になり、帯がちょうど半分だけ埋まっていた列に、すき間が開きます。電子が帯のどこまで入っているかで、電気の通りやすさが決まることは、第53巻第5節「金属と絶縁体」で扱います。
  ]
]
