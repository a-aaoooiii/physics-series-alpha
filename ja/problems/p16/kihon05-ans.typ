#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：縮められない道。(c) ドーナツの中を一回りする道、(d) 除いた円周をくぐる輪
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.42
  let el(a, u, cx: 0) = (cx + a * calc.cos(u), k * a * calc.sin(u))
  let ring(a, st, cx: 0, u0: 0deg, u1: 360deg) = line(..range(61).map(i => el(a, u0 + (u1 - u0) * i / 60, cx: cx)), stroke: st)
  // (c)：上から斜めに見たドーナツ（中心の線の半径 1.3、太さの半径 0.45）
  let ink = (paint: c.ink, thickness: 0.9pt)
  let outer(u) = { let (a, b) = (1.3 * calc.cos(u), 1.3 * k * calc.sin(u)); let (nx, ny) = (k * calc.cos(u), calc.sin(u)); let n = calc.sqrt(nx * nx + ny * ny); (a + 0.45 * nx / n, b + 0.45 * ny / n) }
  let inner(u) = { let (a, b) = (1.3 * calc.cos(u), 1.3 * k * calc.sin(u)); let (nx, ny) = (k * calc.cos(u), calc.sin(u)); let n = calc.sqrt(nx * nx + ny * ny); (a - 0.45 * nx / n, b - 0.45 * ny / n) }
  line(..range(73).map(i => outer(i * 5deg)), close: true, fill: c.gray-l, stroke: ink)
  // 穴（手前の縁と奥の縁）
  let hole-lo = u => (0.72 * calc.cos(u), 0.12 + 0.24 * calc.sin(u))
  let hole-hi = u => (0.5 * calc.cos(u), -0.06 + 0.2 * calc.sin(u))
  line(..range(25).map(i => hole-hi(12deg + i * 6.5deg)), ..range(25).map(i => (0.5 * calc.cos(168deg + i * 8.5deg), -0.02 + 0.12 * calc.sin(168deg + i * 8.5deg))), fill: white, stroke: none, close: true)
  line(..range(31).map(i => hole-lo(180deg + i * 6deg)), stroke: ink)
  line(..range(27).map(i => hole-hi(12deg + i * 6deg)), stroke: ink)
  ring(1.3, (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  arr(el(1.3, 265deg), el(1.3, 275deg), color: c.blue, w: 1.2pt, s: 0.6)
  content((0, -1.35), anchor: "north", lab[(c) 穴のまわりを一回りする道（青）])
  // (d)：除いた円周（赤の破線）と、くぐる輪（青）
  let cx = 6.3
  let red = (paint: c.red, thickness: 1.3pt, dash: "dashed")
  let L(u) = (cx + 1.3 + 0.55 * calc.cos(u), 0.62 * calc.sin(u))
  // 重なりの前後：円周の奥の半分 → 輪 → 円周の手前の半分、の順に、白い下地をつけて重ねる
  ring(1.3, red, cx: cx, u0: 0deg, u1: 180deg)
  line(..range(61).map(i => L(90deg + i * 3deg)), stroke: (paint: white, thickness: 5pt))
  line(..range(61).map(i => L(i * 6deg)), close: true, stroke: (paint: c.blue, thickness: 1.2pt))
  ring(1.3, (paint: white, thickness: 5pt), cx: cx, u0: 290deg, u1: 325deg)
  ring(1.3, red, cx: cx, u0: 180deg, u1: 360deg)
  arr(L(-6deg), L(6deg), color: c.blue, w: 1.2pt, s: 0.6)
  content((cx - 1.35, 0.35), anchor: "south-east", lab(size: 8pt, fill: c.red)[除いた円周])
  content((cx + 1.95, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[くぐる輪])
  content((cx, -1.35), anchor: "north", lab[(d) 円周をくぐる輪（青）])
})

#solution([5], level: "kihon", title: [縮められる道と、縮められない道], aim: [領域の穴を「道が引っかかるか」で見分け、循環を「どの軸を、どちら向きに何周したか」で数えること。], fuda: "16-4", back: [第4節の単連結の定義と、渦なしの場のポテンシャル])[
  #plan[(1) は、輪ゴムを領域の中に置いて縮めると考えます。領域に入らない部分に引っかかって止まれば、単連結ではありません。(2) と (3) は、軸を囲む小さな円まで道を変形しても循環が変わらないことを使い、軸ごとに、回った数と向きを数えます。]
  #solve[
    #strong[(1)]　(a) $z$ 軸のまわりを1周する輪は、$z$ 軸を横切らないと縮められません。$z$ 軸は上下に限りなく続くので、端からはずすこともできません。(c) ドーナツの中を、穴のまわりに一回りする道は、縮めようとすると、穴の側の表面にぶつかります。(d) 除いた円周をくぐる輪は、鎖の輪のように円周とつながっていて、円周を横切らないとはずせません（図2）。この3つは、単連結ではありません。
    #zu([2], fig-k05a, [単連結でない領域の、縮められない道。(c) は灰色のドーナツの中を通る。(d) の赤い破線は、領域から除いた円周。])

    (b) は単連結です。縮めていく途中で道が除いた点にかかりそうになったら、点の横を通るように少しずらせば、点をよけて縮め続けられます。

    (e) も単連結です。はじめに、道の各点を中心から見た向きを変えずに動かして、2つの球面のあいだの、1つの球面にのせます。ふつうのなめらかな道は球面をうめつくさないので、道の通らない点 N があります。そこで、N から遠ざかる向きに、球面にそって道をすべらせると、N と反対側の点に集まります。このあいだ、道は領域から出ません。
    #kotae[単連結なのは (b) と (e)。(a) は $z$ 軸を1周する道、(c) は穴のまわりを一回りする道、(d) は円周をくぐる輪が縮められない。]

    #strong[(2)]　$bold(E)$ は2つの場の和なので、循環も2つの場の循環の和です。$C_1$ を縁とする $x y$ 平面の中の面には、軸2が通っていません。その面の上では、軸2のまわりの渦の場の回転はどこでも0なので、ストークスの定理から、軸2の場の循環は0です。残るのは、軸1の場の分 $3 times 2 pi$ です。

    $C_1$ が円でなくても値が同じ理由は、次のとおりです。軸1を中心とする、$C_1$ の内側に入る小さな円をとります。$C_1$ とこの円にはさまれた面には、どちらの軸も通っていないので、面の上のどこでも $op("rot") bold(E) = bold(0)$ です。この面の縁は、反時計回りの $C_1$ と、時計回りの小さな円です。ストークスの定理から
    $ (C_1 "の反時計回りの循環") - ("小さな円の反時計回りの循環") = 0 $
    となり、$C_1$ の循環は、形によらず小さな円の循環と同じです。

    ほかの道も、同じように軸ごとに数えます。$C_2$ は軸2だけなので $-2 times 2 pi$、$C_3$ は両方なので $3 times 2 pi - 2 times 2 pi$ です。$C_4$ は、軸2を時計回りに回るので、軸2の分は符号が変わって $+2 times 2 pi$ です。
    #kotae[$C_1$：$6 pi$、$C_2$：$-4 pi$、$C_3$：$2 pi$、$C_4$：$10 pi$。$C_1$ の値が形によらないのは、小さな円とのあいだの面の上で、回転がどこでも0だから。]

    #strong[(3)]　軸1を反時計回りに2周、軸2を反時計回りに3周するので、循環は
    $ 2 times 6 pi + 3 times (-4 pi) = 12 pi - 12 pi = 0 $
    です。けれども、$phi$ があるとは言えません。もし領域の全体で $bold(E) = -nabla phi$ なら、#strong[どの]閉じた道でも、出発点と終わりの点で $phi$ が同じなので、循環は0になるはずです。ところが、$C_1$ の循環は $6 pi$ で、0ではありません。0にならない道が1つでもあれば、$phi$ は作れません。
    #kotae[循環は0。$phi$ があるとは言えない（実際、ない）。$phi$ があれば、すべての閉じた道で循環が0になるはずだが、$C_1$ では $6 pi$ だから。]
  ]
  #verify(
    limit: [2本の軸の間隔よりずっと遠くから見ると、2本は1本に重なって見え、強さ $3 - 2 = 1$ の渦の場に近づきます。大きな円の循環は $1 times 2 pi = 2 pi$ で、$C_3$ の答えと合います。],
    other-label: [別の数え方],
    other: [$C_4$ は、交わる点で切り分けると、軸1を反時計回りに囲む輪と、軸2を時計回りに囲む輪になります。前の輪は $C_1$ と同じ $6 pi$、後ろの輪は $C_2$ を逆にたどるので $+4 pi$ です。足すと $10 pi$ です。],
  )
  #pitfall[
    - (b) を「点の穴があるから単連結でない」とする→平面から1点を除くと単連結でなくなりますが、空間では、点の上や横を通ってよけられます。→点を囲む輪ゴムを持ち上げるようすを思いうかべると、引っかからないとわかります。
    - $C_4$ を $6 pi - 4 pi = 2 pi$ とする→回る向きを見落としています。→$2 pi$ は、両方の軸を反時計回りに囲む $C_3$ の値です。$C_4$ の矢印を軸2のまわりでたどると、時計回りです。
    - (3) で、循環が0の道が見つかったので、ポテンシャルがあるとする→必要なのは、すべての閉じた道で0になることです。→$C_1$ のように、軸を1本だけ囲む道で確かめます。
  ]
  #further[逆に、領域が単連結でないだけでは、ポテンシャルが作れないとは言えません。たとえば、ドーナツの中に一様な場 $(E_0, 0, 0)$ があるとき、領域は単連結ではありませんが、$phi = -E_0 x$ と書けます。作れないと言い切れるのは、循環が0でない道が見つかったときです。]
]
