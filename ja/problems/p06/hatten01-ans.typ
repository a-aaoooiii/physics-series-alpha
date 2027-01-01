#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：β = 35°。速さが最小の楕円（青。焦点 O と、弦 PQ の中点 F′）。灰色の F″ は、速さがもっと大きい楕円の焦点の例
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.7
  let be = 35deg
  let e = calc.cos(be) / (1 + calc.sin(be))
  let at(r, q) = (r * calc.sin(q), r * calc.cos(q))
  let rr(q) = R * calc.sin(be) / (1 - e * calc.cos(q))
  circle((0, 0), radius: R, stroke: (paint: c.ink, thickness: 0.8pt), fill: c.gray-l)
  let P = at(R, -be)
  let Q = at(R, be)
  let F = (0, R * calc.cos(be))
  // 楕円：地球の外は実線、中は点線（通らない部分）
  curve(q => at(rr(q * 1deg), q * 1deg), 35, 325, n: 160, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  curve(q => at(rr(q * 1deg), q * 1deg), -35, 35, stroke: (paint: c.blue, thickness: 1.4pt))
  // O から P、Q、F′
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), Q, stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), F, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(P, Q, stroke: (paint: c.orange, thickness: 1.1pt))
  // ほかの楕円の焦点の例
  let G = (0, F.at(1) - 1.15)
  line(P, G, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  line(Q, G, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  circle(G, radius: 0.06, fill: white, stroke: 0.8pt + c.red)
  content((-0.12, G.at(1) - 0.02), anchor: "north-east", lab(size: 8pt, fill: c.red)[F″])
  arc((0, 0), start: 90deg - be, stop: 90deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.18, 0.55), anchor: "south-west", lab(size: 8pt)[$beta$])
  content((-0.62, 0.72), anchor: "east", lab(size: 8pt, fill: c.sub)[$R$])
  content((0.56, F.at(1) - 0.06), anchor: "north", lab(size: 8pt, fill: c.orange)[$R sin beta$])
  circle(F, radius: 0.07, fill: c.orange, stroke: none)
  content((-0.1, F.at(1) - 0.06), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[F′])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab(size: 8.5pt)[O])
  circle(P, radius: 0.06, fill: c.red, stroke: none)
  circle(Q, radius: 0.06, fill: c.red, stroke: none)
  content((P.at(0) - 0.12, P.at(1) + 0.02), anchor: "south-east", lab(size: 8.5pt)[P])
  content((Q.at(0) + 0.12, Q.at(1) + 0.02), anchor: "south-west", lab(size: 8.5pt)[Q])
  circle(at(rr(0deg), 0deg), radius: 0.05, fill: c.blue, stroke: none)
  content((0, rr(0deg) + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[最高点（遠点）])
})

