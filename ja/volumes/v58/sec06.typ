#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：HR図（模式図）。横は log10 T（左が高温。4.6 → 3.4）、縦は log10(L/L_sun)。
// 主系列は L = M^3.5、R = M^0.8（M は太陽を単位、0.2〜20）で描いた。斜めの破線は半径一定の線 log L = 2 log(R/R_sun) + 4 log(T/5772)。
#let wbox(body) = box(fill: white, inset: 1.2pt, body)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(lt) = (4.6 - lt) * 4.2
  let Y(ll) = (ll + 4.5) * 0.34
  let lts = 5772
  let l0 = calc.log(lts)
  // 軸
  line((0, 0), (X(3.4) + 0.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(6.6)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (tk, s) in ((30000, [30000]), (10000, [10000]), (6000, [6000]), (3000, [3000])) {
    let x = X(calc.log(tk))
    line((x, 0), (x, -0.07), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((X(3.4) + 0.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  for (v, s) in ((-4, [$10^(-4)$]), (-2, [$10^(-2)$]), (0, [1]), (2, [$10^2$]), (4, [$10^4$]), (6, [$10^6$])) {
    line((0, Y(v)), (-0.07, Y(v)), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, Y(v)), anchor: "east", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((0.1, Y(6.6)), anchor: "west", lab(size: 8pt, fill: c.sub)[$L slash L_dot.o$])
  // 半径一定の線（図の枠の中だけ）
  let rline(rr) = {
    let ll(lt) = 2 * calc.log(rr) + 4 * (lt - l0)
    let a = calc.max(3.4, l0 + (-4.5 - 2 * calc.log(rr)) / 4)
    let b = calc.min(4.6, l0 + (6.1 - 2 * calc.log(rr)) / 4)
    line((X(a), Y(ll(a))), (X(b), Y(ll(b))), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  }
  rline(0.01)
  rline(1)
  rline(100)
  // 巨星・超巨星・白色矮星のあたり
  circle((X(3.65), Y(2.0)), radius: (0.5, 0.38), fill: c.red-l, stroke: (paint: c.red, thickness: 0.5pt))
  content((X(3.65), Y(2.0)), lab(size: 8pt, fill: c.red)[巨星])
  rect((X(4.3), Y(5.1)), (X(3.5), Y(6.1)), radius: 0.12, fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.5pt))
  content(((X(4.3) + X(3.5)) / 2, Y(5.6)), lab(size: 8pt, fill: c.purple)[超巨星])
  circle((X(4.1), Y(-2.65)), radius: (0.5, 0.28), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.5pt))
  content((X(4.1), Y(-2.65)), wbox(lab(size: 8pt, fill: c.ink)[白色矮星]))
  // 半径の札（線の上に白地で置く）
  content((X(4.47), Y(-4 + 4 * (4.47 - l0))), wbox(lab(size: 7.5pt, fill: c.sub)[$0.01 R_dot.o$]))
  content((X(4.5), Y(4 * (4.5 - l0))), wbox(lab(size: 7.5pt, fill: c.sub)[$R_dot.o$]))
  content((X(3.42), Y(4 + 4 * (3.42 - l0))), wbox(lab(size: 7.5pt, fill: c.sub)[$100 R_dot.o$]))
  // 主系列
  let ms = range(0, 41).map(i => {
    let lm = calc.log(0.2) + (calc.log(20) - calc.log(0.2)) * i / 40
    let ll = 3.5 * lm
    let lr = 0.8 * lm
    let lt = l0 + (ll - 2 * lr) / 4
    (X(lt), Y(ll))
  })
  line(..ms, stroke: (paint: c.blue.lighten(60%), thickness: 7pt, cap: "round"))
  line(..ms, stroke: (paint: c.blue, thickness: 0.9pt))
  let llb(lt) = 3.5 * (lt - l0) / 0.475
  line((X(4.02), Y(llb(4.02)) + 0.12), (X(3.96), Y(3.0)), stroke: (paint: c.blue, thickness: 0.4pt))
  content((X(3.96) - 0.02, Y(3.0)), anchor: "south-west", lab(size: 8pt, fill: c.blue)[主系列])
  // 太陽
  circle((X(l0), Y(0)), radius: 0.07, fill: c.orange, stroke: none)
  content((X(l0) - 0.12, Y(0) - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.orange)[太陽])
})

// 図6.2：太陽と同じ質量の星の一生の道すじ（模式図。点の位置はおおよそ）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(lt) = (5.15 - lt) * 2.9
  let Y(ll) = (ll + 4.5) * 0.33
  line((0, 0), (X(3.4) + 0.2, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(5.6)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for (tk, s) in ((100000, [$10^5$]), (30000, [$3 times 10^4$]), (10000, [$10^4$]), (3000, [3000])) {
    let x = X(calc.log(tk))
    line((x, 0), (x, -0.07), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((X(3.4) + 0.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  for (v, s) in ((-4, [$10^(-4)$]), (-2, [$10^(-2)$]), (0, [1]), (2, [$10^2$]), (4, [$10^4$])) {
    line((0, Y(v)), (-0.07, Y(v)), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, Y(v)), anchor: "east", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((0.1, Y(5.6)), anchor: "west", lab(size: 8pt, fill: c.sub)[$L slash L_dot.o$])
  let lt(tk) = calc.log(tk)
  let P(p) = (X(lt(p.at(0))), Y(p.at(1)))
  // 主系列 → 赤色巨星の先端
  let rg = ((5772, 0), (5500, 0.25), (5000, 0.45), (4600, 1.0), (4200, 2.0), (3700, 3.3))
  line(..rg.map(P), stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  // ヘリウムフラッシュのあと、ヘリウムを燃やす段階へ
  line(P((3700, 3.3)), P((4700, 3.05)), P((5150, 1.85)), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  // ふたたび巨星へ
  let agb = ((5150, 1.7), (4500, 2.3), (3500, 3.6))
  line(..agb.map(P), stroke: (paint: c.purple, thickness: 1pt), mark: (end: "stealth", fill: c.purple, scale: 0.45))
  // 外側のガスを失って高温へ → 白色矮星として冷える
  let wd = ((3500, 3.6), (10000, 3.65), (100000, 3.5), (120000, 2.0), (60000, 0.0), (20000, -2.0), (8000, -3.6))
  line(..wd.map(P), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  // 札
  circle(P((5772, 0)), radius: 0.07, fill: c.orange, stroke: none)
  content((P((5772, 0)).at(0) + 0.08, P((5772, 0)).at(1) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.orange)[今の太陽（主系列）])
  content((P((4600, 1.0)).at(0) + 0.12, P((4600, 1.0)).at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[赤色巨星])
  content((P((3700, 3.3)).at(0) + 0.15, P((3700, 3.3)).at(1) - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.ink)[ヘリウムフラッシュ])
  content((P((5150, 1.7)).at(0) - 0.12, P((5150, 1.7)).at(1)), anchor: "east", lab(size: 8pt, fill: c.ink)[ヘリウムを燃やす])
  content((X(lt(25000)), Y(3.65) + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[外側のガスを失う（惑星状星雲）])
  content((P((8000, -3.6)).at(0) + 0.12, P((8000, -3.6)).at(1) + 0.1), anchor: "west", lab(size: 8pt, fill: c.blue)[白色矮星として冷える])
})

#opener(no: 6, title: [星の進化], subtitle: [明るさと温度で星を並べると、星の一生の道すじが見えてくる])

#goals(time: [80〜100分],
  [#strong[HR図]の上で、半径が同じ星が傾き4の直線に並ぶことを示し、星の半径を光度と表面の温度から求められる],
  [#strong[主系列]を、中心で水素を燃やしている段階として説明し、質量による光度と寿命の変わり方を使って、星団の年齢を見積もれる],
  [中心の水素を使いきった星が、赤色巨星になり、ヘリウムを燃やし、白色矮星になるまでの道すじを、ビリアル定理と縮退圧で説明できる],
)

#prereq[#box[第1節]（光度と半径）、#box[第2節]（静水圧平衡）、#box[第3節]（ビリアル定理）、#box[第4節]（光度と質量）、#box[第5節]（星の寿命とガモフの窓）、#box[第45巻第6節]（縮退圧）、#box[第45巻第9節]（ステファン-ボルツマンの法則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

夜空の星は、明るさも色もさまざまです。1911~年ごろにヘルツシュプルング、1913~年にラッセルは、それぞれ、星の明るさと色（表面の温度）を図にすると、星がでたらめには散らばらず、いくつかの帯や集まりに並ぶことに気づきました。

この図は、星の一生を読み解く地図です。#box[第5節]までに、星が水素を燃やして光ること、その寿命が質量で決まることを見ました。

この節では、この図の上で、星の一生の道すじをたどります。

#recall(src: [#box[第1節]、#box[第3節]、#box[第4節]、#box[第5節]、#box[第45巻第6・9節]])[
  - 光度と半径（#box[第1節]、#box[第45巻第9節]）：表面の温度$T$、半径$R$の星の光度は$L = 4 pi R^2 sigma T^4$です（ステファン-ボルツマンの法則）。
  - ビリアル定理（#box[第3節]）：つり合った星が縮むと、重力のエネルギーの半分が熱になり、温度が上がります。
  - 光度と質量、星の寿命（#box[第4・5節]）：放射で運ぶ星ではおよそ$L prop M^3$で、光れる時間は$M slash L$に比例します。反応の速さは温度にとても敏感で、ガモフの窓の山の高さ$ee^(-tau)$、$tau = 3 E_0 slash (k_"B" T)$、$E_0^3 = E_"G" (k_"B" T)^2 slash 4$で決まります。
  - 縮退圧（#box[第45巻第6節]）：密度の大きい電子の気体では、パウリの排他原理のために、温度が0でも圧力（縮退圧）がはたらき、その大きさは密度だけで決まります。
]

#part[HR図]

#step(1, [光度と表面の温度で並べる])[
  横軸に表面の温度$T$（左が高温）、縦軸に光度$L$をとり、どちらも対数の目盛りで星を描きます。$L = 4 pi R^2 sigma T^4$の対数をとると
  $ log_10 (L / L_dot.o) = 2 log_10 (R / R_dot.o) + 4 log_10 (T / T_dot.o) $
  なので、半径が同じ星は、傾き4の直線の上に並びます（#box[$T_dot.o = 5772$~K]）。図の右上ほど大きな星、左下ほど小さな星です。
]

#definition(title: [定義　HR図])[
  星の表面の温度（または色）を横軸に、光度（または絶対等級）を縦軸にとった図を、#strong[HR図]（ヘルツシュプルング-ラッセル図、Hertzsprung--Russell diagram）と呼びます。横軸は、左ほど温度が高くなるように描きます。
]

#zu("6.1", fig61, [HR図（模式図）。主系列は質量$0.2 M_dot.o$（右下）から$20 M_dot.o$（左上）まで。斜めの破線は半径が同じ星の並ぶ線。])

#readeq[
  - #strong[意味]：同じ温度なら、明るい星ほど大きく、同じ明るさなら、温度の低い（赤い）星ほど大きい星です。
  - #strong[集まり]：星の多く（9#sym.wj;割ほど）は左上から右下への帯（主系列）に並びます。右上には太陽の数十〜数百倍の半径の巨星・超巨星、左下には地球ほどの大きさの白色矮星があります（確認問題6.1）。
]

#part[主系列]

#step(2, [主系列は水素を燃やす星])[
  主系列の星は、どれも中心で水素をヘリウムに変えて光っています。主系列の上での位置は、おもに質量で決まり、重い星ほど左上（熱く明るい）、軽い星ほど右下にきます。
]

#definition(title: [定義　主系列])[
  中心で水素をヘリウムに変える核融合で光り、静水圧平衡と熱のつり合いを保っている段階の星を、#strong[主系列]（main sequence）の星と呼びます。HR図では、左上から右下への帯に並びます。
]

#step(3, [主系列の傾きを見積もる])[
  #box[第5節]で見たように、反応の速さは温度にとても敏感なので、質量が大きく変わっても、中心の温度はあまり変わりません。

  中心の温度がおよそ同じとすると、#box[第3節]の$overline(T) prop M slash R$から$R prop M$です。これと$L prop M^3$を$L = 4 pi R^2 sigma T^4$に入れると
  $ T^4 prop L / R^2 prop M^3 / M^2 = M, quad "つまり" quad T prop M^(1 slash 4), quad L prop T^(12) $
  です。主系列が急な傾きの帯になるのは、このためです。実際の主系列の星では、太陽の1〜10~倍の質量で$L prop M^(3.5)$、$R prop M^(0.8)$ほどで、$L prop T^7$ほどになります（確認問題6.2）。

  寿命は$M slash L prop M^(-2.5)$で、太陽（約100#sym.wj;億年）より10~倍重い星は約3000#sym.wj;万年、太陽の5#sym.wj;分の1の星は数千億年以上光ります。
]

#example("read-6",split:false,title: [星団の年齢])[
  星団の星は、同じガスの雲からほぼ同時に生まれたので、年齢が同じです。重い星ほど早く主系列を離れるので、HR図の主系列は、左上から順に消えていきます。

  ある星団で、主系列に残っているいちばん重い星（主系列の上の端）が$2 M_dot.o$だったとすると、星団の年齢はその星の寿命と同じで
  $ t approx 10^(10) med "年" med times 2^(-2.5) approx 1.8 times 10^9 med "年" $
  です。主系列の上の端が太陽ほどの星団は、約100#sym.wj;億年たっています。
]

#part[主系列のあと]

#step(4, [赤色巨星になる])[
  中心の水素を使いきると、ヘリウムの芯では核融合が止まり、芯はエネルギーを失って縮みます。ビリアル定理のとおり、縮む芯は熱くなり、そのまわりの殻で水素が燃えはじめます。

  このとき、星の外側のガスは大きく膨らみ、表面は4000~Kほどに冷えて、半径が太陽の数十〜100倍の赤色巨星になります（外側が膨らむ理由は、詳しい星の模型の計算によるので、この節では導きません）。太陽も約50#sym.wj;億年後に赤色巨星になります。
]

#step(5, [ヘリウムを燃やす])[
  ヘリウム4を3~つ合わせて炭素12にする反応（トリプルアルファ反応）は
  $ 3 thin ""^4"He" -> ""^12"C" + gamma, quad Q = (3 times 4.002603 - 12.000000) times 931.5 "MeV" med approx 7.27 "MeV" $
  で、2~つのヘリウム4がまず不安定なベリリウム8になり、それが壊れる前（約#box[$10^(-16)$~s]）にもう1~つのヘリウム4が加わって進みます。

  ヘリウム4どうし（$Z_1 Z_2 = 4$）の障壁は陽子どうしより高く、#box[第5節]のガモフのエネルギー（$mu$は換算質量）
  $ E_"G" = 2 mu c^2 (pi Z_1 Z_2 e^2 slash (4 pi epsilon_0 ℏ c))^2 $
  は約31~MeVで、ガモフの窓の山$ee^(-tau)$が十分に高くなるには、#box[$10^8$~K]ほどの温度が必要です（確認問題6.3）。縮んで熱くなる芯は、やがてこの温度に届きます。
]

#step(6, [ヘリウムフラッシュと、その後])[
  太陽ほどの星では、芯がこの温度に届く前に、電子の気体が縮退します（#box[第45巻第6節]）。縮退した芯の圧力は密度だけで決まり、温度によらないので、ヘリウムが燃えて温度が上がっても、芯は膨らまず、冷えません。

  #box[第5節]の温度調節がはたらかないので、反応は暴走し、短い時間に一気に進みます。これをヘリウムフラッシュと呼びます。

  温度が上がって縮退がとけると、芯は膨らみ、ヘリウムは落ち着いて燃えるようになります。

  ヘリウムも使いきると、炭素と酸素の芯のまわりで、ヘリウムと水素の殻が燃え、星はふたたび大きく明るくなります。

  太陽の8~倍ほどより軽い星は、やがて外側のガスを宇宙へ放ち（惑星状星雲）、残った芯が白色矮星になります（図6.2）。

  それより重い星は、炭素・ネオン・酸素・ケイ素と次々に燃やして鉄の芯を作り、最後に芯がつぶれます（#box[第7節]）。
]

#zu("6.2", fig62, [太陽と同じ質量の星の一生の道すじ（模式図）。主系列から赤色巨星になり、ヘリウムフラッシュのあとヘリウムを燃やし、ふたたび巨星になったあと、外側のガスを失って白色矮星として冷えていく。])

#stuck[
  #qa(
    [赤色巨星は表面が冷たいのに、なぜ明るいのですか。],
    [半径がとても大きいからです。$L = 4 pi R^2 sigma T^4$で、温度が太陽の0.7~倍でも、半径が50~倍なら光度は#box[$50^2 times 0.7^4 approx 600$~倍]です。],
  )
  #qa(
    [芯が縮むと温度が上がるのに、なぜ外側は膨らんで冷えるのですか。],
    [芯と外側が別々にふるまうからです。芯は重力で縮んで熱くなり、殻で燃える水素の出すエネルギーが増えて、外側のガスを押し広げます。外側が膨らむ大きさは、詳しい星の模型の計算で決まります。],
  )
]

#misread[
  「赤色巨星は、燃料がなくなりかけて冷えていく星」は誤りです。表面は冷えていますが、中心の芯は縮んで主系列のときより熱くなり、まわりの殻では水素がさかんに燃えています。光度も主系列のときより大きくなります。
]

#summary[HR図で、半径が同じ星は傾き4の直線に、星の9#sym.wj;割は主系列に並びます。\ 主系列を離れた星は、芯が縮んで熱くなり、赤色巨星になります。]

#exercise("E6-0", [主系列を離れる星の明るさ],kind:[例題])[
星団Bの年齢は星団Aの32~倍です。どちらも星がほぼ一斉に生まれ、主系列で$L prop M^(3.5)$が成り立つとします。

使える燃料の質量は星の質量に比例します。主系列の上端にある星の光度はBではAの何倍ですか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  HR図から星の大きさを求めます（#box[$T_dot.o = 5772$~K]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　光度$100 L_dot.o$、表面の温度4000~Kの赤色巨星の半径は、太陽の何倍ですか。],
    [(2)　光度$10^(-3) L_dot.o$、表面の温度10000~Kの白色矮星の半径を求め、地球の半径（#box[$6.37 times 10^6$~m]）と比べなさい。],
    [(3)　シリウスの伴星（シリウスB）は、光度が$0.025 L_dot.o$、表面の温度が25000~K、質量が$1.0 M_dot.o$です。半径と平均の密度を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  主系列の形と寿命を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$L prop M^(3.5)$、$R prop M^(0.8)$のとき、$T$は$M$の、$L$は$T$の#box[何乗]に比例しますか。],
    [(2)　（1）の関係で、$10 M_dot.o$の主系列の星の光度と表面の温度を求めなさい。],
    [(3)　ある星団の主系列の上の端の星は、光度が太陽の約280~倍でした。$L prop M^(3.5)$から質量を求め、星団の年齢を見積もりなさい（寿命は$10^(10) med "年" med times (M slash M_dot.o)^(-2.5)$）。],
  )
]

#exercise("s6.3", [6.3])[
  ヘリウムの核融合を調べます（$1 "u" med = 931.494 "MeV" slash c^2$、$k_"B" = 8.617 times 10^(-5)$~#box[eV/K]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　トリプルアルファ反応で、質量の#box[#set text(cjk-latin-spacing: none);何%]がエネルギーになりますか。水素がヘリウムになるとき（0.71%）と比べなさい。],
    [(2)　$e^2 slash (4 pi epsilon_0) = 1.440$~#box[MeV·fm]、$ℏ c = 197.3$~#box[MeV·fm]を使って、ヘリウム4どうし（$Z_1 Z_2 = 4$、換算質量#box[$mu c^2 = 1864$~MeV]）の$E_"G"$を求めなさい。],
    [(3)　（2）の$E_"G"$で、#box[$T = 1.57 times 10^7$~K]と#box[$10^8$~K]のときの$tau$を求め、ガモフの窓の山の高さ$ee^(-tau)$が何倍ちがうかを答えなさい。],
    [(4)　水素を使いきった芯が縮むと熱くなるわけをビリアル定理で、太陽ほどの星でヘリウムの燃えはじめが暴走するわけを縮退圧で説明しなさい。],
  )
]

#deepdive[
  ヘリウムから炭素を作る反応は、ベリリウム8にもう1~つのヘリウム4が加わる速さが十分でなければ進みません。

  1953~年にホイルは、星の中で炭素ができるためには、炭素12にちょうどよいエネルギー（約7.65~MeV）の励起状態があるはずだと考え、その状態は同じ年に実験で見つかりました。

  鉄より重い元素の多くは、核融合ではなく、原子核が中性子を次々に取りこむ反応で作られます。その一部は、2017~年に重力波で観測された中性子星どうしの合体で作られたことが、その光の観測から確かめられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([HR図で、半径が同じ星の並ぶ線を示し、星の半径を求められる], [ステップ1、定義（HR図）、図6.1、式を読む、確認問題6.1]),
  ([主系列を説明し、光度と寿命の質量による変わり方から、星団の年齢を見積もれる], [ステップ2・3、定義（主系列）、#study-ref("read-6")[解説例「星団の年齢」]、確認問題6.2]),
  ([主系列のあとの道すじを、ビリアル定理と縮退圧で説明できる], [ステップ4〜6、図6.2、手が止まりやすいところ、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　白色矮星と中性子星])[
  燃料を使いきった星の芯が、電子や中性子の縮退圧でどこまで支えられるかを、チャンドラセカール限界から調べます。
]
]
