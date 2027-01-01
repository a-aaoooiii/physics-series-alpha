#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 軸の向きから見た膜の小さな部分。両側から輪に沿って引かれ、合力は軸（内側）を向く。
// (b) 横から見た膜の小さな部分。断面が反っていると、両側から断面に沿って引かれた合力は外側を向く
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let r = 1.5
  let d = 28deg
  circle((0, 0), radius: r, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arc((0, 0), start: 90deg - d, stop: 90deg + d, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 2.4pt))
  let f = 1.0
  for sg in (-1, 1) {
    let p = (sg * r * calc.sin(d), r * calc.cos(d))
    arr(p, (p.at(0) + sg * f * calc.cos(d), p.at(1) - f * calc.sin(d)), color: c.orange, w: 1.2pt)
  }
  arr((0, r - 0.08), (0, r - 0.95), color: c.red, w: 1.4pt)
  circle((0, 0), radius: 0.05, fill: c.sub, stroke: none)
  content((0.1, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[軸])
  content((0.12, r - 0.75), anchor: "west", lab(size: 8pt, fill: c.red)[内側へ])
  content((1.72, 1.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$tau$])
  content((-1.72, 1.12), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$tau$])
  content((0, -1.75), anchor: "north", lab(size: 8pt, fill: c.sub)[(a) 軸の向きから見る])
  // (b)
  let ox = 6.4
  let g(X) = 0.75 + 0.42 * X * X
  line((ox - 2.2, -1.1), (ox + 2.2, -1.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((ox + 2.25, -1.1), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  curve(X => (ox + X, g(X) - 0.3), -1.75, 1.75, n: 60, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  curve(X => (ox + X, g(X) - 0.3), -0.8, 0.8, n: 40, stroke: (paint: c.blue, thickness: 2.4pt))
  let sl = calc.atan(0.84 * 0.8)
  for sg in (-1, 1) {
    let p = (ox + sg * 0.8, g(0.8) - 0.3)
    arr(p, (p.at(0) + sg * f * calc.cos(sl), p.at(1) + f * calc.sin(sl)), color: c.orange, w: 1.2pt)
  }
  arr((ox, 0.53), (ox, 1.4), color: c.red, w: 1.4pt)
  content((ox + 0.12, 1.2), anchor: "west", lab(size: 8pt, fill: c.red)[外側へ])
  content((ox + 1.72, 1.1), anchor: "west", lab(size: 8pt, fill: c.orange)[$tau$])
  content((ox - 1.72, 1.1), anchor: "east", lab(size: 8pt, fill: c.orange)[$tau$])
  content((ox, -1.75), anchor: "north", lab(size: 8pt, fill: c.sub)[(b) 横から見る（断面が反っているとき）])
})

#solution([4], level: "kihon", title: [第一積分は、力のつり合いだった], aim: [$f$ が $x$ を含まないときの第一積分を、軸の向きの力のつり合いとして読み直し、第一積分だけでは足りない例外の理由を、力で説明すること。], fuda: "12-4", back: [第4節の第一積分と、最小回転面（2つの輪のあいだの膜）])[
  #plan[切り口は半径 $y$ の円で、長さは $2 pi y$ です。力はどこでも膜に沿っているので、軸の向きの成分と、軸から離れる向きの成分に分けて足します。(2) は、はさまれた部分にはたらく力が2つの切り口からの力だけであることを使います。(3) では、小さな部分が、断面に沿った向きと、軸のまわりを回る向きの、両方に引かれていることを考えます。]
  #solve[
    #strong[(1)]　切り口は半径 $y$ の円なので、長さは $2 pi y$ で、引く力の大きさは、向きを考えずに足すと $2 pi y tau$ です。力は、軸の向きと角 $psi$ をなします。

    切り口の各点での力を、軸の向きの成分（1 m あたり $tau cos psi$）と、軸から離れる向きの成分（1 m あたり $tau sin psi$）に分けます。軸から離れる向きの成分は、円の反対側どうしで逆向きなので、1周分を足すと0です。軸の向きの成分は、どこでも同じ向きなので、足し合わせて
    $ F = 2 pi y tau cos psi $
    です。$tan psi = y'$ なので、底辺が1、高さが $abs(y')$ の直角三角形で考えると、斜辺は $sqrt(1 + y'^2)$ です。したがって $cos psi = 1 \/ sqrt(1 + y'^2)$ で、これを入れると、示したい式になります。
    #kotae[切り口の長さ $2 pi y$ と、軸の向きの成分 $tau cos psi$ の積で、$F = 2 pi tau y \/ sqrt(1 + y'^2)$。]

    #strong[(2)]　$x_1$ と $x_2$（$x_1 < x_2$）で切った切り口にはさまれた部分には、右の切り口から右向きに $F(x_2)$、左の切り口から左向きに $F(x_1)$ の力がはたらきます。重さは無視でき、空気の圧力による力は内側と外側で打ち消し合うので、軸の向きの力はこれだけです。止まっているので
    $ F(x_2) - F(x_1) = 0 $
    です。$x_1$ と $x_2$ はどこに選んでもよいので、$F$ は $x$ によらず一定です。(1) の $2 pi tau$ は定数なので、$y \/ sqrt(1 + y'^2)$ も一定です。これは、膜の面積の第一積分と同じ式です。

    膜のいちばん細いところでは $y' = 0$ なので、$y \/ sqrt(1 + y'^2) = y$ です。つまり、$c$ はくびれの半径です。

    輪が膜から受ける力の軸の向きの成分は、輪のすぐそばの切り口での $F$ と同じで、$F$ は一定なので
    $ F = 2 pi tau c = 2 times 3.14 times 0.050 times 0.010 "N" approx 3.1 times 10^(-3) "N" $
    です。もう1つの輪のほうへ引く向きです。
    #kotae[$F$ が $x$ によらないので、$y \/ sqrt(1 + y'^2) = c$（一定）。$c$ はくびれの半径。\ 輪が受ける力は $2 pi tau c approx 3.1 times 10^(-3)$~N。]

    #strong[(3)]　円筒 $y = r_0$ では $y' = y'' = 0$ です。$y y'' = 1 + y'^2$ の左辺は0、右辺は1なので、満たしません。

    膜の小さな部分は、隣の膜から2つの向きに引かれています。1つは、軸のまわりを回る向きです。軸の向きから見ると、この部分は円の弧なので、両端で引く力は少しずつ内側へ傾き、合力は軸に向かいます（図2 (a)）。もう1つは、断面に沿った向きです。断面が外側へ反っていれば（$y'' > 0$）、両端で引く力の合力は、軸から離れる向きになります（図2 (b)）。

    #zu([2], fig-k04a, [膜の小さな部分（青）が、隣の膜から引かれる力（橙）と、その合力（赤）。(a) 軸のまわりを回る向きの力の合力は、内側を向く。(b) 断面が反っていれば、断面に沿った力の合力は、外側を向く。])

    円筒では、(a) の内側へ向かう合力はありますが、断面がまっすぐなので、(b) の外側へ向かう合力がありません。内側へ引く力だけが残り、膜は細くなる向きに動き出します。$y y'' = 1 + y'^2$ は、2つの合力がちょうど打ち消し合う反り方を表しているのです。

    (2) で気づけないのは、軸の向きの力しか見ていないからです。膜の小さな部分には、(a) と (b) を合わせた力がはたらき、その向きはいつも膜に垂直です。平らな膜なら、まわりから同じ $tau$ で引かれて力は打ち消し合い、残るのは、膜が曲がっている分の、膜に垂直な力だけだからです。

    膜が傾いていれば、膜に垂直な力は軸の向きの成分ももつので、つり合っていないことが (2) の関係にも現れます。円筒の膜は軸と平行なので、膜に垂直な力は軸の向きの成分をもたず、(2) には現れません。
    #kotae[$0 != 1$ で満たさない。軸に垂直な、内側へ向かう力がつり合っていない。\ 円筒では、その力に軸の向きの成分がないので、(2) では見えない。]
  ]
  #verify(
    unit: [$tau y$ は N/m × m で、力の単位 N です。],
    limit: [輪どうしがとても近いとき、膜はほとんど円筒で、$c$ は輪の半径 $r_0$ に近づきます。輪を引く力は $2 pi tau r_0$ に近づき、輪の円周の長さ $2 pi r_0$ に $tau$ をかけたものになります。],
    number: [本編の膜の形 $y = c cosh (x \/ c)$ で確かめます。傾きは $y' = sinh (x \/ c)$ で、$sqrt(1 + y'^2)$ は $cosh (x \/ c)$ になるので、$y$ を割るとちょうど $c$ です。$y''$ は $cosh (x \/ c)$ を $c$ で割ったものなので、$y y''$ は $cosh^2 (x \/ c)$、つまり $1 + y'^2$ に等しく、(3) の方程式も満たします。],
  )
  #pitfall[
    - $cos psi$ をかけずに $F = 2 pi tau y$ とする→力は膜に沿っていて、軸の向きではありません。→$F$ が一定なら $y$ も一定になり、くびれのない円筒しか許されないことになるので、気づけます。
    - 表と裏の2面を考えて、力を2倍の $6.3 times 10^(-3)$~N にする→$tau$ は、はじめから2面を合わせた値です。→問題文の $tau$ の決め方に戻ると気づけます。
    - 「第一積分が一定なら、膜の形である」とする→$y' = 0$ が続く形では、第一積分の微分がいつも0になり、何も確かめたことになりません。→もとの方程式に入れると $0 = 1$ となって、気づけます。
  ]
  #further[両端をふさいで、膜の内側の圧力を外より $p$ だけ高くすると、円筒も止まっていられます。内側からの圧力が、内側へ引く力を打ち消すからで、そのときの圧力は $p = tau \/ r_0$ です。$tau = 0.050$~N/m、$r_0 = 1.0$~cm なら 5.0 N/m² で、大気圧の約2万分の1です。]
]
