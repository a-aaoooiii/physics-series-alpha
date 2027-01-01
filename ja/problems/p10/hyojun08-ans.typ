#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：p の変換（縦軸は PT を単位に）。T = 0.50 s（青）と T = 0.25 s（橙の破線）
#let one(f, f0, T) = {
  let u = calc.pi * (f - f0) * T
  if calc.abs(u) < 1e-6 { 0.5 } else { calc.sin(u) / (2 * u) }
}
#let fig-spec = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.66
  let sy = 3.1
  let X(f) = (f - 442) * sx
  line((X(435.5), 0), (X(449), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(449) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$f$（Hz）])
  line((X(435.7), -0.12), (X(435.7), 0.78 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(435.7), 0.78 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$tilde(p)(omega)$])
  line((X(435.7) - 0.06, 0.5 * sy), (X(435.7) + 0.06, 0.5 * sy), stroke: st)
  content((X(435.7) - 0.1, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$P T \/ 2$])
  line((X(435.7), 0.5 * sy), (X(448.3), 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(f => (X(f), sy * (one(f, 440, 0.5) + one(f, 444, 0.5))), 436, 448, n: 260, stroke: (paint: c.blue, thickness: 1.3pt))
  curve(f => (X(f), sy * (one(f, 440, 0.25) + one(f, 444, 0.25))), 436, 448, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for f in (436, 438, 440, 442, 444, 446, 448) {
    line((X(f), -0.05), (X(f), 0.05), stroke: st)
    content((X(f), -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$#f$])
  }
  line((X(446.2), 0.72 * sy), (X(446.9), 0.72 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  content((X(447.05), 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$T = 0.50$~s])
  line((X(446.2), 0.61 * sy), (X(446.9), 0.61 * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((X(447.05), 0.61 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$T = 0.25$~s])
})

// 図2：重ねた音の振れ幅 2P|cos 4πt|。T = 0.50 s と T = 0.050 s の範囲
#let fig-beat = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 15.0
  let sy = 0.8
  let env(t) = calc.abs(calc.cos(4 * calc.pi * t))
  let up = range(161).map(i => { let t = -0.3 + 0.6 * i / 160; (t * sx, sy * env(t)) })
  let dn = range(161).map(i => { let t = 0.3 - 0.6 * i / 160; (t * sx, -sy * env(t)) })
  line(..up, ..dn, close: true, fill: c.blue-l, stroke: none)
  line(..up, stroke: (paint: c.blue, thickness: 1.0pt))
  line(..dn, stroke: (paint: c.blue, thickness: 1.0pt))
  line((-0.32 * sx, 0), (0.335 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.335 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  rect((-0.025 * sx, -sy - 0.12), (0.025 * sx, sy + 0.12), fill: none, stroke: (paint: c.red, thickness: 1.0pt))
  content((0, sy + 0.17), anchor: "south", lab(size: 8pt, fill: c.red)[$T = 0.050$~s])
  line((-0.25 * sx, -sy - 0.32), (0.25 * sx, -sy - 0.32), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((0, -sy - 0.38), anchor: "north", lab(size: 8pt)[$T = 0.50$~s（うなり2回分）])
  for s in (-1, 1) { line((s * 0.25 * sx, -sy - 0.42), (s * 0.25 * sx, sy), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dotted")) }
})

#solution([8], level: "hyojun", title: [2つの音を聞き分けるのに要る時間], aim: [長さの限られた振動の変換を2つ重ねて、山が分かれる条件を時間の長さに直すこと。同じ結果を、うなりを使って時刻のグラフでも読むこと。], fuda: "10-10", back: [第10節の長さの限られた振動の変換と、減衰振動のスペクトル])[
  #plan[
    変換は足し算をそのまま通すので、2つの音の変換は、1つの音の変換を2つ足したものです。1つの山の位置と、最初に0になる場所を求めれば、2つの山が分かれる条件は、図の上の長さの比べ合いになります。

    (3) では、和を積に直して、音の強弱を時刻の関数として見ます。(4) は、音の長さを決めているのが録音の時間ではなく、おんさの弱まり方になった場合です。
  ]
  #solve[
    #strong[(1)]　$omega_1 = 2 pi f_1$ とします。$cos omega_1 t$ を $upright(e)^(ii omega_1 t)$ と $upright(e)^(-ii omega_1 t)$ の和の半分に分けると、正の振動数の山をつくるのは $upright(e)^(-ii omega_1 t)$ のほうです。その変換は
    $ P / 2 integral_(-T \/ 2)^(T \/ 2) upright(e)^(ii (omega - omega_1) t) dif t = P (sin ((omega - omega_1) T \/ 2)) / (omega - omega_1) $
    です。$omega - omega_1 = 2 pi (f - f_1)$ なので、振動数で書いて2つの音の分を足すと
    $ tilde(p)(omega) = P / (2 pi) [(sin pi (f - f_1) T) / (f - f_1) + (sin pi (f - f_2) T) / (f - f_2)] $
    です。$f$ を $f_1$ に近づけると、$sin pi (f - f_1) T approx pi (f - f_1) T$ なので、440 Hz の山の高さは $P T \/ 2$ です。最初に0になるのは、$pi (f - f_1) T = plus.minus pi$、つまり $f = f_1 plus.minus 1 \/ T$ です。

    2つの山のあいだで、440 Hz の山が最初に0になるのは $f_1 + 1 \/ T$、444 Hz の山が最初に0になるのは $f_2 - 1 \/ T$ です。これらが重なるか、離れている条件は
    $ f_1 + 1 / T <= f_2 - 1 / T quad "より" quad T >= 2 / (f_2 - f_1) = 2 / 4 = 0.50 "s" $
    です。$T = 0.50$~s では $1 \/ T = 2$~Hz なので、どちらの山も、頂上のほかは 2 Hz おきに0になります。436 Hz から 448 Hz まででは、440 Hz の山は 436、438、442、444、446、448 Hz で、444 Hz の山は 436、438、440、442、446、448 Hz で0です。
    - 440 Hz では、444 Hz の山がちょうど0なので、値は $P T \/ 2$ です。444 Hz でも同じです。
    - 436、438、442、446、448 Hz では、どちらも0なので、値は0です。
    グラフは図1の青で、2つの山のあいだで、いったん0まで下がります。
    #kotae[山の高さは $P T \/ 2$、最初の0は $f_1 plus.minus 1 \/ T$（$f_2$ も同じ）。$T = 2 \/ (f_2 - f_1) = 0.50$~s。\ グラフは 440 Hz と 444 Hz で $P T \/ 2$、436、438、442、446、448 Hz で0。]

    #zu([1], fig-spec, [2つの音の変換 $tilde(p)(omega)$。$T = 0.50$~s（青）では2つの山に分かれ、$T = 0.25$~s（橙の破線）では1つの山にまとまる。山の高さを比べられるように、どちらも $P T$ を単位にして描いた。])

    #strong[(2)]　$T = 0.25$~s では $1 \/ T = 4$~Hz なので、440 Hz の山は、ちょうど 444 Hz で最初に0になります。440 Hz での値は、440 Hz の山の高さ $P T \/ 2$ だけです。444 Hz でも同じです。

    442 Hz は、どちらの音からも 2 Hz 離れています。どちらの分も同じ値で、$sin (pi \/ 2) = 1$ なので（$pi times 2 times 0.25 = pi \/ 2$ です）、和は
    $ P / (2 pi) times (1 / 2 + 1 / 2) = P / (2 pi) $
    です。$T = 0.25$~s を使って $P T$ で割ると、$1 \/ (2 pi times 0.25) = 2 \/ pi approx 0.64$ なので、442 Hz での値は $0.64 P T$ です。440 Hz と 444 Hz での値 $0.50 P T$ より大きくなっています。2つの山に分かれるなら、まん中は谷になるはずです。ところが、まん中がいちばん高いので、グラフは 442 Hz を頂上とする1つの山です（図1の橙）。
    #kotae[440 Hz と 444 Hz で $0.50 P T$、442 Hz で約 $0.64 P T$。まん中が最も高い。]

    #strong[(3)]　和を積に直すと
    $ p(t) = 2 P cos (2 pi times 2 t) cos (2 pi times 442 t) $
    です。442 Hz の音の振れ幅が、$2 P |cos 4 pi t|$ でゆっくり変わる形です。$|cos 4 pi t|$ は、$4 pi t$ が $pi$ 進むごと、つまり 0.25 s ごとにくり返すので、うなりは1秒に4回です。これは、2つの振動数の差 4 Hz に等しくなっています。$T = 0.50$~s は、うなりの2回分です。

    $T = 0.050$~s の録音では、$t$ は $-0.025$~s から 0.025 s までです。端での振れ幅は $cos (4 pi times 0.025) = cos 0.314 approx 0.951$ から、まん中の約95%です。振れ幅の変化が5%しかないので、録音した波形は、442 Hz の1つの音とほとんど同じに見えます（図2）。2つの音だとわかるのは、振れ幅が小さくなってまた大きくなるようすまで、録音に入っているときです。
    #kotae[うなりは1秒に4回で、0.50 s はその2回分。\ $T = 0.050$~s では、振れ幅が5%しか変わらず、442 Hz の1つの音と区別できない。]

    #zu([2], fig-beat, [重ねた音の振れ幅（青の線にはさまれた範囲を、442 Hz で細かく振動する）。赤の枠は $T = 0.050$~s の録音に入る範囲で、振れ幅はほとんど変わらない。])

    #strong[(4)]　2つの音の角振動数の間隔は $2 pi times 4 = 8 pi$~rad/s です。$gamma <= 8 pi$~rad/s なので、Q値は
    $ omega_0 / gamma >= (2 pi times 440) / (8 pi) = 110 $
    です（444 Hz でも、ほとんど同じ値です）。振れ幅 $upright(e)^(-gamma t \/ 2)$ が $1 \/ upright(e)$ 倍になる時間は $t = 2 \/ gamma$ なので、次のようになります。
    $ 2 / gamma >= 2 / (8 pi) = 1 / (4 pi) approx 0.080 "s" $

    (1) の 0.50 s と値が違うのは、「分かれて見える」の決め方と、時間の測り方が違うからです。どちらの目安でも、要る時間が振動数の差に反比例することは同じです。
    #kotae[Q値は110以上。振れ幅が $1 \/ upright(e)$ 倍になる時間は 0.080 s 以上。]
  ]
  #verify(
    unit: [$tilde(p)$ の単位は、圧力の単位に s をかけたものです。$P T \/ 2$ も $P \/ (2 pi times 2 "Hz")$ も、そうなっています。$2 \/ (f_2 - f_1)$ は、1/Hz で s です。],
    limit: [2つの振動数を近づける（$f_2 - f_1 -> 0$）と、要る時間は限りなく長くなります。$f_1 = f_2$ なら1つの音なので、どれだけ長く録音しても分かれないことと合います。],
    number: [別の数でも試します。差が半分の 2 Hz なら、うなりは1秒に2回で、要る時間は 1.0 s、やはり2回分です。「うなり2回分」という読み方は、差の大きさによりません。],
  )
  #pitfall[
    #slip([最初に0になる場所を、振動数で $f_1 plus.minus 2 pi \/ T$ とする。], [$2 pi \/ T$ は角振動数 $omega$ の間隔です。振動数の間隔は、$2 pi$ で割った $1 \/ T$ です。], [要る時間が $4 pi \/ 4 approx 3.1$~s と出ます。うなりが12回以上も入る長さで、2回分よりずっと長いことから気づけます。])
    #slip([(3) で、$cos 4 pi t$ の周期 0.50 s から、うなりを1秒に2回とする。], [音の大きさを決めるのは、振れ幅の大きさ $|cos 4 pi t|$ です。$cos$ が $1$ のときも $-1$ のときも、音は大きくなります。], [うなりの回数は、2つの振動数の差 $444 - 440 = 4$ に等しいはずです。])
  ]
  #further[
    0.50 s の録音でも、分かれた山のてっぺんは、440 Hz と 444 Hz から少しだけ外側にずれています（約 0.25 Hz）。となりの山の裾が傾いているからです。録音を長くすると、裾が低くなり、ずれも小さくなります。
  ]
]