#solution([1], level: "hatten", title: [いちばん小さな速さで、遠くの街へ], aim: [「速さが最小」を「長半径が最小」に、さらに「もう1つの焦点の位置」に言いかえて、微分を使わずに図形で最小を決めること。], fuda: "6-2, 6-5, 6-6, 2-1", back: [第6節の楕円の大きさと2つの焦点、第2節の力学的エネルギーの保存と脱出速度、第5節の角運動量の保存の使い方、第2巻の1次の近似])[
  #plan[
    打ち出す点の距離はいつも $R$ なので、速さは全エネルギーだけで決まり、全エネルギーは長半径 $a$ だけで決まります。だから、速さを最小にするには、P と Q を通る楕円のうち、$a$ が最小のものを探します。

    楕円の焦点の1つは地球の中心 O です。もう1つの焦点から P、Q までの距離が $a$ で決まるので、三角形の辺の長さの関係から、$a$ の下限が出ます。

    最小の楕円が決まれば、向きは角運動量から、最高点は遠点の距離から求まります。
  ]
  #solve[
    #strong[(1)]　まず、速さを長半径で表します。P は地球の中心から $R$ の点なので、打ち出したときの全エネルギーは $m v_0^2 \/ 2 - G M m \/ R$ です。これが0以上になる速さは、脱出速度以上です。0より小さければ軌道は楕円で、速さは脱出速度より小さくなります。したがって、Q に届く楕円があれば、速さが最小のものは楕円の中にあります。

    楕円の全エネルギーは $-G M m \/ (2 a)$ なので
    $ 1 / 2 m v_0^2 - (G M m) / R = -(G M m) / (2 a), quad "つまり" quad v_0^2 = (2 G M) / R - (G M) / a $
    となります。$a$ が小さいほど、$v_0$ も小さくなります。そこで、P と Q を通る楕円のうち、$a$ が最小のものを探します。

    引力の中心 O は、楕円の焦点の1つです。もう1つの焦点を F′ とします。P も Q も楕円の上にあるので、2つの焦点からの距離の和は $2 a$ です。$"OP" = "OQ" = R$ を引くと、残りの距離は次のようになります。
    $ "PF"' = "QF"' = 2 a - R $

    次に、三角形 PQF′ を考えます（図2）。2辺の和は、残りの辺より短くなれないので、$"PF"' + "QF"' >= "PQ"$ です。二等辺三角形 OPQ を O から下ろした垂線で半分に分けると、弦の長さは $"PQ" = 2 R sin beta$ とわかります。2つを合わせると
    $ 2 (2 a - R) >= 2 R sin beta, quad "つまり" quad a >= R / 2 (1 + sin beta) $
    となり、$a$ の下限が出ました。

    #zu([2], fig2, [$beta = 35 degree$ のときの、速さが最小の軌道（青の実線。点線は地球の中になる部分）。もう1つの焦点 F′ は、弦 PQ の中点にある。F′ が弦から外れた楕円（F″ は例）では、P と Q からの距離の和が PQ より長く、$a$ も $v_0$ も大きくなる。])

    等号が成り立つのは、F′ が線分 PQ の上にあるときです。$"PF"' = "QF"'$ なので、F′ は PQ の中点です。

    最後に、この楕円が本当に P から Q へ飛ぶ道になることを確かめます。O と、PQ の中点 F′ を焦点とし、距離の和が $R (1 + sin beta)$ の楕円は、P と Q を通ります。遠点は O から見て F′ の向き、つまり P と Q の真ん中の向きにあります。P から遠点までは O からの距離が $R$ から増え続け、そこから Q までは $R$ まで減るので、荷物は地球の外だけを通ります。

    したがって、最小の長半径は $a = R (1 + sin beta) \/ 2$ です。これを $v_0^2$ の式に入れると
    $ v_0^2 = (2 G M) / R - (2 G M) / (R (1 + sin beta)) = (2 G M) / R dot (sin beta) / (1 + sin beta) $
    となります。$2 G M \/ R$ は $v_"esc"^2$ なので、比が求まります。

    #kotae[F′ が弦 PQ の中点のとき $a$ が最小で、$a = R (1 + sin beta) \/ 2$。\ $v_0$ は脱出速度の $sqrt(sin beta \/ (1 + sin beta))$ 倍。]

    #strong[(2)]　向きは角運動量から決めます。角運動量は、軌道の方程式 $r = p \/ (1 + e cos phi)$ の $p = L^2 \/ (m k)$（$k = G M m$）とつながっているので、先に $p = a (1 - e^2)$ を求めます。

    2つの焦点の距離は $2 a e$ です。図2で、O から弦 PQ の中点 F′ までの距離は $R cos beta$ なので、$a e = R cos beta \/ 2$ です。$cos^2 beta = (1 + sin beta)(1 - sin beta)$ を使うと
    $ (a e)^2 / a = R^2 / 4 (1 + sin beta)(1 - sin beta) dot 2 / (R (1 + sin beta)) = R / 2 (1 - sin beta) $
    なので
    $ p = a - (a e)^2 / a = R / 2 (1 + sin beta) - R / 2 (1 - sin beta) = R sin beta $
    と、短い式になります。

    $L^2 = m k p$ に $k = G M m$ を入れると、$L^2 = G M m^2 R sin beta$ です。いっぽう、P での速度の、OP に垂直な（水平な）成分は $v_0 cos alpha$ なので、$L = m R v_0 cos alpha$ です。2つを等しいとおいて $cos^2 alpha$ について解き、(1) の $v_0^2$ を入れると、次のようになります。
    $ cos^2 alpha = (G M sin beta) / (R v_0^2) = (G M sin beta) / R dot (R (1 + sin beta)) / (2 G M sin beta) = (1 + sin beta) / 2 $

    2倍角の公式 $cos 2 alpha = 2 cos^2 alpha - 1$ を使うと、$cos 2 alpha = sin beta = cos (90 degree - beta)$ となります。$2 alpha$ は $0 degree$ から $180 degree$ までの角で、この範囲では余弦の値が決まれば角も1つに決まります。したがって、打ち出しの角は次のとおりです。
    $ 2 alpha = 90 degree - beta, quad alpha = 45 degree - beta / 2 $

    最高点は遠点で、O からの距離は $a (1 + e) = a + a e$ です。地球の半径を引くと、高さが出ます。
    $ H = R / 2 (1 + sin beta) + R / 2 cos beta - R = R / 2 (sin beta + cos beta - 1) $

    $beta = 30 degree$ では、$sin beta = 1 \/ 2$、$cos beta = sqrt(3) \/ 2$ です。速さと角は
    $ v_0 = v_"esc" sqrt((1 \/ 2) / (3 \/ 2)) = v_"esc" / sqrt(3) approx 11.2 / 1.73 approx 6.5 "km/s", quad alpha = 45 degree - 15 degree = 30 degree $
    で、高さは
    $ H approx R / 2 (0.5 + 0.865 - 1) approx 0.183 times 6.37 times 10^6 approx 1.2 times 10^6 "m" $
    で、約 1200 km です。

    #kotae[$alpha = 45 degree - beta \/ 2$、$H = R (sin beta + cos beta - 1) \/ 2$。\ $beta = 30 degree$ では、$v_0 approx 6.5$~km/s、$alpha = 30 degree$、$H approx 1.2 times 10^6$~m。]

    #strong[(3)]　$beta$ を rad で測り、1よりずっと小さいとします。$beta$ の1次までの近似では、$sin beta approx beta$、$cos beta approx 1$ です。地表に沿った P と Q の距離は $D = 2 R beta$ です。

    速さは、$1 + sin beta approx 1$ とみなせるので
    $ v_0^2 approx (2 G M) / R beta = (G M) / R^2 dot 2 R beta = g D $
    です。角は $alpha = 45 degree - beta \/ 2 -> 45 degree$、高さは $H approx R beta \/ 2 = D \/ 4$ です。3つとも、平らな地面の結果になります。

    $beta = 90 degree$（Q が地球の反対側）では、$sin beta = 1$ から $a = R$、$cos beta = 0$ から $e = 0$ です。$alpha = 0$、$H = 0$ で、荷物は水平に打ち出されて、地表すれすれの半径 $R$ の円軌道を半周します。速さは $v_0 = v_"esc" \/ sqrt(2) = sqrt(G M \/ R)$ で、円軌道の速さと一致します。

    街が遠くなるほど、$alpha$ は $45 degree$ から $0 degree$ まで、一定の割合で小さくなります。遠くの街ほど、地面そのものが丸く下がって逃げていくので、上へ打ち上げるより、水平に近い向きへ速さを使うほうが得になるからです。

    高さのほうは、$beta = 0$ でも $beta = 90 degree$ でも0なので、途中で最大になります。三角関数の加法定理を使うと
    $ sin beta + cos beta = sqrt(2) sin (beta + 45 degree) $
    と、1つにまとめられます。右辺がいちばん大きいのは、$beta = 45 degree$ のときです。このとき、高さは $H = R (sqrt(2) - 1) \/ 2 approx 0.21 R$ で、約 1300 km です。

    #kotae[$beta -> 0$ で $v_0^2 -> g D$、$alpha -> 45 degree$、$H -> D \/ 4$。$beta = 90 degree$ では地表すれすれの円軌道。\ $alpha$ は $45 degree$ から $0 degree$ まで小さくなり続け、$H$ は $beta = 45 degree$ で最大の約 $0.21 R$。]
  ]
  #verify(
    unit: [$sin beta$ や $e$ は単位のない数です。$v_0^2 = (2 G M \/ R) times$（数）は $"m"^3"/s"^2$ を m で割った $"m"^2"/s"^2$、$a$、$p$、$H$ は $R times$（数）で m となり、どれもそろっています。],
    limit: [$sin beta \/ (1 + sin beta) = 1 - 1 \/ (1 + sin beta)$ は $beta$ とともに増え、いちばん大きくても $1 \/ 2$ です。地表のどこへ届けるにも、速さは $v_"esc" \/ sqrt(2)$（地表すれすれの円軌道の速さ）で足りる、という意味になり、もっともらしい結果です。],
    number: [$beta = 30 degree$ で、最高点の速さを2通りに出します。最高点の距離は $1.183 R$ なので、角運動量の保存から、速さは $v_0 cos 30 degree \/ 1.183 approx 0.732 v_0 approx 0.423 v_"esc"$ です。エネルギーの保存からは $v^2 = v_0^2 - v_"esc"^2 (1 - 1 \/ 1.183) approx (0.333 - 0.155) v_"esc"^2$ で、$v approx 0.42 v_"esc"$ となり、合っています。],
  )
  #pitfall[
    #slip([いつでも $45 degree$ で打ち出すのがよいとする], [$45 degree$ は、地面が平らなときの答えです。$beta = 30 degree$ の街へ $45 degree$ で届かせると、要る速さは約 $0.605 v_"esc" approx 6.8$~km/s で、最小の 6.5 km/s より大きくなります。], [$beta = 90 degree$ で考えます。水平に出せば円軌道で届きます。$45 degree$ では、脱出速度より遅ければ手前に落ち、脱出速度で出せば戻ってきません。どんな速さでも届かないのです。])
    #slip([O から F′ までの距離 $R cos beta$ を $a e$ とする], [$a e$ は楕円の中心から焦点までの距離で、焦点どうしの距離は $2 a e$ です。], [$beta = 30 degree$ で近点の距離 $a - a e$ を計算すると、$0.75 R - 0.87 R$ で負になります。距離が負になることはありません。])
    #slip([平らな地面の式 $v_0^2 = g D$ を、遠い街にも使う], [地面の丸みと、高いところで重力が弱くなることが入っていません。], [$beta = 30 degree$ では $D approx 6.7 times 10^6$~m で、$v_0 approx 8.1$~km/s になります。地表すれすれの円軌道の速さ約 7.9 km/s をこえていて、大きすぎます。])
  ]
  #further[
    速さが最小の値より少し大きいときは、$"PF"' = "QF"' = 2 a - R$ となる F′ が、弦 PQ の両側に1つずつあります。同じ速さで同じ街に届く軌道が、低い道と高い道の2つある、ということです（平らな地面で $30 degree$ と $60 degree$ が同じ距離に届くのと同じです）。本当の地球は自転しているので、飛んでいるあいだに街が動く分だけ、向きを直す必要があります。
  ]
]
