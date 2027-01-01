#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ふちの点がたどる道（2回転）。φ = π/2, π, 3π/2 の点に、速度の矢印（V を 0.55 cm とする）
#let fig-path = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.78
  let st = (paint: c.sub, thickness: 0.5pt)
  let z(p) = (R * (p - calc.sin(p)), R * (1 - calc.cos(p)))
  line((-0.4, 0), (4 * calc.pi * R + 0.5, 0), stroke: (paint: c.sub, thickness: 0.7pt))
  for (k, tx) in ((0, [$0$]), (1, [$2 pi R$]), (2, [$4 pi R$])) {
    line((2 * calc.pi * R * k, -0.06), (2 * calc.pi * R * k, 0.06), stroke: st)
    content((2 * calc.pi * R * k, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // φ = π のときの車輪
  circle((calc.pi * R, R), radius: R, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((-0.3, R), (4 * calc.pi * R + 0.4, R), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((4 * calc.pi * R + 0.45, R), anchor: "west", lab(size: 8pt, fill: c.sub)[中心の道])
  curve(p => z(p), 0, 4 * calc.pi, n: 200, stroke: (paint: c.orange, thickness: 1.5pt))
  for p in (calc.pi / 2, calc.pi, 3 * calc.pi / 2) {
    let q = z(p)
    let s = 0.62
    arr(q, (q.at(0) + s * (1 - calc.cos(p)), q.at(1) + s * calc.sin(p)), color: c.green, w: 1.1pt)
    circle(q, radius: 0.05, fill: c.orange, stroke: none)
  }
  content((calc.pi * R + 1.3, 2 * R + 0.02), anchor: "west", lab(fill: c.green)[$2 V$])
  content((z(calc.pi / 2).at(0) - 0.05, R + 0.35), anchor: "south-east", lab(fill: c.green)[$sqrt(2) V$])
  content((z(3 * calc.pi / 2).at(0) + 0.72, R - 0.42), anchor: "west", lab(fill: c.green)[$sqrt(2) V$])
})

#solution([5], level: "hyojun", title: [転がる車輪の、ふちの点がたどる道], aim: [2つの動きの和を複素数1つで書き、微分・絶対値・偏角から、速さと向きと道の形を読むこと。止まって見える瞬間のまわりを、展開で拡大して見ること。], fuda: "2-3, 2-4, 2-7, 1-5", back: [第7節の複素指数関数の微分、第4節の $sin x$、$cos x$ の展開、第1巻第5節の定積分（道のり）])[
  #plan[
    ふちの点の動きは、「中心の動き」と「中心のまわりの回転」の和です。複素数で書くと、回転は $ee^(-ii phi)$ のかけ算で表せるので、2つを足すだけで位置が出ます。

    速さを読むには、$1 - ee^(-ii phi)$ のような「1と、回転したものの差」を、絶対値と偏角がわかる形に直します。半分の角 $ee^(-ii phi \/ 2)$ をくくり出すのがこつです。道に触れる瞬間は速さが0になるので、そのまわりを展開で調べます。
  ]
  #solve[
    #strong[(1)]　車輪が角 $phi$ だけ回ったとき、中心は道にそって $R phi$ 進み、高さは $R$ のままなので、中心の位置は $R phi + ii R$ です。

    次に、中心から見た点の位置（中心から点への矢印）を考えます。はじめは真下にあるので $-ii R$ です。右へ進む車輪は時計回りに回り、時計回りに角 $phi$ 回すことは $ee^(-ii phi)$ をかけることなので、矢印は $-ii R ee^(-ii phi)$ になります。この2つを足します。
    $ z = (R phi + ii R) + (-ii R ee^(-ii phi)) = R (phi + ii - ii ee^(-ii phi)) $
    #kotae[中心の位置 $R phi + ii R$ と、中心から点への矢印 $-ii R ee^(-ii phi)$ の和になる。]

    #strong[(2)]　中心が進む速さが $V$ なので、$R phi = V t$、つまり $phi = (V \/ R) t$ です。$ee^(-ii phi) = ee^(-ii (V \/ R) t)$ の微分は、自分自身に $-ii V \/ R$ をかけたものです。$-ii times (-ii) = -1$ に注意します。
    $ (dif z) / (dif t) = R (V / R - ii dot (-ii) V / R ee^(-ii phi)) = V (1 - ee^(-ii phi)) $

    かっこの中から $ee^(-ii phi \/ 2)$ をくくり出します。残りは、$sin theta = (ee^(ii theta) - ee^(-ii theta)) \/ (2 ii)$ の形です。
    $ 1 - ee^(-ii phi) = ee^(-ii phi \/ 2) (ee^(ii phi \/ 2) - ee^(-ii phi \/ 2)) = 2 ii sin phi / 2 dot ee^(-ii phi \/ 2) $
    さらに $ii = ee^(ii pi \/ 2)$ を使って、指数を1つにまとめます。
    $ (dif z) / (dif t) = 2 V sin phi / 2 dot ee^(ii (pi \/ 2 - phi \/ 2)) $
    $0 < phi < 2 pi$ では $sin (phi \/ 2) > 0$ なので、これは極形式になっています。大きさ（点の速さ）は $2 V sin (phi \/ 2)$、偏角（進む向き）は $pi \/ 2 - phi \/ 2$ です。

    速さが0になるのは $phi = 0$ と $2 pi$、つまり点が道に触れているときです。いちばん大きいのは $phi = pi$、つまり点が車輪のいちばん上にあるときで、中心の2倍の $2 V$ です。
    #kotae[$dif z \/ upright(d) t = V (1 - ee^(-ii phi)) = 2 V sin (phi \/ 2) ee^(ii (pi \/ 2 - phi \/ 2))$。\ 速さは、道に触れているときに0、いちばん上で最大の $2 V$。]

    #strong[(3)]　道のりは、速さを時間で積分したものです。$phi = (V \/ R) t$ から $dif t = (R \/ V) dif phi$ なので、$phi$ の積分に直します。
    $ integral_0^(2 pi) 2 V sin phi / 2 dot R / V dif phi = 2 R [-2 cos phi / 2]_0^(2 pi) = 2 R (2 + 2) = 8 R $
    中心が進む距離は $2 pi R$ なので、その $8 \/ (2 pi) = 4 \/ pi approx 1.27$ 倍です。
    #kotae[$8 R$。中心が進む距離 $2 pi R$ の約 1.27 倍。]

    #strong[(4)]　(1) の式にオイラーの公式 $ee^(-ii phi) = cos phi - ii sin phi$ を入れて、実部と虚部に分けます。
    $ z = R (phi - sin phi) + ii R (1 - cos phi) $
    $sin phi approx phi - phi^3 \/ 6$、$cos phi approx 1 - phi^2 \/ 2$ を入れると、実部では1次の項が打ち消し合って、3次の項が残ります。
    $ "実部" approx (R phi^3) / 6, quad "虚部" approx (R phi^2) / 2 $
    $R = 0.30$~m $= 300$~mm、$phi = 0.1$ では、実部は $300 times 0.001 \/ 6 = 0.05$~mm、虚部は $300 times 0.01 \/ 2 = 1.5$~mm です。$phi = -0.1$ では、3乗の実部だけ符号が変わって $-0.05$~mm、虚部は同じ 1.5 mm です。

    つまり、点が 1.5 mm の高さから道に触れ、また 1.5 mm の高さに戻るまでに、横へは 0.1 mm しか動きません。点は、ほとんど真上から降りてきて、ほとんど真上へ離れていきます。(2) の偏角 $pi \/ 2 - phi \/ 2$ が、$phi -> 0$ で $pi \/ 2$（真上）に近づくことと合っています。

    触れる瞬間の速度は0ですが、加速度は0ではありません。(2) の $V (1 - ee^(-ii phi))$ をもう1回微分すると
    $ (dif^2 z) / (dif t^2) = V dot (ii V) / R ee^(-ii phi) = (ii V^2) / R ee^(-ii phi) $
    で、$phi = 0$ では $ii V^2 \/ R$ です。上向きに大きさ $V^2 \/ R$ の加速度があるので、点は止まったままにならず、すぐに上へ離れます。

    道を描きます。$phi = pi \/ 2$ で $z = R (pi \/ 2 - 1) + ii R$、$phi = pi$ で $z = pi R + 2 ii R$（いちばん高い点）、$phi = 2 pi$ で $z = 2 pi R$（また道に触れる）です。触れるところではとがった形になり、同じ形を $2 pi R$ ごとにくり返します（図2）。
    #kotae[実部は $R phi^3 \/ 6$、虚部は $R phi^2 \/ 2$。$phi = plus.minus 0.1$ で、$plus.minus 0.05$~mm と 1.5 mm。\ $phi = 0$ で $dif^2 z \/ upright(d) t^2 = ii V^2 \/ R$（上向き）。道は図2。]

    #zu([2], fig-path, [ふちの点がたどる道（橙）。緑の矢印は、$phi = pi \/ 2, pi, 3 pi \/ 2$ での速度。いちばん上では中心の2倍の速さで進み、道に触れるところ（$0, 2 pi R, 4 pi R$）では速さが0で、道の形がとがる。])
  ]
  #verify(
    unit: [$dif z \/ upright(d) t$ は $V$ に単位のない数をかけたもので m/s、$V^2 \/ R$ は m²/s² を m で割って m/s² です。道のり $8 R$ は長さです。],
    limit: [点を中心から見ると、大きさ $V$ の速さで回っています。$phi$ が0に近づくとき、中心の速度 $V$ と、回転による速度 $-V$ が打ち消し合って0になります。いちばん上では向きがそろって $V + V = 2 V$ です。],
    number: [道のりを、2つの道と比べます。いちばん高い点まで直線で行って戻ると $2 sqrt(pi^2 + 4) R approx 7.45 R$、横へ $2 pi R$ 進んでから上下に $4 R$ 動くと約 $10.28 R$ です。いつも右へ進みながら、1回だけ上がって下がる道は、直線より長く、横と縦を別々に進むより短くなります。$8 R$ は、たしかにこのあいだにあります。],
  )
  #pitfall[
    - (1) で、回転の向きを逆にして $ee^(ii phi)$ をかける誤りです。すると $dif z \/ upright(d) t = V (1 + ee^(ii phi))$ となり、道に触れている $phi = 0$ での速さが $2 V$ になります。道の上をすべっていることになるので、「すべらない」という条件と合わず、気づけます。
    - (3) で、点は車輪といっしょに回るから、速さはいつも $V$ だと考える誤りです。道のりが $2 pi R$ となり、中心と同じになります。$V$ は中心から見た速さで、道から見た速さには中心の動きが加わります。
    - (3) で、$dif t = (R \/ V) dif phi$ を忘れて $integral_0^(2 pi) 2 V sin (phi \/ 2) dif phi = 8 V$ とする誤りです。道のりの単位が m/s になってしまうので、気づけます。
  ]
  #further[
    道に触れている点の速さが0なので、すべらずに転がる車輪では、道からの摩擦力がはたらいても、その力は仕事をしません。また、この道を上下さかさにした形のすべり台は、2点のあいだをいちばん短い時間ですべり降りる道になります。これは第12巻第4節「変分法の例」で扱います。
  ]
]
