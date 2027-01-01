#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左＝60°で交わる2つの平面波の山と、強め合う縞。右＝縞を横切る向きの強さ（時刻0と 0.125 s 後）
#let fig-cross = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 1.0
  let W = 5.2
  let H = 4.0
  let cs = calc.cos(30deg)
  let sn = 0.5
  let y0 = 2.0
  // 縞（山どうしが重なる高さ y = y0 + mλ）
  for m in (-1, 0, 1) { rect((0, y0 + m * lam - 0.2), (W, y0 + m * lam + 0.2), fill: c.orange-l, stroke: none) }
  // 山の線：x cos30° ± (y − y0) sin30° = nλ
  let wave(sg, col, dash) = {
    for n in range(-2, 8) {
      let f(y) = (n * lam - sg * (y - y0) * sn) / cs
      let y1 = 0.0
      let y2 = H
      // 0 ≤ x ≤ W に収まる範囲に切る
      let ya = y0 + sg * (n * lam - 0) / sn
      let yb = y0 + sg * (n * lam - W * cs) / sn
      let lo = calc.max(0, calc.min(ya, yb))
      let hi = calc.min(H, calc.max(ya, yb))
      if hi - lo > 0.05 { line((f(lo), lo), (f(hi), hi), stroke: (paint: col, thickness: 0.8pt, dash: dash)) }
    }
  }
  wave(1, c.blue, "solid")
  wave(-1, c.green, "dashed")
  rect((0, 0), (W, H), stroke: (paint: c.line, thickness: 0.5pt))
  // 波数ベクトル
  let O = (-2.2, y0)
  arr(O, (O.at(0) + 1.5 * cs, O.at(1) + 1.5 * sn), color: c.blue, w: 1.2pt)
  arr(O, (O.at(0) + 1.5 * cs, O.at(1) - 1.5 * sn), color: c.green, w: 1.2pt)
  arr((O.at(0) + 1.5 * cs, O.at(1) - 1.5 * sn + 0.03), (O.at(0) + 1.5 * cs, O.at(1) + 1.5 * sn - 0.03), color: c.red, w: 1.2pt)
  content((O.at(0) + 0.6, O.at(1) + 0.62), anchor: "south", lab(fill: c.blue)[$bold(k)_1$])
  content((O.at(0) + 0.6, O.at(1) - 0.62), anchor: "north", lab(fill: c.green)[$bold(k)_2$])
  content((O.at(0) + 1.5 * cs, O.at(1) + 1.5 * sn + 0.1), anchor: "south", lab(fill: c.red)[$bold(k)_1 - bold(k)_2$])
  content((O.at(0) + 0.42, O.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[$60 degree$])
  // 間隔
  // 右：強さ
  let ox = W + 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox, -0.05), (ox, H + 0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox - 0.05, 0), (ox + 2.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[強さ])
  content((ox + 2.0, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$4 I_0$])
  line((ox + 2.0, -0.05), (ox + 2.0, 0.05), stroke: st)
  curve(y => (ox + 1 + calc.cos(2 * calc.pi * (y - y0) / lam), y), 0, H, n: 200, stroke: (paint: c.orange, thickness: 1.2pt))
  curve(y => (ox + 1 + calc.cos(2 * calc.pi * (y - 0.25 - y0) / lam), y), 0, H, n: 200, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((ox + 2.3, y0), (ox + 2.3, y0 + lam), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((ox + 2.38, y0 + lam / 2), anchor: "west", lab(size: 8pt)[0.50 m])
  arr((ox + 2.3, y0 + 1.25), (ox + 2.3, y0 + 1.95), color: c.red, w: 1.0pt)
  content((ox + 2.42, y0 + 1.6), anchor: "west", lab(size: 8pt, fill: c.red)[1.0 m/s])
})

