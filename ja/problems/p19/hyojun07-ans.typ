#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(b)：流線。データは checks/fig_p19_hyojun07.py --write でつくる（z, s は R を単位、磁束を8等分）
#let lines = json("hyojun07-lines.json")
#let fig-stream = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let zm = -3.6
  rect((zm, -1), (0, 1), fill: c.gray-l, stroke: none)
  line((zm - 0.2, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -2.35), (0, 2.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for sg in (1, -1) {
    line((zm, sg), (0, sg), stroke: (paint: c.orange, thickness: 2pt))
    for ln in lines {
      let pts = ln.pts
      let col = if ln.end { c.green } else { c.purple }
      let stl = (paint: col, thickness: 1pt, dash: if ln.end { "solid" } else { "dashed" })
      line(..pts.map(p => (p.at(0), sg * p.at(1))), stroke: stl)
      // 向きの矢印（最後の線分の途中）
      let (a, b) = (pts.at(-2), pts.at(-1))
      let k = 0.75
      let q = (a.at(0) + k * (b.at(0) - a.at(0)), sg * (a.at(1) + k * (b.at(1) - a.at(1))))
      let L = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
      let u = ((b.at(0) - a.at(0)) / L * 0.12, sg * (b.at(1) - a.at(1)) / L * 0.12)
      arr((q.at(0) - u.at(0), q.at(1) - u.at(1)), (q.at(0) + u.at(0), q.at(1) + u.at(1)), color: col, w: 0.8pt, s: 0.5)
    }
  }
  content((0, -2.4), anchor: "north", lab(size: 8pt, fill: c.sub)[$z = 0$])
  content((zm - 0.08, 1), anchor: "east", lab(size: 8pt, fill: c.orange)[壁])
  content((1.3, 2.42), anchor: "south", lab(size: 8pt, fill: c.green)[端から出る])
  content((-1.5, 2.42), anchor: "south", lab(size: 8pt, fill: c.purple)[壁を抜ける])
})
// 図2(a)：円板・奥の断面・壁でつくる閉じた面
#let fig-gauss = cetz.canvas(length: 0.95cm, {
  import cetz.draw: *
  let R = 0.75
  line((-3.4, 0), (1.5, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.55, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((-3.4, R - 0.06), (0, R - 0.06), stroke: (paint: c.orange, thickness: 1.6pt))
  line((-3.4, -R + 0.06), (0, -R + 0.06), stroke: (paint: c.orange, thickness: 1.6pt))
  rect((-2.6, -R - 0.05), (0.04, R + 0.05), stroke: (paint: c.blue, thickness: 1pt, dash: "dashed"))
  arr((-3.3, 0.3), (-2.3, 0.3), color: c.green, w: 1.3pt)
  content((-3.35, 0.32), anchor: "east", lab(fill: c.green)[$Phi$])
  arr((-0.35, 0.3), (0.65, 0.3), color: c.green, w: 1.3pt)
  content((0.7, 0.36), anchor: "west", lab(fill: c.green)[$Phi \/ 2$])
  for xx in (-1.6, -0.95, -0.4) {
    let h = 0.35 + 0.15 * (xx + 1.6)
    arr((xx, R - 0.15), (xx + 0.12, R + h), color: c.purple, w: 1pt)
    arr((xx, -R + 0.15), (xx + 0.12, -R - h), color: c.purple, w: 1pt)
  }
  content((-1.75, R + 0.3), anchor: "east", lab(fill: c.purple)[合わせて $Phi \/ 2$])
})

