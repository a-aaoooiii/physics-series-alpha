#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：A からの散乱の向きの分布。横 y、縦 z。青：2回目の散乱 cos²ψ、灰の破線：自然光を直接当てたとき 1/2。r_e² を 1.8 cm で描く
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.8
  let st = (paint: c.sub, thickness: 0.5pt)
  let pt(rr, t) = (rr * S * calc.sin(t), rr * S * calc.cos(t))
  line(..range(0, 181).map(i => { let t = i * 2deg; pt(calc.pow(calc.cos(t), 2), t) }), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: 0.5 * S, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  line((-2.0, 0), (2.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.05), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.07, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((0, 2.32), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((0.42, S + 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[$r_e^2$])
  let q = pt(0.5, 45deg)
  line((0, 0), pt(1.02, 45deg), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dotted"))
  circle(q, radius: 0.05, fill: c.ink, stroke: none)
  content((1.36, 1.3), anchor: "west", lab(size: 8pt)[$psi = 45 degree$ で $r_e^2 \/ 2$])
  content((0.95, -0.55), anchor: "west", lab(size: 8pt, fill: c.orange)[自然光を直接当てたとき（$r_e^2 \/ 2$）])
  content((-0.85, -1.3), anchor: "east", lab(size: 8pt, fill: c.blue)[2回目の散乱（$r_e^2 cos^2 psi$）])
})

#solution([6], level: "kihon", title: [2回の散乱で、光が消える向き], aim: [電子の加速度の向きには光が出ないことを2回使い、散乱を「偏光をつくる道具」と「偏光を調べる道具」として読むこと。], fuda: "28-6", back: [第6節の微分断面積と、自然光の散乱と偏光])[
  #plan[どちらの散乱でも、「電場の向きにゆすられた電子は、その向きには光を出さない」ことだけを使います。1回目では、自然光の2つの偏光のうち、どちらが $+x$ の向きに光を出せるかを調べます。2回目では、電場の向きと $hat(bold(n))$ のあいだの角 $Theta$ を、$psi$ で書き直します。]
  #solve[
    #strong[(1)]　$+z$ の向きに進む自然光を、$x$ の向きの偏光と、$y$ の向きの偏光に分けます。$x$ の向きの偏光は、O の電子を $x$ の向きにゆするので、$+x$ の向きには光を出しません（$Theta = 0$）。$y$ の向きの偏光は、電子を $y$ の向きにゆすり、$+x$ の向きは $y$ に垂直なので（$Theta = 90 degree$）、微分断面積は $r_e^2$ です。自然光では、2つが半分ずつなので
    $ (upright(d) sigma) / (upright(d) Omega) = 1 / 2 (0 + r_e^2) = r_e^2 / 2 $
    です。A に届くのは、$y$ の向きにゆれる電子が出した光だけなので、$y$ の向きの直線偏光です。
    #kotae[$y$ の向きの直線偏光。微分断面積は $r_e^2 \/ 2$。]

    #strong[(2)]　A の電子は $y$ の向きにゆすられます。$hat(bold(n))$ と $y$ の向きの内積から $cos Theta = sin psi$ なので
    $ (upright(d) sigma) / (upright(d) Omega) = r_e^2 sin^2 Theta = r_e^2 (1 - sin^2 psi) = r_e^2 cos^2 psi $
    です。グラフは図2のように、$z$ の向きにのびた2つのふくらみになります。
    #zu([2], fig-k06a, [A から $x$ 軸に垂直な向きへ出る光の強さ。A からの距離が微分断面積を表す。])
    #kotae[$r_e^2 cos^2 psi$（図2）。最も強いのは $plus.minus z$ の向き（$psi = 0 degree$、$180 degree$）、\ 半分は $psi = 45 degree$、$135 degree$、$225 degree$、$315 degree$、出ないのは $plus.minus y$ の向き（$psi = 90 degree$、$270 degree$）。]

    #strong[(3)]　$+x$ の向きに進む自然光は、$y$ の向きの偏光と $z$ の向きの偏光の、半分ずつの混ざりです。$y$ の向きの偏光では (2) と同じ $r_e^2 cos^2 psi$ です。$z$ の向きの偏光では、$hat(bold(n))$ との内積から $cos Theta = cos psi$ なので、$r_e^2 sin^2 psi$ です。平均すると
    $ (upright(d) sigma) / (upright(d) Omega) = r_e^2 / 2 (cos^2 psi + sin^2 psi) = r_e^2 / 2 $
    で、$psi$ によりません（図2の破線の円）。

    次に、2回散乱の実験の意味を考えます。もし、光の電場に進む向きの成分があったとすると、次の2つが起こります。
    - O では、$+z$ の向きに進む光が、電子を $z$ の向きにもゆすります。すると、$z$ の向きの電場をもつ光が A に届き、A の電子を $z$ の向きにゆすって、$plus.minus y$ の向きにも光を出させます。
    - A では、$+x$ の向きに進む光が、電子を $x$ の向きにもゆすり、やはり $plus.minus y$ の向きに光を出させます。

    どちらが起こっても、$plus.minus y$ の向きの光は0になりません。$plus.minus y$ の向きで光が消えることは、どちらの光にも、進む向きの電場の成分がないことを示しています。
    #kotae[2つの偏光の分 $cos^2 psi$ と $sin^2 psi$ の平均が $1 \/ 2$ になり、$psi$ によらない。\ 進む向きの電場があれば、A の電子は $y$ 以外の向きにもゆすられ、$plus.minus y$ の向きに光が残るはずだから。]
  ]
  #verify(
    unit: [微分断面積は、どれも $r_e^2$ に単位のない数をかけたもので、面積の単位です。],
    other: [$cos^2 psi$ を1周で平均すると $1 \/ 2$ です。つまり、偏光した光と自然光では、$x$ 軸のまわりで平均した強さは同じで、偏光は、それを $plus.minus z$ の向きに寄せただけです。図2で、青の曲線が破線の円の外に出る向きと、内に入る向きがあることと合います。],
  )
  #pitfall[
    #slip([$psi$ をそのまま $Theta$ とみて、$r_e^2 sin^2 psi$ とする], [$Theta$ は、電場の向き（ここでは $y$）から測る角です。$psi$ は $z$ の向きから測っています。], [最も強い向きが $plus.minus y$ になります。$y$ の向きにゆれる電子が、ゆれる向きに光を出すことになってしまいます。])
    #slip([$psi = 45 degree$ の強さを、$cos 45 degree approx 0.71$ 倍とする], [$cos psi$ 倍になるのは電場です。強さは電場の2乗に比例します。], [$y$ の向きの分と $z$ の向きの分を足したとき、$cos psi + sin psi$ は $psi$ によって変わり、(3) の「$psi$ によらない」が出てきません。])
  ]
  #further[20世紀のはじめに、バークラは、X線を2回散乱させて、向きによる強さの違いを調べました。向きによる違いが見つかったことは、X線も光と同じ横波だと考える、大切な手がかりになりました。レンズや鏡で扱いにくいX線でも、電子の集まりなら、偏光をつくる板と調べる板の代わりになります。]
]
