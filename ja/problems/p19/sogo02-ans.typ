#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：緯度 60° の地表を出る流線 r = 4 R_E sin²θ と、赤道の上空を回る陽子。磁場は南半球から北半球へ（赤道の上空で北向き）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.8
  let C = 4 * R
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((0, -1.75), (0, 1.85), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, 1.8), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（北）])
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  for sg in (1, -1) {
    curve(t => (sg * C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t)), 30deg, 150deg, n: 100, stroke: (paint: c.green, thickness: 1.2pt))
    arr((sg * C, -0.1), (sg * C, 0.14), color: c.green, w: 1.2pt, s: 0.6)
    // 近づくところで北半球の地表へ入る向き
    let g(t) = (sg * C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t))
    arr(g(47deg), g(43deg), color: c.green, w: 1.2pt, s: 0.6)
  }
  line((0, 0), (C, 0), stroke: dot)
  content((C / 2 + 0.35, -0.06), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$4 R_upright(E)$])
  line((0, 0), (R * 0.5, R * 0.866), stroke: (paint: c.sub, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: 60deg, radius: 0.3, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.34, 0.13), anchor: "west", box(fill: c.blue-l, inset: 0.5pt, lab(size: 8pt)[$60 degree$]))
  circle((R * 0.5, R * 0.866), radius: 0.05, fill: c.ink, stroke: none)
  // 陽子の円運動（赤道の平面の中。横から見た細い楕円）
  circle((C, 0), radius: (0.22, 0.07), stroke: (paint: c.red, thickness: 1pt))
  content((C + 0.3, 0), anchor: "west", lab(size: 8.5pt, fill: c.red)[陽子])
  // 赤道へ押し戻す力
  let q(t) = (C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t))
  let p1 = q(56deg)
  let p2 = q(64deg)
  arr((p1.at(0) + 0.14, p1.at(1) + 0.16), (p2.at(0) + 0.17, p2.at(1) + 0.14), color: c.red, w: 1.4pt, s: 0.7)
  content((p1.at(0) + 0.3, p1.at(1) + 0.34), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[陽子が受ける力])
})