#solution([7], level: "hyojun", title: [ソレノイドの端から出ていく流線], aim: [無限に長いソレノイドを半分ずつに分け、対称性だけで端の面の磁場を決めること。流束が閉じること（発散が0）を使って、流線の行き先を決めること。], fuda: "19-5, 19-6, 19-8", back: [第5節のソレノイドの端の磁場、第6節の「閉じた面の流束は0」、第8節の「鏡に映す」（外積の成分の比べ方）])[
  #plan[
    ビオ-サバールの積分を、軸から離れた点で計算するのは大変です。そこで、足りない半分（$z >= 0$ の部分）を頭の中でつなぎ、答えのわかっている無限に長いソレノイドにします。端の面は、2つの半分をちょうど入れかえる鏡の面なので、その上では、2つの半分が作る磁場を比べられます。

    (2) からは、磁場の発散が0であることだけを使います。閉じた面をうまく選ぶと、計算をせずに、磁束の行き先がわかります。
  ]
  #solve[
    #strong[(1)]　もとの半分（$z <= 0$）に、同じ巻き方で同じ電流の半分（$z >= 0$）をつなぐと、両側に無限に長いソレノイドになります。その磁場は、2つの半分がつくる磁場の和で、中では $mu_0 n I bold(e)_z$、外では $bold(0)$ です。

    2つの半分は、面 $z = 0$ を鏡とすると、互いに映った形です。もとの半分の小さな部分の電流の向きを $dif bold(l)' = (A_1, A_2, 0)$、そこから端の面の上の点 P へのベクトルを $(C_1, C_2, C_3)$ とします。鏡に映した部分では、電流の向きは同じ $(A_1, A_2, 0)$、P へのベクトルは $(C_1, C_2, -C_3)$ で、距離は同じです。ビオ-サバールの法則の外積を比べます。
    $ (A_1, A_2, 0) times (C_1, C_2, C_3) & = (A_2 C_3, -A_1 C_3, A_1 C_2 - A_2 C_1) \
      (A_1, A_2, 0) times (C_1, C_2, -C_3) & = (-A_2 C_3, A_1 C_3, A_1 C_2 - A_2 C_1) $

    $z$ 成分は同じで、$x$、$y$ 成分は符号が逆です。これを全部の部分で足すと、端の面の上では、2つの半分がつくる磁場の $z$ 成分は等しいとわかります。その和が、$s < R$ で $mu_0 n I$、$s > R$ で0なので、もとの半分だけの $z$ 成分は、その半分です。
    $ B_z = (mu_0 n I) / 2 quad (s < R), quad B_z = 0 quad (s > R) $
    近似は使っていません。軸の近くだけでなく、端の面のどこでも（巻き線のある $s = R$ を除いて）成り立ちます。
    #kotae[2つの半分は鏡に映した形で、端の面では $z$ 成分が等しい。\ 和が無限に長いソレノイドの値なので、もとの半分の $B_z$ は、中で $mu_0 n I \/ 2$、外で0。]

    #strong[(2)]　端の円から出ていく磁束は、一様な $B_z$ に面積をかけたものです。
    $ (mu_0 n I) / 2 times pi R^2 = Phi / 2 $

    次に、奥の断面、端の円、巻き線のすぐ外側を通る側面でできた、閉じた円筒の面を考えます（図2(a)）。閉じた面を通る磁場の流束は0なので、入る磁束と出る磁束は等しくなります。奥の断面から $Phi$ が入り、端の円から出るのは $Phi \/ 2$ だけです。だから、残りの $Phi \/ 2$ は側面から出ていきます。実際の巻き線では、導線のすきまを通って、横へもれ出します。
    #kotae[$1 \/ 2$ 倍。残りの $Phi \/ 2$ は、端に着く前に、巻き線の壁を横切って出ていく。]

    #strong[(3)]　流線を軸のまわりに1周回すと、管の形の面ができます。磁場はこの面にそう向きなので、面を通り抜ける磁束はありません。したがって、管の中を通る磁束は、どの断面でも同じです。

    奥で半径 $s_0$、端の円で半径 $s_1$ の管について、磁束を等しいとおくと
    $ mu_0 n I times pi s_0^2 = (mu_0 n I) / 2 times pi s_1^2 quad "より" quad s_1 = sqrt(2) s_0 $
    です。端の円を通るのは $s_1 < R$ の流線なので、奥での条件は $s_0 < R \/ sqrt(2) approx 0.71 R$ です。奥でこれより外側にある流線は、端に着く前に壁を抜けます。

    図を描くときは、端の面の外側（$s > R$）も手がかりになります。(1) から、そこでは $B_z = 0$ なので、磁場は端の面にそって、軸から遠ざかる向きです。流線が端の面の外側の部分を横切ることはありません。だから、端の円から出た流線は $z > 0$ の側に、壁を抜けた流線は $z < 0$ の側に広がります（図2(b)）。
    #kotae[$s_0 < R \/ sqrt(2) approx 0.71 R$ のとき。端の円では、軸から $sqrt(2) s_0$ のところを通る。図は図2(b)。]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 7mm, row-gutter: 5pt, align: center + bottom,
        fig-gauss, fig-stream,
        [(a) ソレノイドを囲む閉じた面], [(b) 計算で描いた流線],
      )
    }, [(a) 奥から入った磁束 $Phi$ の半分は端の円から、残りの半分は側面から、閉じた面（青の破線）の外へ出る。(b) 奥の断面を、磁束が等しい8つの輪に分け、それぞれの輪を1本ずつ通るように選んだ。内側の4本（緑の実線）は端の円から $z > 0$ の側へ、外側の4本（紫の破線）は壁を抜けて $z < 0$ の側へ広がる。])

    #strong[(4)]　$z >> R$ では、$z \/ sqrt(R^2 + z^2) = (1 + R^2 \/ z^2)^(-1\/2)$ で、$R^2 \/ z^2$ が小さいので、1次の近似 $(1 + x)^(-1\/2) approx 1 - x \/ 2$ を使えます。
    $ B_z approx (mu_0 n I) / 2 times R^2 / (2 z^2) = (mu_0 n I pi R^2) / (4 pi z^2) = Phi / (4 pi z^2) $

    $4 pi z^2$ は、端を中心とする半径 $z$ の球面の面積です。この式は、磁束 $Phi$ が端から四方八方へ均等に広がっていくときの磁場と同じ形です。(2) で見たように、$Phi$ の半分は端の円から $z > 0$ の側へ、残りの半分は壁から $z < 0$ の側へ出ていきます。遠くから見ると、$R$ くらいの広がりは点に見え、合わせて $Phi$ が、1点から全部の向きに出ていくように見えます。

    もちろん、磁場に本当の湧き出し口はありません。出ていく $Phi$ は、細いソレノイドの中を、奥から運ばれてきたものです。
    #kotae[$B_z approx Phi \/ (4 pi z^2)$。端の円と壁から半分ずつ出た磁束が、遠くからは、1点から均等に広がるように見える。]
  ]
  #verify(
    unit: [$Phi = mu_0 n I pi R^2$ は $"T" dot "m"^2$ で、$4 pi z^2$ で割ると T です。$s_1 = sqrt(2) s_0$ は、長さどうしの関係です。],
    limit: [軸の上の式は、$z = 0$ で $mu_0 n I \/ 2$、$z -> -infinity$ で $mu_0 n I$ になり、(1) の値と、奥の値に一致します。],
    number: [(3) の境目 $s_0 = R \/ sqrt(2)$ の内側を通る磁束は、$mu_0 n I pi R^2 \/ 2 = Phi \/ 2$ です。端から出る磁束が $Phi \/ 2$ という (2) の答えと合います。(4) では、$z = 10 R$ で正しい式と比べると、近似の値は0.7%ほど大きいだけです。],
  )
  #pitfall[
    #slip([「残りの磁束は、端の円のところで消える」と考える], [磁場の発散は0なので、流線が途中で終わることはありません。], [端の手前だけを囲む閉じた面をとると、入る磁束が出る磁束より多くなり、流束が0になりません。])
    #slip([(3) で、磁場が半分だから、流線は2倍の距離を通るとする], [磁束は、磁場と断面積の積です。面積が2倍になればよいので、半径は $sqrt(2)$ 倍です。], [2倍とすると、端から出るのは $s_0 < R \/ 2$ の流線だけになり、その磁束は $Phi \/ 4$ です。(2) の $Phi \/ 2$ と合いません。])
    #slip([(1) の鏡の面の上で、磁場が面に垂直だと決めてしまう], [面に垂直になるのは、2つの半分を合わせた磁場です。半分だけの電流の分布は、鏡に映すと、もう片方の半分に変わってしまいます。], [もとの半分だけでは、$x$、$y$ 成分は打ち消し合う相手がいないので残ります。図2(b) の流線は、端の面を斜めに横切っています。])
  ]
  #further[
    細長い棒磁石は、こうしたソレノイドと同じ形の磁場をもちます。N 極が「磁場の湧き出し口」のように見えるのは、(4) と同じしくみです。磁石の磁場を、中の原子の小さな電流から求めることは、第22巻第6節「磁化」で扱います。
  ]
]
