#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：R を急な段の値 (V0/4E)² で割った (sin kw / kw)²。横は kw（0〜4π）
#let fig-sinc = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.6, 2.6)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (13.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((13.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$k w$])
  line((0, 0), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.23 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[急な段の $R$ との比])
  for (k, t) in ((1, [$pi$]), (2, [$2 pi$]), (3, [$3 pi$]), (4, [$4 pi$])) {
    line((k * calc.pi * sx, -0.06), (k * calc.pi * sx, 0.06), stroke: st)
    content((k * calc.pi * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  fplot(u => calc.min(1.0, 1 / (u * u)), 1.0, 4 * calc.pi, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  fplot(u => if u < 0.001 { 1.0 } else { calc.pow(calc.sin(u) / u, 2) }, 0, 4 * calc.pi, sx: sx, sy: sy, n: 300, stroke: (paint: c.blue, thickness: 1.4pt))
  content((2.35 * sx, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[上限 $1 \/ (k w)^2$])
  content((0.35 * sx, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[坂])
})

#solution([2], level: "hyojun", title: [急な段と、ゆるやかな坂：古典にもどるのはいつか], aim: [小さなはね返りを、位相をつけて足すこと。急な段かゆるやかな坂かを決める物差しが、波長であることをつかむこと。], fuda: "39-1, 24-4", back: [第1節の反射の振幅、第24巻第4節の干渉（位相の差で打ち消し合うこと）])[
  #plan[
    低い段1つからのはね返りは、とても小さな波です。坂の全体からは、この小さな波がたくさん戻ってきます。奥の段からの波ほど長い道のりを往復するので、戻ってきたときの位相がそろうとは限りません。

    そこで、割合（反射率）ではなく振幅を、位相の因子をつけて足します。段を限りなく細かくすれば、和は積分になります。最後に絶対値の2乗をとって、反射率にします。
  ]
  #solve[
    #strong[(1)]　エネルギーの余りが $E$ から $E - Delta V$ に減るので、段の先の波数は
    $ k' = k sqrt(1 - (Delta V) / E) approx k (1 - (Delta V) / (2 E)) $
    です。ここでは、$Delta V \/ E$ について1次の近似を使いました。これから $k - k' approx k Delta V \/ (2 E)$ です。分母は $k + k' approx 2 k$ としてよいので
    $ (k - k') / (k + k') approx (Delta V) / (2 E) dot 1 / 2 = (Delta V) / (4 E) $
    です。坂の途中では、段の手前のエネルギーの余りが $E$ より少し小さくなりますが、$V_0$ が $E$ よりずっと小さいので、違いは無視できます。

    位置 $x$ の段まで進むと、位相は $k x$ 進みます。はね返って $x = 0$ まで戻るあいだにも、同じだけ進みます。往復で $2 k x$ なので、戻った波には $ee^(2 ii k x)$ がかかります。
    #kotae[振幅の比は $(k - k') \/ (k + k') approx Delta V \/ (4 E)$。位相は $2 k x$ だけ進んでいる。]

    #strong[(2)]　坂の傾きは $V_0 \/ w$ なので、幅 $dif x$ の部分の高さは $(V_0 \/ w) dif x$ です。そこからのはね返りに位相の因子をかけて、坂の全体で足すと、振幅の比 $r$ は
    $ r approx integral_0^w 1 / (4 E) dot V_0 / w ee^(2 ii k x) dif x = V_0 / (4 E) dot 1 / w integral_0^w ee^(2 ii k x) dif x $
    です。積分を計算します。最後の変形では、$ee^(ii k w)$ をくくり出して、$ee^(ii theta) - ee^(-ii theta) = 2 ii sin theta$ を使います。
    $ 1 / w integral_0^w ee^(2 ii k x) dif x = (ee^(2 ii k w) - 1) / (2 ii k w) = ee^(ii k w) (ee^(ii k w) - ee^(-ii k w)) / (2 ii k w) = ee^(ii k w) (sin k w) / (k w) $
    $ee^(ii k w)$ の絶対値は1なので、反射率 $R = abs(r)^2$ は次の形になります。
    $ R approx (V_0 / (4 E))^2 ((sin k w) / (k w))^2 $
    #kotae[$R approx (V_0 \/ (4 E))^2 (sin k w \/ (k w))^2$。]

    #strong[(3)]　$k w$ が1よりずっと小さいときは、$sin k w approx k w$ なので、2つめのかっこは1になり、$R approx (V_0 \/ (4 E))^2$ です。これは、高さ $V_0$ の急な段の値です。坂の幅が波長よりずっと短いと、どの段からの波もほぼ同じ位相で戻り、全部がそのまま足されます。

    $k w$ が1よりずっと大きいときは、$sin^2 k w <= 1$ なので、$R$ は急な段の値の $1 \/ (k w)^2$ 倍以下です。いろいろな位相の波が打ち消し合い、ほとんどはね返りません（図2）。

    $k w = pi$ では、$sin pi = 0$ なので $R = 0$ です。坂の前半の位置 $x$ と、後半の位置 $x + w \/ 2$ を組にします。2つの段からの波の位相の差は、$2 k dot (w \/ 2) = k w = pi$ です。同じ大きさで符号が逆の波になり、どの組でも打ち消し合います。このとき、坂の幅 $w = pi \/ k$ は、ちょうど波長 $2 pi \/ k$ の半分です。
    #kotae[$k w$ が小さいと急な段と同じ $(V_0 \/ (4 E))^2$、大きいとその $1 \/ (k w)^2$ 倍以下。\ $k w = pi$ では0。前半と後半の、半波長だけ離れた段からの波が打ち消し合う。]

    #strong[(4)]　急な段では
    $ R approx (4.0 / (4 times 100))^2 = 0.010^2 = 1.0 times 10^(-4) $
    です。$w = 0.30$~nm の坂では、$k = sqrt(100 \/ 0.0381) approx 51.2 space "nm"^(-1)$ なので、$k w approx 15.4$ です。1より十分大きいので、(3) の上限から
    $ R <= (1.0 times 10^(-4)) / 15.4^2 approx (1.0 times 10^(-4)) / 237 < 4.3 times 10^(-7) $
    です。急な段の200分の1以下になりました。この電子の波長は $2 pi \/ k approx 0.12$~nm で、坂の幅はその2.4倍ほどしかありません。それでも、はね返りはほとんど消えています。

    古典的な粒子がはね返らないのは、坂がゆるやかだからです。急な段の $R = (V_0 \/ (4 E))^2$ には、質量も $ℏ$ も入っていません。低い坂では $R$ が小さくなりますが、段が急なら、どんなに重い粒子でも同じ割合ではね返るはずです。一方、$k w = sqrt(2 m E) w \/ ℏ$ は、重い粒子ほど大きくなります。目に見える物では、波長がとても短く、どんなに急に見える坂も、波長にくらべればゆるやかなので、$R$ は0とみなせます。
    #kotae[急な段で $1.0 times 10^(-4)$、0.30 nm の坂で $4.3 times 10^(-7)$ 以下。\ 理由は「波長にくらべて、坂がゆるやかだから」。]
  ]
  #zu([2], fig-sinc, [坂の反射率と、同じ高さの急な段の反射率の比 $(sin k w \/ (k w))^2$（青）。$k w = pi$ で0になり、その先では上限（橙の破線）の下で小さくなっていく。])
  #verify(
    unit: [$V_0 \/ (4 E)$ はエネルギーどうしの比、$k w$ は1/長さと長さの積で、どちらも単位がありません。$R$ が割合であることと合います。],
    limit: [$w -> 0$ で $R -> (V_0 \/ (4 E))^2$ です。1つの段の式 $((k - k') \/ (k + k'))^2$ に、$k' approx k (1 - V_0 \/ (2 E))$ を入れた値と一致します。],
    number: [(4) の急な段を、近似しない式でも計算します。$k' \/ k = sqrt(0.96) approx 0.9798$ なので、$R = (0.0202 \/ 1.9798)^2 approx 1.04 times 10^(-4)$ で、近似の $1.0 times 10^(-4)$ とほぼ同じです。],
  )
  #pitfall[
    #slip([振幅ではなく、反射率を足す], [波は、振幅を位相ごと足してから2乗します。先に2乗すると、干渉が消えてしまいます。], [$N$ 個の段なら $R = N times (V_0 \/ (4 E N))^2$ で、段を細かくすると0に近づきます。(3) の $k w$ が小さい場合に、急な段の値へ戻りません。])
    #slip([位相の差を、往復の $2 k x$ ではなく片道の $k x$ とする], [波は、位置 $x$ の段まで行って、そこから戻ってきます。], [$k w = pi$ で $R$ が急な段の約0.41倍残り、0になるのは $k w = 2 pi$ になります。前半と後半の位相の差を数え直すと、$w$ が半波長のときに往復でちょうど $pi$ になるので、気づけます。])
  ]
  #further[
    図2の、$1 \/ (k w)^2$ で小さくなっていくはね返りは、坂の両端の折れ曲がった角から来ています。角も丸めると、はね返りはもっと速く小さくなります。ポテンシャルが波長にくらべてゆっくり変わるときに、はね返りを無視して波を書く方法は、第43巻第9節「WKB近似と接続公式」で扱います。
  ]
]