#solution([8], level: "hyojun", title: [うなりと縞を、1つの式で見る], aim: [2つの波の位相の差だけで、強め合う場所と時刻が決まることを読むこと。場所で強弱が並ぶ縞と、時刻で強弱がくり返すうなりを、同じ式の2つの見え方として結びつけること。], fuda: "11-9, 11-10, 11-11, 4-2", back: [第9節の2つの正弦波の重ね合わせと群速度、第10節の平面波、第11節の交わる平面波の縞、第4巻第2節の内積])[
  #plan[
    #par(justify: false)[2つの波の位相の差には、場所で変わる項 $(bold(k)_1 - bold(k)_2) dot bold(r)$ と、時刻で変わる項 $(omega_1 - omega_2) t$ が並んで入ります。位相の差が $2 pi$ の整数倍になる場所が、時刻とともにどう動くかを追えば、縞の速さがわかります。(4) では、歩く人の場所を時刻の関数として入れて、その人にとっての位相の差を調べます。]
  ]
  #solve[
    #strong[(1)]　2つの波の位相を $theta_1 = bold(k)_1 dot bold(r) - omega_1 t$、$theta_2 = bold(k)_2 dot bold(r) - omega_2 t$ とします。和の2乗を展開し、積を和に直す式 $2 cos theta_1 cos theta_2 = cos(theta_1 - theta_2) + cos(theta_1 + theta_2)$ を使います。
    $ (u_1 + u_2)^2 = a^2 [cos^2 theta_1 + cos^2 theta_2 + cos(theta_1 - theta_2) + cos(theta_1 + theta_2)] $

    数周期にわたって平均します。$cos^2 theta_1$ と $cos^2 theta_2$ の平均は $1 \/ 2$ です。$cos(theta_1 + theta_2)$ は速く振動するので、平均は0です。$cos(theta_1 - theta_2)$ は、角振動数の差 $omega_1 - omega_2$ でゆっくり変わるだけなので、この短い時間ではほとんど一定で、そのまま残ります。
    $ I = a^2 [1 / 2 + 1 / 2 + cos(theta_1 - theta_2)] = 2 I_0 [1 + cos(theta_1 - theta_2)] $
    $theta_1 - theta_2$ を書き直すと、問題文の式になります。
    #kotae[2乗を展開した4つの項のうち、速く振動する $cos(theta_1 + theta_2)$ だけが平均で消え、ゆっくり変わる $cos(theta_1 - theta_2)$ が残る。]

    #strong[(2)]　$bold(K) = bold(k)_1 - bold(k)_2$、$Delta omega = omega_1 - omega_2$ とおきます。強め合うのは、$m$ を整数として
    $ bold(K) dot bold(r) - Delta omega dot t = 2 pi m $
    となる場所です。$bold(K)$ の向きに測った位置 $X = bold(K) dot bold(r) \/ abs(bold(K))$ を使うと、$bold(K) dot bold(r) = abs(bold(K)) X$ なので
    $ X = (2 pi m) / abs(bold(K)) + (Delta omega) / abs(bold(K)) t $
    となります。1つの $m$ は、$X$ が一定の平面、つまり $bold(K)$ に垂直な平面を表します。となりの平面との間隔は $2 pi \/ abs(bold(K))$ で、どの平面も、速さ $abs(Delta omega) \/ abs(bold(K))$ で $bold(K)$ に平行に動きます。$Delta omega > 0$ なら $bold(K)$ の向き、$Delta omega < 0$ なら逆の向きです。

    - （ア）$Delta omega = 0$ なので、並びは動きません。交わる2つの平面波が作る、止まった干渉の縞です。
    - （イ）$abs(bold(K))$ は波数の差 $Delta k$ なので、速さは $abs(Delta omega \/ Delta k)$ です。これは、うなりの強弱の模様（包絡線）が進む速さです。2つの波数を近づけると、群速度 $dif omega \/ upright(d) k$ になります。
    #kotae[位相の差が $2 pi m$ の平面が、$bold(k)_1 - bold(k)_2$ に平行に、速さ $abs(omega_1 - omega_2) \/ abs(bold(k)_1 - bold(k)_2)$ で動く。（ア）は止まった干渉の縞、（イ）は、うなりの包絡線で、群速度で進む。]

    #strong[(3)]　波長は $340 \/ 680 = 0.50$~m です。2つの波数ベクトルは、長さが同じ $k = 2 pi \/ lambda$ で、なす角が $60 degree$ なので、2つと $bold(K)$ は正三角形を作ります（図1の左）。したがって $abs(bold(K)) = k$ で、間隔は次のとおりです。
    $ (2 pi) / abs(bold(K)) = (2 pi) / k = lambda = 0.50 "m" $

    一方を 682~Hz にすると、$abs(Delta omega) = 2 pi times 2$~rad/s です。波数の大きさは $2 \/ 680 approx 0.3$% しか変わらないので、$abs(bold(K))$ は同じとします。並びの速さは
    $ abs(Delta omega) / abs(bold(K)) = 2 times (2 pi) / abs(bold(K)) = 2 times 0.50 = 1.0 "m/s" $
    です（図1の右）。止まっている人の前を、0.50~m おきに並んだ強め合う場所が 1.0~m/s で通りすぎるので、毎秒 $1.0 \/ 0.50 = 2$ 回、強くなります。これは、振動数の差 $682 - 680 = 2$~Hz のうなりです。
    #zu([1], fig-cross, [左：$60 degree$ で交わる2つの波の山（青の実線と緑の破線）。山どうしが重なる帯（橙）が、強め合う場所になる。右：帯を横切る向きの強さ（橙）と、$bold(k)_1$ の波のほうを 682~Hz にしたときの 0.125~s 後の強さ（赤の破線）。])

    #kotae[間隔 0.50~m。並びは 1.0~m/s で動き、止まっている人には、毎秒2回の強弱（うなり）が聞こえる。]

    #strong[(4)]　どちらも 680~Hz なら、並びは止まっています。0.50~m おきの強め合う場所を、1.0~m/s で横切るので、毎秒2回、強弱がくり返します。(3) で止まっている人に聞こえるうなりと、同じ聞こえ方です。

    (3) の並びといっしょに歩く人では、いつも同じ強め合う場所（または弱め合う場所）にいるので、位相の差が変わりません。強さは一定で、強弱は聞こえません。

    強弱が聞こえるかどうかは、人が縞に対して動いているかどうかで決まります。動いているのが縞なのか人なのかは、関係がないのです。
    #kotae[横切って歩く人には、毎秒2回の強弱が聞こえる。並びといっしょに歩く人には、強弱がなく、一定の強さに聞こえる。うなりは、動く縞が通りすぎるのを1点で聞いたもので、縞といっしょに動く人には、止まった縞になる。]
  ]
  #verify(
    unit: [$abs(omega_1 - omega_2) \/ abs(bold(k)_1 - bold(k)_2)$ は、rad/s を rad/m で割るので m/s です。$bold(k) dot bold(r)$ と $omega t$ は、どちらも rad です。],
    limit: [同じ振動数で、2つの向きを逆（$180 degree$）にすると、$abs(bold(K)) = 2 k$ で、間隔は $lambda \/ 2$ です。定在波の腹の間隔と一致します。],
    number: [(4) の横切る人を、ドップラー効果で確かめます。$bold(K)$ と $bold(k)_1$ の角は $60 degree$、$bold(k)_2$ との角は $120 degree$ です。$bold(K)$ の向きに 1.0~m/s で歩くと、1つ目の音からは 0.50~m/s で遠ざかり、2つ目の音へは 0.50~m/s で近づきます。聞こえる振動数は $680 times 339.5 \/ 340 = 679$~Hz と $680 times 340.5 \/ 340 = 681$~Hz で、差はちょうど 2~Hz です。],
  )
  #pitfall[
    #slip([うなりの回数を、包絡線 $cos(Delta omega dot t \/ 2)$ の振動数から毎秒1回とする], [強さは包絡線の2乗で決まります。包絡線が正でも負でも、大きさが最大なら強く聞こえるので、包絡線の1周期に2回強くなります。], [間隔 0.50~m の縞が 1.0~m/s で通りすぎる回数は毎秒2回で、合いません。])
    #slip([縞の間隔を $lambda \/ (2 sin alpha)$ とする（$alpha$ は2つの向きのなす角）], [$abs(bold(k)_1 - bold(k)_2) = 2 k sin(alpha \/ 2)$ なので、正しくは $lambda \/ [2 sin(alpha \/ 2)]$ です。], [$60 degree$ では約 0.29~m になります。図1の左のように正三角形を描くと、間隔が波長と同じ 0.50~m だとわかります。])
    #slip([振動数が違うと干渉は消えるので、縞はできないとする], [干渉の項が0になるのは、$2 pi \/ abs(omega_1 - omega_2)$ より十分長い時間で平均したときです。], [強弱のくり返しは、(3) では 0.50~s ごとです。10~s の平均なら、どこでも $2 I_0$ ですが、0.01~s（約7周期）の平均なら、動く縞が見えます。])
  ]
  #further[
    光は振動が速すぎて、ずれを直接測れません。それでも、振動数がわずかに違う2つの光を重ねると、縞の動く速さから、振動数の差がわかります。光の縞は、第24巻第4節「光の干渉」で扱います。
  ]
]
