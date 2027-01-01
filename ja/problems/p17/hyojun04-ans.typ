#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 上の部分どうしの力は組で打ち消し合う。(b) 高さ z の薄い円板
#let ball(h) = {
  import cetz.draw: *
  let R = 1.7
  let a = calc.asin(h / R)
  merge-path(close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt), {
    arc((0, 0), start: 180deg - a, stop: 360deg + a, radius: R, anchor: "origin")
  })
  merge-path(close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt), {
    arc((0, 0), start: a, stop: 180deg - a, radius: R, anchor: "origin")
  })
}
#let fig-pair = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  ball(0.45)
  // 上の部分どうし：1 と 2
  let (p1, p2) = ((-0.75, 1.0), (0.05, 1.25))
  let u = (0.8 / 0.838, 0.25 / 0.838)
  arr(p1, (p1.at(0) - 0.55 * u.at(0), p1.at(1) - 0.55 * u.at(1)), color: c.blue, w: 1pt)
  arr(p2, (p2.at(0) + 0.55 * u.at(0), p2.at(1) + 0.55 * u.at(1)), color: c.blue, w: 1pt)
  // 下の部分から
  let (p3, p4) = ((0.75, 0.75), (0.45, -0.7))
  let w = (0.3 / 1.481, 1.45 / 1.481)
  arr(p3, (p3.at(0) + 0.6 * w.at(0), p3.at(1) + 0.6 * w.at(1)), color: c.red, w: 1.2pt)
  arr(p4, (p4.at(0) - 0.6 * w.at(0), p4.at(1) - 0.6 * w.at(1)), color: c.sub, w: 0.9pt)
  for p in (p1, p2, p3) { circle(p, radius: 0.075, fill: c.orange, stroke: none) }
  circle(p4, radius: 0.075, fill: c.sub, stroke: none)
  content((1.75, 1.15), anchor: "west", lab(size: 8pt, fill: c.red)[下から受ける力\ （残る）])
  content((-1.55, 1.35), anchor: "east", lab(size: 8pt, fill: c.blue)[上どうしの力\ （打ち消し合う）])
})
#let fig-slice = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  ball(0.45)
  let (z, t) = (1.0, 0.09)
  let sR = calc.sqrt(1.7 * 1.7 - z * z)
  rect((-sR, z - t), (sR, z + t), fill: c.orange, stroke: none)
  line((0, 0), (0, 2.15), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, 2.18), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.08, -0.05), anchor: "north-east", lab[O])
  line((0, 0), (sR, z), stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.78, 0.38), anchor: "north-west", lab[$R$])
  content((sR + 0.12, z), anchor: "west", lab(fill: c.orange)[半径 $sqrt(R^2 - z^2)$、厚さ $dif z$])
  line((-0.12, 0.02), (-0.12, z - t - 0.02), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((-0.2, 0.68), anchor: "east", lab(size: 8pt)[高さ $z$])
})

