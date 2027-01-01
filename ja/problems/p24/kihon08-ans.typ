#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：sinθ = 0.9, 0.5, 0.1, −0.3, −0.7 の5本。当てる光は sinθ0 = 0.5（左下から）
#let fig-k08b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.7
  line((0, -2.1), (0, 2.6), stroke: (paint: c.ink, thickness: 2.2pt, dash: "densely-dashed"))
  line((-2.9, 0), (3.1, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((-2.95, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[法線])
  arr((-L * calc.cos(30deg), -L * 0.5), (-0.08, -0.05), color: c.red, w: 1.2pt, s: 0.5)
  content((-L * calc.cos(30deg) - 0.05, -L * 0.5), anchor: "east", lab(size: 8pt, fill: c.red)[当てる光（$30 degree$）])
  for (m, s, t) in ((1, 0.9, [$m = 1$（$64 degree$）]), (0, 0.5, [$m = 0$（$30 degree$）]), (-1, 0.1, [$m = -1$（$6 degree$）]), (-2, -0.3, [$m = -2$（$-17 degree$）]), (-3, -0.7, [$m = -3$（$-44 degree$）])) {
    let co = calc.sqrt(1 - s * s)
    arr((0, 0), (L * co, L * s), color: if m == 0 { c.orange } else { c.blue }, w: if m == 0 { 1.5pt } else { 1.1pt }, s: 0.5)
    content((L * co + 0.08, L * s + (if m == -1 { 0.08 } else { 0 })), anchor: "west", lab(size: 8pt, fill: if m == 0 { c.orange } else { c.blue }, t))
  }
})

#solution([8], level: "kihon", title: [斜めに当てた回折格子：鏡は、0次の格子], aim: [届くときと出るときの両方のずれを入れて明るい線の向きを求め、反射の法則を $m = 0$ の線として読み直すこと。], fuda: "24-6, 24-1", back: [第6節の回折格子の明るい線、第1節の反射の法則と、境目にそった波数])[
  #plan[垂直に当てたときは、どのすき間にも光が同時に届きました。斜めに当てると、上のすき間ほど遅れて届きます。このずれと、すき間を出てから遠くまでの道のりの差を合わせて、となりどうしの差が波長の整数倍になる条件を作ります。(2) と (3) は、$sin theta$ が $-1$ と1のあいだにあることから、使える $m$ を数えます。]
  #solve[
    #strong[(1)]　となりあう2つのすき間を考え、上（$x$ が大きいほう）を2番、下を1番とします。当てる光は上へ向かって進むので、2番のすき間には、1番より $d sin theta_0$ だけ長い道のりを進んでから届きます。

    すき間を出たあと、角 $theta$ の向きの遠くの点までは、2番のほうが $d sin theta$ だけ短い道のりです（$theta > 0$ は上向きだからです）。合わせると、2番を通る光の道のりは、1番を通る光より
    $ d sin theta_0 - d sin theta $
    だけ長くなります。すべてのすき間からの光が強め合うのは、となりどうしの道のりの差が波長の整数倍のときです。差の符号は $m$ の正負に含められるので、明るい線の向きは次の式で決まります。
    $ d (sin theta - sin theta_0) = m lambda $
    両辺に $2 pi \/ (lambda d)$ をかけると、格子にそった波数 $k sin theta$ が、当てる光の値 $k sin theta_0$ から、$2 pi \/ d$ の整数倍だけ変わる、とも読めます（$k = 2 pi \/ lambda$）。
    #kotae[となりどうしの道のりの差は、届くまでの $d sin theta_0$ と、出たあとの $-d sin theta$ の和。これが波長の整数倍なので、$d (sin theta - sin theta_0) = m lambda$。]

    #strong[(2)]　両辺を $d$ で割ると $sin theta = 0.50 + 0.40 m$ です。$-1 < sin theta < 1$ に入る $m$ を調べると
    $ m = 1, 0, -1, -2, -3 quad "で" quad sin theta = 0.90, 0.50, 0.10, -0.30, -0.70 $
    です。$m = 2$ では1.30、$m = -4$ では $-1.10$ となり、範囲を外れます。向きは図2 のとおりで、まっすぐ通りぬける $m = 0$ の線の上側には1本、下側には3本あります。
    #kotae[$m = 1, 0, -1, -2, -3$ の5本で、$sin theta = 0.90, 0.50, 0.10, -0.30, -0.70$。\ 角は約 $64 degree$、$30 degree$、$6 degree$、$-17 degree$、$-44 degree$（図2）。]

    #zu([2], fig-k08b, [現れる5本の明るい線。まっすぐ通りぬける $m = 0$ の線（橙）の両側で、本数が違う。])

    #strong[(3)]　$m = 0$ では $sin theta = sin theta_0$ なので、$theta = theta_0$ です。鏡ではね返る光の側に、入射角と同じ角で出るので、反射の法則そのものです。

    次に、$d < lambda \/ 2$ とします。$m$ が0でなければ、$sin theta - sin theta_0 = m lambda \/ d$ の大きさは
    $ abs(m) lambda / d >= lambda / d > 2 $
    です。ところが、$sin theta$ も $sin theta_0$ も $-1$ と1のあいだにあるので、差の大きさは2をこえません。そのため、$m eq.not 0$ の線の向きはなく、現れるのは $m = 0$ だけです。

    原子の間隔 0.3 nm は、光の波長の半分 250 nm よりずっと小さいので、この場合にあたります。光は、反射の法則の向きにだけはね返ります。原子がきちんと並んでいても、光にとっては、なめらかな鏡と区別がつきません。
    #kotae[$m = 0$ は $theta = theta_0$ で、反射の法則。$d < lambda \/ 2$ なら $abs(m) lambda \/ d > 2$ で、$m eq.not 0$ の向きはない。\ $0.3$~nm は 250 nm よりずっと小さく、$m = 0$ だけが残るので、鏡に見える。]
  ]
  #verify(
    limit: [$theta_0 = 0$ とすると、$d sin theta = m lambda$ で、垂直に当てたときの式に戻ります。],
    number: [(2) で、$m = -3$ の線を道のりで確かめます。届くまでの差は $0.50 d$、出たあとの差は $+0.70 d$ で、合わせて $1.20 d$ です。$lambda = 0.40 d$ なので、ちょうど3波長です。],
  )
  #pitfall[
    #slip([届くまでのずれを忘れて、$d sin theta = m lambda$ を使う], [斜めに当てると、すき間に光が届く時刻がそろいません。], [$sin theta = 0, plus.minus 0.40, plus.minus 0.80$ となります。本数は同じ5本ですが、$m = 0$ の線が $theta = 0$ となり、まっすぐ通りぬける光の向き $30 degree$ と合いません。])
    #slip([符号を取りちがえて、$d (sin theta + sin theta_0) = m lambda$ とする], [角の正の向きを、当てる光と出る光で逆にとると、この形になります。角のとり方と式は、いつも組で使います。], [図1 のとり方で $m = 0$ とすると $theta = -30 degree$ で、まっすぐ進むはずの光が、下へ折れ曲がることになります。])
    #slip([$d < lambda$ なら、どの角でも $m = 0$ だけとする], [垂直に当てたときはそのとおりですが、斜めでは、$sin theta - sin theta_0$ の大きさは2近くまでなれます。], [$sin theta_0 = 0.50$、$lambda \/ d = 1.25$ で試すと、$m = -1$ の線が $sin theta = -0.75$ に現れます。])
  ]
  #further[溝ではね返る格子では、$m = -1$ の光が、来た道をまっすぐ戻る角もあります。$theta = -theta_0$ を入れると $2 d sin theta_0 = lambda$ で、戻る波長が角で決まります。格子を回すと、戻ってくる光の波長を選べます。]
]
