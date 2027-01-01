#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：厚さ d = λ0（500 nm）の板（n = 1.5）の前・中・後ろの E/E0 と cB/E0。両方の面で場が 0 になる瞬間。
// 前：sin(2πz)、中：n^(∓1/2) sin(3πz)、後ろ：sin(2π(z − 1) + 3π)。z は λ0 で測る
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.95
  let h = 0.85
  let n = 1.5
  let wave(z, a) = if z < 0 { calc.sin(2 * calc.pi * z) } else if z <= 1 { a * calc.sin(2 * calc.pi * n * z) } else { calc.sin(2 * calc.pi * (z - 1) + 3 * calc.pi) }
  let y1 = 3.05
  rect((0, -1.35), (sx, y1 + 1.15), fill: c.blue-l, stroke: none)
  for x in (0, sx) { line((x, -1.35), (x, y1 + 1.15), stroke: (paint: c.sub, thickness: 0.6pt)) }
  content((-1.0 * sx, y1 + 1.25), anchor: "south", lab[真空])
  content((0.5 * sx, y1 + 1.25), anchor: "south", lab[ガラス])
  content((2.0 * sx, y1 + 1.25), anchor: "south", lab[真空])
  let panel(y0, a, col, name, labs) = {
    let g = (paint: c.line, thickness: 0.6pt, dash: "dashed")
    line((-2.0 * sx, y0), (3.05 * sx, y0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((3.05 * sx + 0.08, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
    for s in (1, -1) { line((-2.0 * sx, y0 + s * h), (3.0 * sx, y0 + s * h), stroke: g) }
    content((-2.0 * sx - 0.1, y0 + h), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
    content((-2.0 * sx - 0.1, y0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
    content((-2.0 * sx - 0.1, y0 - h), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
    content((-2.0 * sx - 0.75, y0), anchor: "east", lab(size: 8.5pt, fill: col, name))
    // 板がないときの続き（灰色の点線）
    curve(z => (z * sx, y0 + h * calc.sin(2 * calc.pi * z)), 1, 3, n: 80, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
    curve(z => (z * sx, y0 + h * wave(z, a)), -2, 0, n: 80, stroke: (paint: col, thickness: 1.3pt))
    curve(z => (z * sx, y0 + h * wave(z, a)), 0, 1, n: 80, stroke: (paint: col, thickness: 1.3pt))
    curve(z => (z * sx, y0 + h * wave(z, a)), 1.0001, 3, n: 80, stroke: (paint: col, thickness: 1.3pt))
  }
  panel(y1, 1 / calc.sqrt(n), c.blue, [$E \/ E_0$], none)
  panel(0, calc.sqrt(n), c.green, [$c B \/ E_0$], none)
  line((0, -1.6), (sx, -1.6), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.5 * sx, -1.68), anchor: "north", lab(size: 8pt)[500 nm])
})

#solution([7], level: "kihon", title: [ガラスの板を通ると、山は何個ぶん遅れるか], aim: [光の遅れを、時間と「山の数」の両方で数えること。板の中で変わるものと、板を出たあとも残るものを分けること。], fuda: "23-5", back: [第5節の「振動数は変わらず、波長が縮む」と、物質の中の強度])[
  #plan[ガラスの中では波長が $lambda_0 \/ n$ に縮むので、同じ厚さの中に並ぶ山の数が増えます。その差が、遅れの山の数です。(2) と (3) では、この差が $1 \/ 2$ や $1 \/ 10$ になる条件を立てます。

  (4) では、反射も吸収もないので、強度は板の前・中・後ろで同じです。そこから、板の中の電場と磁場の振幅を決めます。]
  #solve[
    #strong[(1)]　厚さ $d$ の中に並ぶ山の数は、厚さを波長で割ったものです。真空とガラスでは、それぞれ
    $ d / lambda_0 = (1.0 times 10^(-3)) / (500 times 10^(-9)) = 2000, quad d / (lambda_0 \/ n) = 1.50 times 2000 = 3000 $
    です。板を通る光は、板の反対側に着くまでに山 3000 個ぶん振動し、もう片方の光は、同じ距離を 2000 個ぶんで進みます。差の 1000 個ぶんだけ、板を通った光が遅れます。

    時間でも確かめます。厚さ $d$ を進む時間は、真空で $d \/ c$、ガラスで $n d \/ c$ なので、遅れは
    $ ((n - 1) d) / c = (0.50 times 1.0 times 10^(-3)) / (3.00 times 10^8) approx 1.67 times 10^(-12) "s" $
    です。光の周期は $lambda_0 \/ c approx 1.67 times 10^(-15)$~s なので、遅れは周期の 1000 倍です。山1個が通る時間が1周期なので、山の数と合います。
    #kotae[真空で 2000 個、ガラスで 3000 個。1000 個ぶん遅れる。\ 遅れの時間は 1.67 ps で、周期の 1000 倍。]

    #strong[(2)]　遅れの山の数は、$n d \/ lambda_0 - d \/ lambda_0 = (n - 1) d \/ lambda_0$ です。これが $1 \/ 2$ のとき、片方の山がもう片方の谷と並びます。$1 \/ 2$ に整数を足しても同じことが起こりますが、いちばん薄いのは $1 \/ 2$ のときです。
    $ ((n - 1) d) / lambda_0 = 1 / 2 quad "より" quad d = lambda_0 / (2 (n - 1)) = 500 / (2 times 0.50) = 500 "nm" $
    #kotae[500 nm。]

    #strong[(3)]　屈折率が $Delta n$ だけ増えると、遅れの山の数は $Delta n d \/ lambda_0 = 2000 Delta n$ だけ増えます。これを $1 \/ 10$ 以下にするには
    $ Delta n <= 0.10 / 2000 = 5.0 times 10^(-5) $
    でなければなりません。1 ℃ で $1.0 times 10^(-5)$ 変わるので、温度の変化は 5.0 ℃ 以下です。板が厚いほど、同じ $Delta n$ でも大きくずれます。
    #kotae[5.0 ℃ 以下（屈折率の変化で $5.0 times 10^(-5)$ 以下）。]

    #strong[(4)]　板の厚さは 500 nm です。真空の波長で数えると1個ぶん、ガラスの中の波長 $500 \/ 1.50 approx 333$~nm で数えると 1.5 個ぶんにあたります。

    振幅は、強度から決めます。反射も吸収もないので、強度はどこでも同じです。物質の中の強度は $n c epsilon_0 E^2 \/ 2$（$E$ は電場の振幅）なので、板の中の電場の振幅を $E_1$ とすると
    $ 1 / 2 n c epsilon_0 E_1^2 = 1 / 2 c epsilon_0 E_0^2 quad "より" quad E_1 = E_0 / sqrt(n) approx 0.82 E_0 $
    です。磁場の振幅は、板の中では電場の $n \/ c$ 倍なので、$c B_1 = n E_1 = sqrt(n) E_0 approx 1.22 E_0$ です。

    境目では、電場の接線成分はつながるはずです。それなのに振幅が変わるのは、反射する波を省いたためです。実際には、板の前の電場は、入ってくる波と反射する波の和で、その和が板の中の電場とつながっています。

    板の後ろは真空なので、波長も、電場と磁場の振幅も、板の前と同じ値に戻ります。戻らないのは、位相です。板がなかったときの波（図1の点線）と比べると、山と谷が入れかわっています。
    #kotae[図1。板の中では、波長が $2 \/ 3$、電場が 0.82 倍、磁場が 1.22 倍。\ 板を出ると、すべてもとに戻り、位相の遅れだけが残る。]

    #zu([1], fig-k07, [厚さ 500 nm の板の前・中・後ろの電場（青）と磁場（緑）。灰色の点線は、板がないときの波。板の後ろでは、振幅も波長ももとに戻り、山と谷が入れかわっている。])
  ]
  #verify(
    limit: [$n -> 1$ では、(1) の遅れは0になります。(2) の厚さ $lambda_0 \/ (2 (n - 1))$ は限りなく大きくなります。真空と同じ板では、いくら厚くしても差がつかないので、合っています。],
    other: [板の中のエネルギーの流れ $E B \/ mu_0$ は、電場と磁場の振幅の積に比例します。$(1 \/ sqrt(n)) times sqrt(n) = 1$ なので、板の前と同じです。],
  )
  #pitfall[
    - 遅れの時間を $n d \/ c = 5.0$~ps とする→これは板を通りぬける時間です。遅れは、同じ厚さの真空を進む時間 3.33 ps を引いた残りです。→5.0 ps は周期の 3000 倍で、遅れの山の数 1000 個と合わないので、気づけます。
    - (2) で、ガラスの中の波長の半分の 167 nm とする→この厚さを進むあいだに、もう片方の光も真空の中を進んでいます。→遅れの山の数を計算すると、$0.50 times 167 \/ 500 approx 0.17$ 個で、$1 \/ 2$ にならないので、気づけます。
    - (4) で、電場が 0.82 倍になったので、光が弱くなったと考える→強度は $n E^2$ に比例し、$1.5 times 0.82^2 approx 1$ で変わりません。→板を出たあと、電場がもとの振幅に戻ることからも、エネルギーが失われていないとわかります。
  ]
  #further[2つの光を重ね直すと、残った位相の遅れが、明るさの違いになって見えます。山と山が重なれば明るく、山と谷が重なれば暗くなります。この方法で、薄い膜の厚さや、屈折率のわずかな変化を測れます。第24巻第4節「光の干渉」で扱います。]
]