#solution([4], level: "hyojun", title: [帯電した球を、輪切りにすると], aim: [ひとまとまりの電荷が受ける力を、全体の電場から求めてよい理由を理解すること。帯電した球が自分自身を押し割ろうとする力の大きさを知ること。], fuda: "17-1, 17-5, 5-6", back: [第1節の重ね合わせと作用反作用、第5節の一様に帯電した球、第5巻第6節の体積積分])[
  #plan[
    (1) は、上の部分の電荷を小さく分けて、それぞれが受ける力を「下の部分から」と「上の部分のほかの電荷から」に分けて数えます。(1) がわかれば、力の計算は、球全体の電場（簡単な式）を上の部分で積分するだけです。対称性から、残るのは $z$ 成分だけなので、上の部分を、$z$ が一定の薄い円板に切って足します。
  ]
  #solve[
    #strong[(1)]　上の部分を小さな電荷に分け、番号をつけます。そのうちの1つ、$i$ 番目の電荷が球全体の電場から受ける力は、重ね合わせから、次の2つの和です。
    - 下の部分のすべての電荷から受ける力
    - 上の部分の、ほかの電荷から受ける力

    球全体の電場には、$i$ 番目の電荷が自分の場所につくる電場も入っていますが、これは数えなくてかまいません。一様に帯電した半径 $b$ の小さな球なら、中の電場の大きさは $rho b \/ (3 epsilon_0)$ 以下で、こまかく分けるほど0に近づくからです。

    2つの力を、上の部分のすべての電荷について足します。2つ目の力の和には、「$i$ 番目が $j$ 番目から受ける力」と「$j$ 番目が $i$ 番目から受ける力」が、必ず組で入っています。作用反作用の法則から、この2つは同じ大きさで逆向きなので、足すと0です。上の部分のどの2つの電荷についても同じなので、2つ目の力の和は、ちょうど0になります（図2(a)）。

    残るのは、下の部分から受ける力の合計だけです。上の部分がつくる電場は、1つ1つの電荷には力を及ぼします。けれども、上の部分全体で合計すると、自分がつくった電場から受ける力は0なのです。
    #kotae[上の部分どうしの力は、作用反作用の法則で2つずつ打ち消し合い、合計が0になる。だから、全体の電場で足しても、下の部分から受ける力だけが残る。]

    #strong[(2)]　上の部分は、$z$ 軸のまわりに回しても変わりません。だから、力の $x$ 成分と $y$ 成分は打ち消し合って0です。$z$ 成分は、電場の $z$ 成分 $E_z = rho z \/ (3 epsilon_0)$ に電荷をかけて足したものです。

    $E_z$ は $z$ だけで決まるので、上の部分を、高さ $z$、厚さ $dif z$ の薄い円板に切ります（図2(b)）。円板の半径は $sqrt(R^2 - z^2)$ なので、体積は $pi (R^2 - z^2) dif z$、電荷は $rho pi (R^2 - z^2) dif z$ です。$z = h$ から $z = R$ まで足すと、次のようになります。
    $ F = integral_h^R (rho z) / (3 epsilon_0) rho pi (R^2 - z^2) dif z = (pi rho^2) / (3 epsilon_0) integral_h^R z (R^2 - z^2) dif z $
    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 5mm, row-gutter: 5pt, align: center + bottom,
        fig-pair, fig-slice,
        [(a) 力を2種類に分ける], [(b) 薄い円板に切る],
      )
    }, [(a) 上の部分どうしの力（青）は、組で打ち消し合う。上と下のあいだの力（赤と灰）は、上の部分だけを足すと、赤のほうだけが残る。(b) 積分のために、上の部分を高さ $z$ の薄い円板に切る。])

    $u = R^2 - z^2$ とおくと、$dif u = -2 z dif z$ なので、$z dif z$ は $-(1 \/ 2) dif u$ です。$u$ の範囲は $R^2 - h^2$ から0までなので
    $ integral_h^R z (R^2 - z^2) dif z = 1 / 2 integral_0^(R^2 - h^2) u dif u = (R^2 - h^2)^2 / 4 $
    となり、力の大きさは
    $ F = (pi rho^2) / (12 epsilon_0) (R^2 - h^2)^2 $
    です。正なので、向きは $z$ の正の向き、つまり上の部分は下の部分から遠ざけられます。

    $h = 0$ では $F = pi rho^2 R^4 \/ (12 epsilon_0)$ です。電荷密度は、全電荷を体積で割った $rho = 3 Q \/ (4 pi R^3)$ なので、これを入れて整理します。
    $ F = (pi R^4) / (12 epsilon_0) times (9 Q^2) / (16 pi^2 R^6) = (3 Q^2) / (64 pi epsilon_0 R^2) $
    #kotae[上向きに $pi rho^2 (R^2 - h^2)^2 \/ (12 epsilon_0)$。$h = 0$ では $3 Q^2 \/ (64 pi epsilon_0 R^2)$。]

    #strong[(3)]　引きとめる力は、(2) の力とつり合うだけ必要です。切り口は半径 $sqrt(R^2 - h^2)$ の円なので、面積は $pi (R^2 - h^2)$ です。割り算をすると
    $ F / (pi (R^2 - h^2)) = rho^2 / (12 epsilon_0) (R^2 - h^2) $
    となります。$h$ が小さいほど大きく、$h = 0$、つまり中心を通る平面で切ったときに、いちばん大きくなります。
    #kotae[$rho^2 (R^2 - h^2) \/ (12 epsilon_0)$。いちばん大きいのは、中心を通る平面で切ったとき（$h = 0$）。]

    #strong[(4)]　(2) の $h = 0$ の式を、$Q^2 \/ (4 pi epsilon_0 R^2)$ をくくり出した形に直します。$64 = 4 times 16$ です。$Q = 92 e$ なので $Q^2 \/ (4 pi epsilon_0)$ は $92^2 times 1.44$~MeV·fm、半径は 7.4 fm です。
    $ F = 3 / 16 times Q^2 / (4 pi epsilon_0 R^2) = 3 / 16 times (92^2 times 1.44) / 7.4^2 approx 42 "MeV/fm" $
    ふつうの単位に直します。1 MeV/fm は、$1.60 times 10^(-13)$~J を $10^(-15)$~m で割ったもので、160 N です。
    $ F approx 6.7 times 10^3 "N", quad F / g approx 6.8 times 10^2 "kg" $
    約 680 kg の物体にはたらく重力と同じ大きさの力が、1つの原子核の半分ずつを引きはなす向きに、はたらいていることになります。

    それでも原子核はばらばらになりません。引きとめているのは、正の電荷どうしを反発させる電気の力ではありません。万有引力でもありません。原子核の質量を約 $4.0 times 10^(-25)$~kg として、同じ形の式 $(3 \/ 16) G M^2 \/ R^2$ で見積もると、約 $4 times 10^(-32)$~N しかないからです。したがって、原子核の中の粒子どうしには、電気の力とも万有引力とも別の、強い引力がはたらいているはずです。
    #kotae[約 42 MeV/fm $approx 6.7 times 10^3$~N で、約 680 kg の物体の重力と同じ。原子核の中には、電気の反発に勝つ、別の強い引力があるはず。]
  ]
  #verify(
    unit: [$rho^2 R^4 \/ epsilon_0$ は $("C"^2\/"m"^6) times "m"^4 \/ ("C"^2"/(N" dot "m"^2")")$ で、N になります。(3) の答えは、これを面積で割った N/m² です。],
    limit: [$h$ を $R$ に近づけると、上の部分は、高さ $t = R - h$ の薄いかけらになります。$R^2 - h^2 approx 2 R t$ なので、(2) の式は $pi rho^2 R^2 t^2 \/ (3 epsilon_0)$ です。一方、かけらの電荷 $rho pi R t^2$（薄いので、体積はほぼ $pi R t^2$ です）に、表面の電場 $rho R \/ (3 epsilon_0)$ をかけても、同じ値になります。],
    number: [2つの半球から点を1つずつでたらめに選び、そこに $Q \/ 2$ ずつの点電荷があるときの力を求めます。計算機で何十万回もくり返して平均すると、$Q^2 \/ (4 pi epsilon_0 R^2)$ の約 0.19 倍になります。(2) の $3 \/ 16 = 0.1875$ と合います。],
  )
  #pitfall[
    #slip([電場の大きさ $rho r \/ (3 epsilon_0)$ を、向きを考えずに足す], [横向きの成分は打ち消し合うのに、それも足しています。], [$h = 0$ で $pi rho^2 R^4 \/ (6 epsilon_0)$ と、正しい値の2倍になり、(4) の答えは 83 MeV/fm になります。同じ足し方を球の全体にすると、0にならずに $pi rho^2 R^4 \/ (3 epsilon_0)$ が残ります。(1) のとおりなら、自分の電荷どうしの力は、合計すると0のはずです。])
    #slip([「自分の分を2回数えているから」と、最後に $1 \/ 2$ をかける], [余分に数えたものはありません。(1) のとおり、自分の部分からの力は、合計すると0です。], [「確かめ」の薄いかけらで気づけます。表面の電場×かけらの電荷の、半分になってしまいます。])
    #slip([半球の電荷 $Q \/ 2$ を、それぞれの重心（中心から $3 R \/ 8$）に集めて、点電荷の力で計算する], [電荷を1点に集めてよいのは、球対称な電荷の外側だけです。半球は球対称ではありません。], [力は $Q^2 \/ (4 pi epsilon_0 R^2)$ の約 0.44 倍になり、(2) の $3 \/ 16 approx 0.19$ 倍と合いません。])
  ]
  #further[
    原子核を引きとめている力は、第56巻第3節「核力」で扱います。核力はとなりどうしの粒子にしかはたらきませんが、電気の反発は、離れた粒子どうしにもはたらきます。そのため、電荷の多い原子核ほどこわれやすく、ウランの原子核は2つに割れることがあります（第56巻第10節「核分裂と核融合」）。
  ]
]