#solution([2], level: "sogo", title: [地球の磁場を、1つの円電流とみる], aim: [磁気モーメントという1つの数から、源の電流、地表の磁場の向きと強さ、流線の形、粒子の運動までを順に読み出すこと。近似の式を使ってよい範囲を、そのつど数値で確かめること。], fuda: "19", back: [第1・5節の電流密度と円電流の磁場、第10節の磁気双極子の磁場と磁気モーメント、第9節の磁束とベクトルポテンシャル、第6節の閉じた面の流束、第2節のサイクロトロン運動、第3・10節の電流と磁気モーメントにはたらく力])[
  #plan[
    磁気モーメントは「電流 $times$ 面積」なので、面積を決めれば電流が出ます。(3) からは双極子の式だけを使い、地表の点で「上向き」と「北向き」の2つの単位ベクトルに分けます。

    流線の形は、微分方程式を解かずに、磁束から決めます。流線を軸のまわりに回した面は、磁束が通りぬけないからです。最後の3問では、その流線の上の磁場の強さを使い、陽子の円運動を小さな円電流とみて、力の向きを考えます。
  ]
  #solve[
    #strong[(1)]　円電流の磁気モーメントは $m = I pi a^2$ なので
    $ I = m / (pi a^2) = (8.0 times 10^22) / (pi times (3.2 times 10^6)^2) approx 2.5 times 10^9 "A" $
    です。磁気モーメントの向きは、電流の回る向きと右手の関係にあります。南向きに親指を向けると、ほかの指は、北極の上から見て時計回りに曲がります。電流は時計回りです。

    断面積は $pi times (1.0 times 10^6)^2 = 3.14 times 10^12 space "m"^2$ なので、電流密度は
    $ J = (2.49 times 10^9) / (3.14 times 10^12) approx 7.9 times 10^(-4) space "A/m"^2 $
    です。導線では $1.0 \/ (1.0 times 10^(-6)) = 1.0 times 10^6 space "A/m"^2$ なので、$7.9 times 10^(-10)$ 倍です。電流はとても大きくても、広い断面を流れるので、電流密度はごく小さくて済みます。

    #kotae[$2.5 times 10^9$~A、北極の上から見て時計回り。電流密度は $7.9 times 10^(-4) space "A/m"^2$ で、導線の $7.9 times 10^(-10)$ 倍。]

    #strong[(2)]　円電流の軸の上の磁場は $mu_0 I a^2 \/ (2 (a^2 + r^2)^(3\/2))$ です。$m = I pi a^2$ を使うと、磁気双極子の軸の上の磁場 $B_upright(d) = (mu_0 \/ 4 pi) 2 m \/ r^3$ に、1より小さい割合をかけた形になります。
    $ (mu_0 I a^2) / (2 (a^2 + r^2)^(3\/2)) = mu_0 / (4 pi) (2 m) / (r^2 + a^2)^(3\/2) = B_upright(d) (1 + a^2 / r^2)^(-3\/2) $

    北極の地表では $r = R_upright(E) = 2 a$ です。円電流の式の値は、双極子の値 $B_upright(d) = 6.1 times 10^(-5)$~T を $(1 + 1 \/ 4)^(3\/2) = 1.25^(3\/2) = 1.398$ で割って、$4.4 times 10^(-5)$~T です。割合では約 0.72 倍です。地表は、円電流にとって「十分遠く」ではありません。

    ずれが小さいところでは、$a^2 \/ r^2$ について1次の近似で $(1 + a^2 \/ r^2)^(-3\/2) approx 1 - (3 \/ 2) a^2 \/ r^2$ です。ずれが 5% になるのは
    $ 3 / 2 a^2 / r^2 = 0.05, quad r / a = sqrt(30) approx 5.5 $
    のときです。

    #kotae[円電流の式では $4.4 times 10^(-5)$~T で、双極子の値の約 0.72 倍。ずれが 5% 以内になるのは、$a$ の約 5.5 倍より遠く。]

    #strong[(3)]　緯度 $lambda$ の地表の点で、真上を向く単位ベクトルを $hat(bold(r))$、水平に北を向く単位ベクトルを $hat(bold(n))$ とします。$z$ 軸の向きは、緯度の角だけ上へ傾いた北向きなので
    $ bold(e)_z = sin lambda thin hat(bold(r)) + cos lambda thin hat(bold(n)) $
    です。磁気モーメントは $bold(m) = -m bold(e)_z$ で、$bold(m) dot hat(bold(r)) = -m sin lambda$ です。磁気双極子の磁場の式に入れます。
    $ 3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m) &= -3 m sin lambda thin hat(bold(r)) + m (sin lambda thin hat(bold(r)) + cos lambda thin hat(bold(n))) \
      &= m (cos lambda thin hat(bold(n)) - 2 sin lambda thin hat(bold(r))) $

    $B_0 = (mu_0 \/ 4 pi) m \/ R_upright(E)^3 = 3.05 times 10^(-5)$~T とおくと
    $ bold(B) = B_0 (cos lambda thin hat(bold(n)) - 2 sin lambda thin hat(bold(r))) $
    です。北半球（$lambda > 0$）では、北向きの成分 $B_0 cos lambda$ と、下向きの成分 $2 B_0 sin lambda$ をもちます。傾きと大きさは次のとおりです。
    $ tan delta = (2 sin lambda) / (cos lambda) = 2 tan lambda $
    $ B = B_0 sqrt(cos^2 lambda + 4 sin^2 lambda) = B_0 sqrt(1 + 3 sin^2 lambda) $
    2つ目では $cos^2 lambda = 1 - sin^2 lambda$ を使いました。

    緯度 $45 degree$ では $tan delta = 2$ で、$delta$ は約 $63 degree$ です。$sin^2 lambda = 1 \/ 2$ なので、大きさは $B_0$ の $sqrt(2.5) = 1.58$ 倍の $4.8 times 10^(-5)$~T です。

    #kotae[$bold(B) = B_0 (cos lambda thin hat(bold(n)) - 2 sin lambda thin hat(bold(r)))$ から、$tan delta = 2 tan lambda$、$B = B_0 sqrt(1 + 3 sin^2 lambda)$。\ 緯度 $45 degree$ では、下へ約 $63 degree$、$4.8 times 10^(-5)$~T。]

    #strong[(4)]　磁気双極子のベクトルポテンシャルは $bold(A) = (mu_0 \/ 4 pi) bold(m) times hat(bold(r)) \/ r^2$ です。$bold(m)$ と $hat(bold(r))$ のなす角の正弦は $sin theta$ なので（$bold(m)$ が南向きでも同じです）、大きさは $mu_0 m sin theta \/ (4 pi r^2)$ です。向きは、$z$ 軸を中心とする円にそっています。

    磁束は、円にそった $bold(A)$ の循環に等しくなります。円の半径は $r sin theta$ で、円の上では $bold(A)$ の大きさが一定なので、循環は次のとおりです。
    $ abs(Phi) = 2 pi r sin theta times (mu_0 m sin theta) / (4 pi r^2) = (mu_0 m sin^2 theta) / (2 r) $

    #kotae[$bold(A)$ の大きさ $mu_0 m sin theta \/ (4 pi r^2)$ に円周 $2 pi r sin theta$ をかけて、$abs(Phi) = mu_0 m sin^2 theta \/ (2 r)$。]

    #strong[(5)]　流線を $z$ 軸のまわりに1回転させると、曲面ができます。磁場はどこでもこの曲面にそうので、曲面を通りぬける流束は0です。

    流線の上に2点をとり、それぞれを通る2つの円を考えます。2つの円板と、そのあいだの曲面を合わせると、閉じた面になります。閉じた面から出る磁場の流束は0で、曲面からの流束も0です。したがって、2つの円を貫く磁束は等しくなります。

    1本の流線の上では $sin^2 theta \/ r$ が一定です。赤道の上空で通る点までの距離を $C$ とすると、そこでは $theta = 90 degree$、$sin^2 theta = 1$ なので
    $ (sin^2 theta) / r = 1 / C, quad "つまり" quad r = C sin^2 theta $
    です。緯度 $60 degree$ の地表は $theta = 30 degree$ で、$sin^2 theta = 1 \/ 4$、$r = R_upright(E)$ です。
    $ C = R_upright(E) / (1 \/ 4) = 4 R_upright(E) approx 2.6 times 10^7 "m" $

    #zu([2], fig2, [緯度 $60 degree$ の地表を出入りする流線（緑）。赤道の上空では、中心から $4 R_upright(E)$ のところを通る。陽子は、磁場に垂直な小さな円を描く。流線にそって地表へ近づくと、赤道の側へ押し戻される。])

    #kotae[流線を回した曲面を磁束は通りぬけないので、どの点の円でも磁束は同じ。赤道の上空では、中心から地球の半径の4倍（$2.6 times 10^7$~m）。]

    #strong[(6)]　赤道の上空では $sin lambda = 0$ で、大きさは距離の3乗に反比例します。地表の赤道の $1 \/ 4^3 = 1 \/ 64$ なので
    $ B = (3.05 times 10^(-5)) / 64 approx 4.8 times 10^(-7) "T" $
    です。10 keV は $1.6 times 10^(-15)$~J なので、陽子の速さは
    $ v = sqrt((2 times 1.6 times 10^(-15)) / (1.67 times 10^(-27))) = sqrt(1.92 times 10^12) = 1.39 times 10^6 "m/s" $
    です。円の半径と1周の時間は次のとおりです。
    $ (M v) / (e B) = (1.67 times 10^(-27) times 1.39 times 10^6) / (1.6 times 10^(-19) times 4.77 times 10^(-7)) approx 3.0 times 10^4 "m" $
    $ (2 pi M) / (e B) = (2 pi times 1.67 times 10^(-27)) / (1.6 times 10^(-19) times 4.77 times 10^(-7)) approx 0.14 "s" $

    磁場が変わる長さの目安は、中心からの距離 $2.6 times 10^7$~m です。円の半径はその約 $1 \/ 840$ しかありません。磁場は距離の3乗に反比例するので、円の半径だけ離れたときの磁場の変化は、$3 \/ 840$、つまり 0.4% ほどです。1周のあいだ、磁場はほぼ一様とみてよく、この式を使えます。

    #kotae[半径 $3.0 times 10^4$~m、1周 0.14 s。半径は中心からの距離の約 $1 \/ 840$ で、円の中での磁場の変化は 0.4% ほどなので、一様な磁場の式を使ってよい。]

    #strong[(7)]　磁場が手前を向くように見ると、正の電荷は時計回りに回ります。電流も時計回りなので、右手の関係から、磁気モーメントは奥を向き、磁場とちょうど逆向きです。

    緯度 $60 degree$ の地表では、$sin^2 lambda = 3 \/ 4$ なので、大きさは $B_0 sqrt(1 + 9 \/ 4) = B_0 sqrt(13) \/ 2$ です。赤道の上空の $B_0 \/ 64$ と比べると
    $ 64 times 3.61 / 2 approx 1.2 times 10^2 $
    で、約 120 倍です。流線にそって地表へ近づくほど、磁場は強くなります。

    陽子の磁気モーメントを $bold(m)'$、大きさを $m'$ とします。磁場と逆向きなので、エネルギーは $-bold(m)' dot bold(B) = +m' B$ です。磁場が強いところほど高くなります。力は、エネルギーが低くなる向き、つまり磁場が弱くなる向きにはたらきます。近づいていく陽子は、地表から遠ざかり、赤道の上空へ戻る向きに押されます（図2）。

    #kotae[磁気モーメントは磁場と逆向き。磁場の大きさは約 120 倍になる。力は、磁場の弱くなる向き、つまり赤道の上空へ押し戻す向き。]

    #strong[(8)]　半径 $C = 2.56 times 10^7$~m の円電流の中心の磁場は $mu_0 I \/ (2 C)$ なので、$I$ について解きます。
    $ I = (2 C B) / mu_0 = (2 times 2.56 times 10^7 times 1.0 times 10^(-7)) / (4 pi times 10^(-7)) approx 4.1 times 10^6 "A" $

    (3) から、赤道の地表の磁場は水平に北向きです。弱めるには、輪の中に南向きの磁場をつくらなければなりません。右手の親指を南に向けると、電流は北極の上から見て時計回りです。弱める割合は $1.0 times 10^(-7) \/ (3.05 times 10^(-5)) approx 0.0033$、つまり約 0.3% です。

    #kotae[$4.1 times 10^6$~A、北極の上から見て時計回り。赤道の地表の磁場を約 0.3% 弱める。]
  ]
  #verify(
    unit: [(4) の $mu_0 m \/ r$ は $"N/A"^2 times "A" dot "m"^2\/"m" = "N" dot "m/A" = "T" dot "m"^2$ で、磁束の単位です。(8) の $C B \/ mu_0$ は $"N/A"\/("N/A"^2) = "A"$ です。],
    limit: [(3) で $lambda = 0$ とすると、磁場は水平で大きさ $B_0$ です。$lambda = 90 degree$ では真下を向き、大きさは $2 B_0 = 6.1 times 10^(-5)$~T で、(2) の双極子の値に戻ります。],
    number: [(5) の流線の向きを、(3) で確かめます。$r = C sin^2 theta$ の線の上では、$r$ の変化 $dif r = 2 C sin theta cos theta dif theta$ と、横への動き $r dif theta = C sin^2 theta dif theta$ の比が $2 cos theta \/ sin theta$ です。$theta = 90 degree - lambda$ なので $2 tan lambda$ で、磁場の傾き $tan delta$ と同じです。流線は、どの点でも磁場にそっています。],
  )
  #pitfall[
    #slip([(3) で、磁気モーメントを北向きにとる], [方位磁針の N 極が北を指すので、北向きと思いこみやすいところです。], [赤道の地表の磁場が南向きになり、方位磁針の N 極が北を指すことと合いません。(1) と (8) の電流の向きも逆になります。大きさは変わらないので、数値だけでは気づけません。])
    #slip([(5) で、$sin^2 theta$ の $theta$ に緯度 $60 degree$ を入れる], [$theta$ は赤道からではなく、$z$ 軸から測った角です。], [$C = R_upright(E) \/ (3 \/ 4) approx 1.3 R_upright(E)$ になります。この間違いでは、赤道の地表（緯度 $0 degree$）を通る流線が無限に遠くまで行くことになり、おかしいと気づけます。])
    #slip([(8) で、「(1) も時計回りで、赤道の地表に北向きの磁場をつくるから、時計回りなら強める」とする], [円電流の磁場は、輪の中と、輪と同じ平面の外側とで逆向きです。内側の (1) の輪に対しては、赤道の地表は輪の外です。(8) の輪に対しては、輪の中です。], [右手の親指以外の指を (8) の電流の向きに曲げて、輪の中心の磁場の向きを確かめると、親指が南を向くことで気づけます。])
  ]
  #further[
    地球の磁場の本当の源は、地球の中のとけた鉄の、複雑な電流です。1つの円電流は、大きさをつかむための粗い模型で、(2) の円電流の値より双極子の値のほうが、実際の極の磁場に近くなります。(7) のように、粒子が磁場の強いところから押し返されるしくみは、第60巻第4節「荷電粒子のドリフト」で、磁気ミラーとして調べます。
  ]
]
