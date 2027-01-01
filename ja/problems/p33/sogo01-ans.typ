#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 相図の部品（両軸とも対数の目盛り）。横 log10(T)：1.70〜3.02、縦 log10(P)：3.6〜8
#let PX(T) = (calc.log(T) - 1.70) * 7.2
#let PY(P) = (calc.log(P) - 3.6) * 1.15
#let phase(full) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let Q(T, P) = (PX(T), PY(P))
  // 逆転の線：P = Pc (24√(3t) − 12t − 27)、t = T/Tc
  let tc = 126.16
  let pc = 3.388e6
  let pinv(T) = { let t = T / tc; pc * (24 * calc.sqrt(3 * t) - 12 * t - 27) }
  // 共存曲線（ln P を 1/T の1次式でつなぐ：63 K・1.25e4、77 K・1.0e5、126 K・3.4e6）
  let seg(T1, P1, T2, P2, Te: none) = range(0, 31).map(i => {
    let T = T1 + ((if Te == none { T2 } else { Te }) - T1) * i / 30
    let w = (1 / T - 1 / T1) / (1 / T2 - 1 / T1)
    Q(T, calc.exp(calc.ln(P1) + (calc.ln(P2) - calc.ln(P1)) * w))
  })
  if full {
    // 逆転の線は、96.6 K（共存曲線と交わるところ）から 852 K まで
    let pts = range(0, 121).map(i => { let T = 96.6 * calc.pow(850.3 / 96.6, i / 120); Q(T, pinv(T)) }) + (Q(851.6, 4.0e3),)
    line(..pts, Q(59, 4.0e3), ..seg(63, 1.25e4, 77, 1.0e5), ..seg(77, 1.0e5, 126, 3.4e6, Te: 96.6), close: true, fill: c.green-l, stroke: none)
    line(..pts, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  }
  line((-0.1, 0), (PX(1050) + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, PY(1e8) + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((PX(1050) + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  content((-0.4, PY(1e8) + 0.4), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$P$（Pa）])
  for T in (63, 77, 126, 300) {
    line((PX(T), -0.06), (PX(T), 0.06), stroke: st)
    content((PX(T), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  if full {
    for T in (150, 852) {
      line((PX(T), -0.06), (PX(T), 0.06), stroke: st)
      content((PX(T) + if T == 150 { 0.08 } else { 0 }, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#T$])
    }
  }
  for (k, tx) in ((4, [$10^4$]), (5, [$10^5$]), (6, [$10^6$]), (7, [$10^7$]), (8, [$10^8$])) {
    line((-0.06, (k - 3.6) * 1.15), (0.06, (k - 3.6) * 1.15), stroke: st)
    content((-0.12, (k - 3.6) * 1.15), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line(..seg(63, 1.25e4, 77, 1.0e5), ..seg(77, 1.0e5, 126, 3.4e6), stroke: (paint: c.ink, thickness: 1.3pt))
  line(Q(63, 1.25e4), Q(66, 1e8), stroke: (paint: c.ink, thickness: 1.3pt))
  line(Q(63, 1.25e4), Q(59, 4e3), stroke: (paint: c.ink, thickness: 1.3pt))
  content(Q(56, 3e6), anchor: "center", lab(size: 8.5pt)[固体])
  content(Q(82, 1.6e7), anchor: "center", lab(size: 8.5pt)[液体])
  content(if full { Q(170, 1.6e4) } else { Q(190, 3e5) }, anchor: "center", lab(size: 8.5pt)[気体])
  for (T, P) in ((63, 1.25e4), (126, 3.4e6)) { circle(Q(T, P), radius: 0.07, fill: c.red, stroke: none) }
  content((PX(63) + 0.12, PY(1.25e4) - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[三重点])
  if full { content((PX(126) + 0.24, PY(3.4e6) + 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[臨界点]) } else { content((PX(126) - 0.1, PY(3.4e6) + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.red)[臨界点]) }
  if full {
    arr(Q(300, 1e5), Q(300, 1e7), color: c.red, w: 1.6pt)
    arr(Q(300, 1e7), Q(150, 1e7), color: c.red, w: 1.6pt)
    line(Q(150, 1e7), Q(78.5, 1.17e5), stroke: (paint: c.blue, thickness: 1.6pt, dash: "dotted"), mark: (end: "stealth", fill: c.blue, scale: 0.55))
    arr(Q(77, 1e5), Q(294, 1e5), color: c.blue, w: 1.6pt)
    content((PX(300) + 0.12, PY(8e5)), anchor: "west", lab(size: 8pt, fill: c.red)[圧縮機])
    content((PX(218), PY(1e7) - 0.09), anchor: "north", lab(size: 8pt, fill: c.red)[すれちがう管])
    content((PX(116) + 0.1, PY(9e5) - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[弁])
    content((PX(165), PY(1e5) + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[もどりながら温まる])
    content((PX(560), PY(1.5e6)), anchor: "center", lab(size: 8pt, fill: c.green, w: 2.2cm)[弁を通すと\ 冷える範囲])
    content((PX(400), PY(3.4e7) + 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[$(partial T \/ partial P)_H = 0$])
    circle(Q(300, 2.9e7), radius: 0.06, fill: c.green, stroke: none)
  } else {
    line(Q(300, 1e5), Q(300, 1e8), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.45))
    content((PX(300) + 0.12, PY(5e6)), anchor: "west", lab(size: 8pt, fill: c.blue, w: 3.4cm, al: left)[300 K で押す：\ 共存曲線にぶつからない])
  }
  for (T, P) in ((300, 1e5), (77, 1e5)) { circle(Q(T, P), radius: 0.07, fill: c.ink, stroke: none) }
  content((PX(300) + 0.12, PY(1e5)), anchor: "west", lab(size: 8pt)[はじめ])
  content((PX(77) + 0.12, PY(1e5) - 0.04), anchor: "north-west", lab(size: 8pt)[終わり])
})

#solution([1], level: "sogo", title: [窒素を液体にする装置を設計する], aim: [1つの装置を、相図、エンタルピーの収支、エントロピーの収支の3つの見方で通して調べ、いちばんよい使い方と、むだの出どころまで見きわめること。], fuda: "33", back: [第6節の相図と臨界点、第2節のエンタルピー、第3・4節のマクスウェルの関係式と応答係数、第7節の潜熱、第8節のジュール-トムソン効果、第5節の平衡の条件の導き方（熱源と合わせたエントロピー）])[
  #plan[
    流れ続ける装置では、窒素が運びこみ、運び出すエネルギーを、エンタルピー $h$ で数えます。押しこむ仕事と押し出す仕事が、はじめから $h$ に入っているからです。装置の状態が変わらないので、入る $h$ と出る $h$ の差が、仕事と熱の出入りになります。

    液体になる割合 $y$ は、圧縮機で $h$ がどれだけ減ったかだけで決まります。必要な仕事の下限は、エントロピーの収支から決まり、実際の仕事との差が、装置の中で増えたエントロピーに対応します。
  ]
  #solve[
    #strong[(1)]　相図は図2のようになります。77 K、$1.0 times 10^5$~Pa では液体と気体が共存するので、終わりの状態は、液体と気体の共存曲線の上の点です。

    気体が途中から液体になり始めるのは、状態が液体と気体の共存曲線をまたぐときです。共存曲線は、臨界点（126 K）で終わっています。300 K は臨界点の温度より高いので、圧力を上げる縦の線は、共存曲線にぶつかりません。濃くなるだけで、液体と気体に分かれることはないのです。液体にするには、まず 126 K より低い温度まで冷やさなければなりません。

    #zu([2], phase(false), [窒素の相図の略図。温度も圧力も、同じ長さが同じ倍率になる目盛りで描いた。])

    #kotae[図2。300 K は臨界点の 126 K より高く、押しても共存曲線をまたがない。]

    #strong[(2)]　#strong[エネルギーの収支]　1 mol の窒素に注目します。装置は同じ状態で動き続けているので、変わるのは窒素と大気だけです。大気が窒素を押しこむ仕事と、できた液体が大気を押しのける仕事は、どちらも圧力 $P_0$ での $P_0 v$ なので、$h = u + P_0 v$ の変化に含まれます。装置に外からする仕事を $W$、大気から入る熱を $Q$ とすると、第一法則は次のとおりです。
    $ Delta h = W + Q $

    #strong[エントロピーの収支]　大気は温度 $T_0$ のまま熱 $Q$ を失うので、大気のエントロピーは $Q \/ T_0$ だけ減ります。窒素と大気を合わせたエントロピーは減らないので
    $ Delta s - Q / T_0 >= 0, quad "つまり" quad Q <= T_0 Delta s $
    です。$W = Delta h - Q$ に入れると、下限が出ます。
    $ W >= Delta h - T_0 Delta s $
    等号は、全体のエントロピーが増えない、可逆な装置のときです。

    #strong[値]　気体を 300 K から 77 K まで冷やし、次に液体にします。どちらも圧力は $P_0$ で、温度の差は $300 - 77 = 223$~K です。
    $ Delta h = -29.1 times 223 - 5.57 times 10^3 = -(6.49 + 5.57) times 10^3 approx -1.21 times 10^4 "J/mol" $
    $ Delta s = -29.1 times 1.36 - (5.57 times 10^3) / 77 = -(39.6 + 72.3) approx -112 "J/(mol·K)" $
    $ Delta h - T_0 Delta s = -1.206 times 10^4 + 300 times 111.9 approx 2.15 times 10^4 "J/mol" $

    #kotae[$Q <= T_0 Delta s$ と $Delta h = W + Q$ から、$W >= Delta h - T_0 Delta s = 2.15 times 10^4$~J/mol。]

    #strong[(3)]　与えられた $h$ の式は、マクスウェルの関係式から出る $(partial h \/ partial P)_T = v - T (partial v \/ partial T)_P$ に、$v$ の近似の式を入れ、圧力で積分したものです。温度を止めると、$h$ は圧力 1 Pa ごとに $b - 2 a \/ (R T)$ ずつ変わります。

    #strong[出る熱と仕事]　300 K では、$R T_0 = 8.314 times 300 = 2494$~J/mol です。
    $ b - (2 a) / (R T_0) = 3.87 times 10^(-5) - 0.274 / 2494 approx -7.12 times 10^(-5) "m³/mol" $
    負なので、押すと $h$ が減ります。圧縮機を通る 1 mol の収支は、圧縮機がする仕事を $w$、出る熱を $q$ とすると、$h(T_0, P_1) - h(T_0, P_0) = w - q$ です。左辺が負なので、$q > w$ です。

    圧縮機では、する仕事よりも#strong[多くの熱]が出ていきます。その差は、窒素が装置の中へもちこむエネルギーの減りです。あとで液体を作るもとになるのは、この差です。

    #strong[定圧熱容量]　$h$ の式を、圧力を止めて $T$ で偏微分します。
    $ ((partial h) / (partial T))_P = c_P + (2 a P) / (R T^2) $
    2つ目の項の分だけ、圧力 $P_1$ の窒素のほうが大きくなります。300 K、$1.0 times 10^7$~Pa では約 3.7 J/(mol·K) で、$P_0$ での値 29.1 J/(mol·K) の1割あまりです。

    #strong[すれちがう管]　$P_1$ の流れが失う熱を、$P_0$ の流れがそのまま受け取ります。$P_1$ の流れは、量も（1 mol と $1 - y$~mol）、1 mol あたりの熱容量も大きいので、温度の変わり方は小さくなります。そのため、300 K の端でそろっていた2つの温度は、冷たい端へ進むほど開いていきます。

    #kotae[300 K で押すと、出る熱のほうが仕事より大きい。その差が $h$ の減り。\ 定圧熱容量は $c_P + 2 a P \/ (R T^2)$ で、圧力 $P_1$ のほうが大きい。2つの流れの温度が大きく違うのは、冷たい端。]

    #strong[(4)]　圧縮機より右側（すれちがう管、弁、液だめ）をまとめて考えます。ここでは、まわりとの熱も仕事もなく、状態も変わらないので、入る $h$ と出る $h$ が等しくなります。入るのは $(T_0, P_1)$ の窒素 1 mol、出るのは液体 $y$ と、$(T_0, P_0)$ の気体 $1 - y$ です。
    $ h(T_0, P_1) = y h_"液" + (1 - y) h(T_0, P_0) $
    右辺を開いて、$y$ の項を左辺に集めます。
    $ y [h(T_0, P_0) - h_"液"] = h(T_0, P_0) - h(T_0, P_1) $
    両辺を角かっこで割ると、示す式になります。

    理想気体の $h$ は、温度だけで決まります。すると $h(T_0, P_0) = h(T_0, P_1)$ で、分子が0になり、$y = 0$ です。弁を通しても温度が変わらないので、いくら回しても、冷え始めることがありません。

    #kotae[圧縮機より右側で、入る $h$ と出る $h$ が等しいことから出る。\ 理想気体では $h$ が圧力によらないので、$y = 0$。]

    #strong[(5)]　分子は、(3) の式で計算します。圧力 $P_0$ の気体は理想気体とみなすので、$P_0$ の分は0とします。
    $ h(T_0, P_0) - h(T_0, P_1) = 7.12 times 10^(-5) times 1.0 times 10^7 approx 7.1 times 10^2 "J/mol" $
    分母は、(2) の $Delta h$ の符号を変えたもので、$1.21 times 10^4$~J/mol です。
    $ y = (7.12 times 10^2) / (1.206 times 10^4) approx 0.059 $

    #strong[入り口を 200 K にする]　(4) の式の $T_0$ を 200 K に替えます。$R T = 1663$~J/mol なので、分子と分母は次のようになります。
    $ (0.274 / 1663 - 3.87 times 10^(-5)) times 1.0 times 10^7 approx 1.26 times 10^3 "J/mol" $
    $ 29.1 times (200 - 77) + 5.57 times 10^3 approx 9.15 times 10^3 "J/mol" $
    $ y = (1.26 times 10^3) / (9.15 times 10^3) approx 0.14 $
    2.3倍になりました。理由は2つあります。

    - 分子が1.8倍になる：温度が低いほど、引き合う効果 $2 a \/ (R T)$ が大きく、押したときの $h$ の減りが大きいから。
    - 分母が0.76倍になる：液体にするまでに取り去るエネルギーが、すでに冷えている分だけ少ないから。

    #kotae[$P_1 = 1.0 times 10^7$~Pa で $y = 7.1 times 10^2 \/ (1.21 times 10^4) approx 0.059$。200 K まで冷やしておくと 0.14。引き合う効果が大きくなることと、取り去るエネルギーが減ることによる。]

    #strong[(6)]　#strong[最大の条件]　$y$ の分母と $h(T_0, P_0)$ は、$P_1$ によりません。$y$ が最大になるのは、$h(T_0, P_1)$ が最小のときで、そこでは $(partial h \/ partial P)_T = 0$ です。

    いっぽう、$h$ を $T$ と $P$ の関数とみて、$h$ を一定に保つと
    $ 0 = ((partial h) / (partial T))_P dif T + ((partial h) / (partial P))_T dif P, quad "つまり" quad ((partial T) / (partial P))_H = -((partial h \/ partial P)_T) / ((partial h \/ partial T)_P) $
    です。分母は 1 mol あたりの定圧熱容量で、正です。だから、$(partial h \/ partial P)_T = 0$ の点では $(partial T \/ partial P)_H = 0$ です。押しても $h$ が減らなくなるところは、弁を通しても温度が変わらなくなるところと同じです。

    #strong[体積を求める]　温度一定では、$P$ は $v$ だけで決まるので、$(partial h \/ partial v)_T = 0$ となる $v$ を探します。
    $ ((partial h) / (partial v))_T = R T_0 ((v - b) - v) / (v - b)^2 + (2 a) / v^2 = -(b R T_0) / (v - b)^2 + (2 a) / v^2 = 0 $
    移項して、平方根をとります（$v > b$）。
    $ ((v - b) / v)^2 = (b R T_0) / (2 a), quad 1 - b / v = sqrt((b R T_0) / (2 a)) = 0.594 $
    $ v = b / (1 - 0.594) = (3.87 times 10^(-5)) / 0.406 approx 9.5 times 10^(-5) "m³/mol" $
    $v$ がこれより大きい（圧力が低い）と $2 a \/ v^2$ の項が勝ち、小さいと $b$ の項が勝ちます。押していくと $h$ は減ってから増えるので、ここで最小です。

    #strong[圧力]　状態方程式に $v = 9.53 times 10^(-5)$~m³/mol と $v - b = 5.66 times 10^(-5)$~m³/mol を入れます。
    $ P_1 = 2494 / (5.66 times 10^(-5)) - 0.137 / (9.53 times 10^(-5))^2 approx (4.41 - 1.51) times 10^7 = 2.9 times 10^7 "Pa" $

    #strong[割合]　圧力 $P_0$ の気体では、$v$ がとても大きいので、$h(T_0, P_0) = c T_0 + R T_0 + "定数"$ です。引き算をします。
    $ h(T_0, P_0) - h(T_0, P_1) = R T_0 (1 - v / (v - b)) + (2 a) / v = (2 a) / v - (b R T_0) / (v - b) $
    $ = 0.274 / (9.53 times 10^(-5)) - (3.87 times 10^(-5) times 2494) / (5.66 times 10^(-5)) approx 2875 - 1705 = 1.17 times 10^3 "J/mol" $
    $ y = (1.17 times 10^3) / (1.206 times 10^4) approx 0.097 $

    圧力を上げるほどよいわけではありません。約 $2.9 times 10^7$~Pa（およそ290気圧）をこえると、押し縮められない体積 $b$ の効果が、引き合う効果に勝って、$y$ は減り始めます。

    #kotae[$y$ が最大のところで $(partial h \/ partial P)_T = 0$、したがって $(partial T \/ partial P)_H = 0$。\ $v = 9.5 times 10^(-5)$~m³/mol、$P_1 = 2.9 times 10^7$~Pa、$y = 0.097$。これより高い圧力では $y$ は減る。]

    #strong[(7)]　$P_1 \/ P_0 = 100$ なので、窒素 1 mol あたりの圧縮の仕事は次のとおりです。
    $ R T_0 ln 100 = 2494 times 2 times 2.303 approx 1.15 times 10^4 "J/mol" $
    1 mol を押し縮めても、液体になるのは 0.059 mol です。液体 1 mol を作るには、$1 \/ 0.059 approx 17$~mol を押し縮めなければなりません。
    $ (1.15 times 10^4) / 0.059 approx 1.9 times 10^5 "J/mol" $
    (2) の下限で割ると、$1.9 times 10^5 \/ (2.15 times 10^4) approx 9$ 倍です。

    #strong[エントロピーの増える場所]　(2) の $W = Delta h - Q$ から、下限をこえる分の仕事は次のように書けます。
    $ W - (Delta h - T_0 Delta s) = T_0 (Delta s - Q / T_0) $
    かっこの中は、窒素と大気を合わせたエントロピーの増加です。液体 1 mol あたり、およそ $(1.9 - 0.2) times 10^5 \/ 300 approx 6 times 10^2$~J/K 増えています。増えるのは、次の2か所です。

    - #strong[弁]：圧力の高い窒素が、外に仕事をせずにふくらみます。仕事を取り出せたはずの圧力の差を使わないので、不可逆です。
    - #strong[すれちがう管]：2つの流れの温度が違うところで、熱が移ります。300 K の端では温度がそろっていますが、冷たい端では、77 K の気体と、それよりずっと温かい高い圧力の窒素（(8) によれば約 150 K）が向かい合います。

    圧縮機は、300 K のまま可逆に押すとして見積もったので、この計算では増えません。実際の圧縮機では、ここでも増えます。

    #kotae[$1.15 times 10^4 \/ 0.059 approx 1.9 times 10^5$~J/mol で、下限の約9倍。\ エントロピーは、弁（仕事をしないふくらみ）と、すれちがう管（温度の違う流れのあいだの熱の移動）で増える。]

    #strong[(8)]　図3に、窒素のたどる道と、$(partial T \/ partial P)_H = 0$ の線を描き加えました。

    #zu([3], phase(true), [窒素がたどる道。赤は圧力の高い側、青は低い側。弁の中は平衡状態ではないので、点線でつないだ。緑の破線より下の範囲では、弁を通すと冷える。])

    圧縮機では縦に $1.0 times 10^7$~Pa まで上がり、すれちがう管では、圧力を保ったまま 150 K まで左へ進みます。圧力が臨界点より高いので、共存曲線をまたがずに冷えます。弁では、共存曲線の上の 77 K、$P_0$ の点へ下がって液体と気体に分かれ、気体は $P_0$ の横線を 300 K までもどります。

    装置の各部分と、この巻の考え方の対応は、次の表のとおりです。
    #table(
      columns: (auto, 1fr, 1.15fr),
      stroke: (x, y) => if y > 0 { (top: 0.4pt + c.line) } else { none },
      inset: (x: 5pt, y: 5pt),
      align: left + horizon,
      table.header(..([部分], [起こること], [この巻の考え方]).map(h => text(size: 9pt, weight: "bold", fill: c.sub, h))),
      ..([圧縮機], [300 K のまま押すと $h$ が減り、仕事より多くの熱が出る], [エンタルピーの圧力変化を、マクスウェルの関係式で状態方程式から求める],
      [すれちがう管], [圧力一定のまま、熱を受け渡す], [圧力一定で出入りする熱は、エンタルピーの変化に等しい],
      [弁], [$h$ が一定のまま、圧力が下がって冷える], [ジュール-トムソン効果。冷えるのは $(partial T \/ partial P)_H > 0$ の範囲],
      [液だめ], [77 K で液体と気体に分かれる], [相平衡（化学ポテンシャルが等しい）と潜熱],
      [全体], [126 K より下まで冷やさないと、液体に分かれない], [相図と臨界点],
      [全体], [仕事に下限がある], [熱源と合わせたエントロピーは減らない]).map(x => text(size: 9pt, x)),
    )

    #kotae[図3と上の表。]
  ]
  #verify(
    unit: [$b - 2 a \/ (R T)$ は、$a \/ (R T)$ が (Pa·m⁶/mol²) ÷ (J/mol) $=$ m³/mol なので、体積の単位です。圧力をかけると J/mol で、$h$ と同じです。$y$ は J/mol どうしの比なので、単位がありません。],
    limit: [$P_1 -> P_0$ とすると $y -> 0$ で、押さなければ液体はできません。(6) で、入り口の温度を逆転温度 $2 a \/ (R b) = 852$~K に近づけると、平方根は1に、$v$ は限りなく大きく、$P_1$ と $y$ は0に近づきます。逆転温度より高い窒素をそのまま入れても、この装置では、どんな圧力でも液体はできません。],
    number: [(5) を、うすい気体の近似をしない (6) の式で計算し直すと、$y = 0.055$ です。近似による違いは1割たらずで、$1.0 times 10^7$~Pa では、近似がまだ使えます。同じ近似を $2.9 times 10^7$~Pa まで使うと $y = 0.17$ となり、0.097 と大きくずれます。(6) で近似しない式を使ったのは、このためです。],
  )
  #pitfall[
    #slip([(2) で、下限を $Delta h$ の大きさの $1.21 times 10^4$~J/mol とする], [$Delta h$ は、窒素から取り去るエネルギーです。熱を 77 K から 300 K の大気へくみ上げるのに要る仕事は、エントロピーで決まります。], [$W = 1.21 times 10^4$~J なら、大気に捨てる熱は $2.41 times 10^4$~J で、大気のエントロピーの増加は約 80 J/K です。窒素の減り 112 J/K より小さく、全体が減ってしまいます。])
    #slip([(4) で、液体にならなかった気体が 77 K のまま出ていくとする], [もどる気体は、入ってくる窒素を冷やしてから、300 K で出ていきます。], [$y$ の分子が $7.1 times 10^2 - 29.1 times 223 approx -5.8 times 10^3$~J/mol となり、$y$ が負になります。もどる気体を冷却に使わなければ、この圧力では液体ができないのです。])
    #slip([(6) で、(3) の近似の式のまま最大を探す], [近似の式では $(partial h \/ partial P)_T$ が圧力によらず、300 K ではいつも負です。], [$y$ が圧力に比例して増え続け、最大が見つかりません。])
  ]
  #further[
    実際の大きな装置では、窒素の一部に、弁の代わりに羽根車を回させ、仕事を取り出しながらふくらませます。(7) で挙げた弁でのむだが減り、逆転温度より高い温度からでも冷やせます。引き合う効果 $a$ と体積 $b$ を分子から求めることは、第37巻第1節「実在気体」で扱います。
  ]
]
