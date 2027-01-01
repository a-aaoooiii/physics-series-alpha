#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：P-V 図。V は V_A を1、P は P0 を1。V_B = 1.5^(-2.5)、V_C = 0.8 V_B、V_D = 0.8
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.2
  let sy = 0.85
  let pB = calc.pow(1.5, 3.5)
  let vB = calc.pow(1.5, -2.5)
  let vC = 0.8 * vB
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let ab = range(0, 61).map(i => { let v = vB + (1 - vB) * i / 60; (v * sx, calc.pow(v, -1.4) * sy) })
  let cd = range(0, 61).map(i => { let v = 0.8 + (vC - 0.8) * i / 60; (v * sx, pB * calc.pow(v / vC, -1.4) * sy) })
  line(..ab, ..cd, close: true, fill: c.gray-l, stroke: none)
  line((-0.15, 0), (1.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 4.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.2 * sx + 0.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$V$])
  content((0, 4.75 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$P$])
  line((0, sy), (0.8 * sx, sy), stroke: dot)
  line((0, pB * sy), (vC * sx, pB * sy), stroke: dot)
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$P_0$])
  content((-0.1, pB * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$4.13 P_0$])
  line(..ab, stroke: (paint: c.ink, thickness: 1.3pt))
  line(..cd, stroke: (paint: c.ink, thickness: 1.3pt))
  line((vB * sx, pB * sy), (vC * sx, pB * sy), stroke: (paint: c.red, thickness: 1.6pt))
  line((0.8 * sx, sy), (sx, sy), stroke: (paint: c.blue, thickness: 1.6pt))
  // 向きの矢印
  arr(ab.at(26), ab.at(22), color: c.ink, w: 1.3pt, s: 0.6)
  arr(cd.at(30), cd.at(26), color: c.ink, w: 1.3pt, s: 0.6)
  arr((vB * sx - 0.1, pB * sy), (vC * sx + 0.12, pB * sy), color: c.red, w: 1.6pt, s: 0.55)
  arr((0.8 * sx + 0.4, sy), (0.8 * sx + 0.82, sy), color: c.blue, w: 1.6pt, s: 0.6)
  for (v, p, t, dx, dy, an) in (
    (1, 1, [A　250 K], 0.1, -0.02, "west"),
    (vB, pB, [B　375 K], 0.1, 0.06, "south-west"),
    (vC, pB, [C　300 K], -0.02, 0.1, "south-east"),
    (0.8, 1, [D　200 K], 0, -0.12, "north"),
  ) {
    circle((v * sx, p * sy), radius: 0.06, fill: c.ink, stroke: none)
    content((v * sx + dx, p * sy + dy), anchor: an, lab(size: 8.5pt, t))
  }
  content((0.62 * sx, 2.5 * sy), anchor: "west", lab(size: 8pt)[断熱で押し縮める])
  content((0.44 * sx, 1.5 * sy), anchor: "east", lab(size: 8pt)[断熱でふくらむ])
})

// 図2：(a) 1周の熱 250 − 300/t（C_P を単位）、(b) 1/(t − 1)
#let ax2(x1, ymax, sx, sy, xt, yt, yl) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.12, 0), (x1 + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, ymax * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 + 0.31, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((-0.3, ymax * sy + 0.41), anchor: "south-west", lab(size: 8pt, fill: c.sub, yl))
  for (k, tx) in xt {
    line(((k - 1.1) * sx, -0.06), ((k - 1.1) * sx, 0.06), stroke: st)
    content(((k - 1.1) * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in yt {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
}
#let fig2 = {
  let sx = 4.0
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let one(f, ymax, sy, yt, yl, col, name) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    ax2(0.9 * sx, ymax, sx, sy, ((1.2, [$1.2$]), (1.5, [$1.5$]), (2, [$2$])), yt, yl)
    for t in (1.2, 1.5, 2.0) {
      line(((t - 1.1) * sx, 0), ((t - 1.1) * sx, f(t) * sy), stroke: dot)
      line((0, f(t) * sy), ((t - 1.1) * sx, f(t) * sy), stroke: dot)
    }
    curve(t => ((t - 1.1) * sx, f(t) * sy), 1.2, 2.0, n: 80, stroke: (paint: col, thickness: 1.4pt))
    circle(((1.2 - 1.1) * sx, f(1.2) * sy), radius: 0.07, fill: white, stroke: (paint: col, thickness: 1.1pt))
    circle(((1.5 - 1.1) * sx, f(1.5) * sy), radius: 0.06, fill: col, stroke: none)
    content((0.45 * sx, -0.62), anchor: "north", lab(size: 8pt, name))
  })
  grid(columns: (auto, auto), column-gutter: 24pt, align: bottom,
    one(t => 250 - 300 / t, 100, 0.025, ((50, [$50$]), (100, [$100$])), [1周に取り出す熱（$C_P$ を単位に）], c.blue, [(a)]),
    one(t => 1 / (t - 1), 5, 0.5, ((1, [$1.0$]), (2, [$2.0$]), (5, [$5.0$])), [仕事 1 J あたりの熱（J）], c.orange, [(b)]),
  )
}

// 図3：T-S 図。横は S/C_P（0 〜 ln 1.25 = 0.2231）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 19
  let sy = 0.0205
  let Y(T) = (T - 160) * sy
  let s1 = calc.ln(1.25)
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let x0 = 0.9
  let X(s) = x0 + s * sx
  let up = range(0, 41).map(i => { let s = s1 * i / 40; (X(s), Y(300 * calc.exp(s))) })
  let lo = range(0, 41).map(i => { let s = s1 * i / 40; (X(s), Y(200 * calc.exp(s))) })
  line(..up, (X(s1), Y(300)), (X(0), Y(300)), close: true, fill: c.orange-l, stroke: none)
  line(..lo, (X(0), Y(250)), close: true, fill: c.orange-l, stroke: none)
  rect((X(0), Y(250)), (X(s1), Y(300)), fill: c.green-l, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  line((-0.12, 0), (X(s1) + 1.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, Y(400)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(s1) + 1.76, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$S$])
  content((0, Y(400) + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$T$（K）])
  for T in (200, 250, 300, 375) {
    line((-0.06, Y(T)), (0.06, Y(T)), stroke: st)
    content((-0.12, Y(T)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#T$])
  }
  for T in (200, 250, 300) { line((0, Y(T)), (X(0), Y(T)), stroke: dot) }
  line((0, Y(375)), (X(s1), Y(375)), stroke: dot)
  for s in (0, s1) {
    line((X(s), 0), (X(s), Y(if s == 0 { 200 } else { 250 })), stroke: dot)
  }
  line((X(0), 0.24), (X(s1), 0.24), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((X(s1 / 2), 0.28), anchor: "south", lab(size: 8pt, fill: c.sub)[$C_P ln 1.25$])
  line(..up, stroke: (paint: c.red, thickness: 1.5pt))
  line(..lo, stroke: (paint: c.blue, thickness: 1.5pt))
  line((X(0), Y(300)), (X(0), Y(200)), stroke: (paint: c.ink, thickness: 1.3pt))
  line((X(s1), Y(250)), (X(s1), Y(375)), stroke: (paint: c.ink, thickness: 1.3pt))
  arr(up.at(22), up.at(17), color: c.red, w: 1.5pt, s: 0.6)
  arr(lo.at(20), lo.at(25), color: c.blue, w: 1.5pt, s: 0.6)
  arr((X(0), Y(285)), (X(0), Y(262)), color: c.ink, w: 1.3pt, s: 0.6)
  arr((X(s1), Y(265)), (X(s1), Y(288)), color: c.ink, w: 1.3pt, s: 0.6)
  for (s, T, t, dx, dy, an) in ((s1, 250, [A], 0.1, -0.02, "north-west"), (s1, 375, [B], 0.1, 0, "west"), (0, 300, [C], -0.08, 0.06, "south-east"), (0, 200, [D], 0.06, -0.08, "north-west")) {
    circle((X(s), Y(T)), radius: 0.06, fill: c.ink, stroke: none)
    content((X(s) + dx, Y(T) + dy), anchor: an, lab(size: 8.5pt, t))
  }
  content((X(s1 / 2), Y(275)), anchor: "center", lab(size: 8pt, fill: c.green)[逆に回したカルノーサイクル])
  content((X(0.004), Y(361)), anchor: "west", lab(size: 8pt, fill: c.red)[部屋より熱い空気])
  content((X(0.062), Y(202)), anchor: "west", lab(size: 8pt, fill: c.blue)[冷凍庫より冷たい空気])
})

// 図4：すれちがう2つの空気
#let fig4 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.7pt)
  rect((0, 0.85), (6.4, 1.5), fill: c.red-l, stroke: st)
  rect((0, 0), (6.4, 0.65), fill: c.blue-l, stroke: st)
  rect((0, 0.65), (6.4, 0.85), fill: luma(200), stroke: st)
  arr((0.5, 1.175), (5.9, 1.175), color: c.red, w: 1.3pt)
  arr((5.9, 0.325), (0.5, 0.325), color: c.blue, w: 1.3pt)
  for x in (1.5, 3.2, 4.9) { arr((x, 1.02), (x, 0.48), color: c.orange, w: 1.1pt, s: 0.45) }
  content((-0.12, 1.175), anchor: "east", lab(size: 8pt, fill: c.red)[部屋から　300 K])
  content((6.52, 1.175), anchor: "west", lab(size: 8pt, fill: c.red)[250 K　ふくらませる])
  content((-0.12, 0.325), anchor: "east", lab(size: 8pt, fill: c.blue)[押し縮める　300 K])
  content((6.52, 0.325), anchor: "west", lab(size: 8pt, fill: c.blue)[250 K　冷凍庫から])
  content((3.2, 1.6), anchor: "south", lab(size: 8pt)[圧力の高い空気])
  content((3.2, -0.1), anchor: "north", lab(size: 8pt)[圧力 $P_0$ の空気])
})

#solution([1], level: "sogo", title: [空気だけで冷やす冷凍庫], aim: [1つの機械を、第一法則（熱と仕事の収支）、第二法則（越えられない上限）、エントロピー（むだの生まれる場所）の3つの見方で通して調べ、改良の工夫まで結びつけること。], fuda: "32", back: [第4節の断熱過程と定圧熱容量、第5・6節の逆に回したサイクルとトムソンの原理、第7節のカルノーの定理の組み立て、第8・9節のエントロピー、第10節の基本関係式])[
  #plan[
    熱が出入りするのは、圧力が一定の2つの過程だけです。そこでは、熱は $C_P times$（温度の変化）です。1周で空気は元に戻るので、仕事は2つの熱の差で求まります。

    最少の仕事は、機械のしくみによらず、第二法則で決まります。この機械がそれより多く使う分は、空気が、温度の違う相手と触れるところで生まれるエントロピーに対応します。(8) の工夫は、温度の違いをこえる熱の移動を、機械の中の、温度の近い空気どうしのやりとりに置きかえます。
  ]
  #solve[
    #strong[(1)]　A→B で、絶対温度は $t = 1.5$ 倍になるので、B は $250 times 1.5 = 375$~K です。圧力は、準静的な断熱過程で $P V^gamma$ が一定なことから求めます。$V = n R T \/ P$ を入れると、$P^(1 - gamma) T^gamma$ が一定です。圧力について解くと、$P$ は $T^(gamma \/ (gamma - 1))$ に比例します。$gamma = 7 \/ 5$ なので、指数は $(7 \/ 5) \/ (2 \/ 5) = 7 \/ 2$ です。
    $ P_"B" / P_0 = 1.5^(7 \/ 2) = 1.5^3 times sqrt(1.5) = 3.375 times 1.225 approx 4.13 $

    C→D では、圧力が、A→B の逆に $1 \/ 4.13$ 倍になります。同じ関係から、絶対温度は $1 \/ 1.5$ 倍です。C は 300 K なので、D は $300 \/ 1.5 = 200$~K です。

    #strong[$t$ が 1.2 より大きい理由]　$t$ のままなら、D の温度は $300 \/ t$ です。冷凍庫に触れたとき、熱が冷凍庫から空気へ移るのは、空気のほうが冷たいときだけです。$300 \/ t < 250$ から、$t > 1.2$ です。

    ちょうど $t = 1.2$ では、D は 250 K で、冷凍庫とはじめから熱平衡にあり、熱は移りません。$t < 1.2$ では、空気のほうが温かく、熱は空気から冷凍庫へ移って、冷凍庫を温めてしまいます。

    #kotae[B は 375 K、D は 200 K、$P_"B" = 4.13 P_0$。D の温度 $300 \/ t$ が 250 K より低くないと、冷凍庫から空気へ熱が移らないので、$t > 1.2$ が要る。]

    #strong[(2)]　図を描くために、体積を求めます。断熱過程では $T V^(gamma - 1)$ が一定です。$gamma - 1 = 2 \/ 5$ なので、$V$ は $T^(-5 \/ 2)$ に比例します。圧力が一定の過程では、$V$ は $T$ に比例します。
    $ V_"B" = V_"A" / 1.5^(5 \/ 2) approx 0.36 V_"A", quad V_"C" = 300 / 375 V_"B" approx 0.29 V_"A", quad V_"D" = 200 / 250 V_"A" = 0.80 V_"A" $
    図1が、その $P$-$V$ 図です。1周は反時計回りなので、囲まれた面積は、外から空気にする正味の仕事です。

    #zu([1], fig1, [$t = 1.5$ の1周。赤は部屋に熱を捨てる過程、青は冷凍庫から熱を受け取る過程。2本の黒い線は断熱の過程。])

    熱が出入りするのは、圧力が一定の2つの過程だけです。
    - D→A：冷凍庫から受け取る熱は $C_P (250 - 200) = 50 C_P = 50 times 29.1 "J" approx 1.5 times 10^3 "J"$ です。
    - B→C：部屋へ捨てる熱は $C_P (375 - 300) = 75 C_P$ です。

    1周で空気は元の状態に戻り、内部エネルギーは変わりません。第一法則から、外からする正味の仕事と、受け取る熱の和が、捨てる熱に等しくなります。
    $ W = 75 C_P - 50 C_P = 25 C_P = 25 times 29.1 "J" approx 7.3 times 10^2 "J" $

    #kotae[図1。冷凍庫から $50 C_P = 1.5 times 10^3$~J を受け取り、部屋へ $75 C_P$ を捨てる。仕事はその差の $25 C_P = 7.3 times 10^2$~J。]

    #strong[(3)]　$t$ のままで、冷凍庫から受け取る熱を $Q_"L"$、部屋へ捨てる熱を $Q_"H"$ と書きます。
    $ Q_"L" = C_P (250 - 300 / t), quad Q_"H" = C_P (250 t - 300) = t C_P (250 - 300 / t) = t Q_"L" $
    捨てる熱は、いつも受け取る熱の $t$ 倍です。だから、仕事は
    $ W = Q_"H" - Q_"L" = (t - 1) Q_"L", quad "つまり" quad Q_"L" / W = 1 / (t - 1) $
    です。$t = 1.5$ では、仕事 1 J あたり 2.0 J です。

    #kotae[捨てる熱は受け取る熱の $t$ 倍なので、$Q_"L" \/ W = 1 \/ (t - 1)$。]

    #strong[(4)]　ある機械 X が、仕事 $W$ で、冷凍庫から熱 $Q$ を取り出し、部屋へ $Q + W$ を捨てるとします。これと、部屋と冷凍庫のあいだではたらく、可逆な熱機関 R を組み合わせます。

    R の大きさは、冷凍庫へ捨てる熱がちょうど $Q$ になるように選びます。可逆な熱機関では、熱の比が絶対温度の比に等しいので、R が部屋から受け取る熱は $Q times 300 \/ 250 = 1.2 Q$、する仕事は $1.2 Q - Q = 0.2 Q$ です。X と R を1サイクルずつ動かすと、全体は次のようになります。
    - 冷凍庫：X に $Q$ を渡し、R から $Q$ を受け取るので、変わらない。
    - 部屋：R に $1.2 Q$ を渡し、X から $Q + W$ を受け取るので、$0.2 Q - W$ の熱を失う。
    - 外にする仕事：R の $0.2 Q$ から、X に使う $W$ を引いて、$0.2 Q - W$。

    もし $W < 0.2 Q$ なら、部屋という1つの熱源から受け取った熱 $0.2 Q - W$ が、すべて仕事に変わり、ほかに何の変化も残りません。これは、トムソンの原理に反します。したがって、どんな機械でも $W >= 0.2 Q$、つまり $Q \/ W <= 5.0$ です。

    $t = 1.5$ のこの機械が取り出す熱は $50 C_P$ なので、最少の仕事は、その 0.2 倍の $10 C_P$ です。実際には $25 C_P$ を使っているので、2.5倍です。

    #kotae[仕事が $0.2 Q$ より少なければ、可逆な熱機関と組み合わせて、部屋1つの熱をすべて仕事に変えられてしまう。だから $Q \/ W <= 5.0$。この機械は、最少の仕事の 2.5倍を使う。]

    #strong[(5)]　空気は1周で元の状態に戻るので、空気のエントロピーは変わりません。部屋は 300 K で $75 C_P$ を受け取り、冷凍庫は 250 K で $50 C_P$ を失います。
    $ Delta S = (75 C_P) / 300 - (50 C_P) / 250 = 0.250 C_P - 0.200 C_P = 0.050 C_P approx 1.5 "J/K" $

    #strong[どこで生まれたか]　場所ごとに、空気の分も入れて数えます。圧力が一定の準静的な過程で、空気に入る熱は $C_P dif T$ なので、空気のエントロピーの変化は $integral C_P dif T \/ T$ です。
    $ "部屋と触れるところ" quad & (75 C_P) / 300 + C_P ln 300 / 375 = 0.250 C_P - 0.223 C_P = 0.027 C_P \
      "冷凍庫と触れるところ" quad & -(50 C_P) / 250 + C_P ln 250 / 200 = -0.200 C_P + 0.223 C_P = 0.023 C_P $
    2つの温度の比 $375 \/ 300$ と $250 \/ 200$ がどちらも 1.25 なので、空気の分は打ち消し合い、合計は $0.050 C_P$ です。断熱の2つの過程は、準静的で可逆なので、エントロピーは生まれません。むだは、空気が、温度の違う相手と触れる2か所だけで生まれています。

    #strong[300 K をかける]　$300 times 0.050 C_P = 15 C_P$ です。(4) から、最少の仕事は $10 C_P$ なので、これは、よけいに使った仕事 $25 C_P - 10 C_P = 15 C_P$ に、ちょうど等しくなっています。よけいな仕事は、最後にすべて、300 K の部屋に熱として捨てられるからです。

    #kotae[合計 $0.050 C_P = 1.5$~J/K。部屋と触れるところで $0.027 C_P$、冷凍庫と触れるところで $0.023 C_P$。300 K をかけると $15 C_P$ で、最少の仕事よりよけいに使った仕事に等しい。]

    #strong[(6)]　(3) の2つの式から、グラフは図2のようになります。$t$ が 1.2 に近づくと、仕事 1 J あたりの熱は、上限の 5.0 J に近づきます。けれども、1周に取り出す熱 $C_P (250 - 300 \/ t)$ は、0に近づきます。

    #zu([2], fig2, [(a) 1周に取り出す熱。(b) 仕事 1 J あたりに取り出せる熱。塗った丸は $t = 1.5$、白い丸は $t = 1.2$（この端は、範囲に入らない）。])

    理由は、温度の差にあります。(5) で見たとおり、むだは、空気と相手の温度が違うところで生まれます。むだをなくすには、D の温度 $300 \/ t$ を 250 K に、B の温度 $250 t$ を 300 K に近づけなければなりません。

    ところが、この機械で空気が冷凍庫から運び出せる熱は、$C_P times$（D から A までの温度の上がり）です。温度の差をなくすと、運べる熱もなくなります。1周にかかる時間が同じなら、速く冷やすには、1周にたくさんの熱を運ばなければなりません。それには、空気を冷凍庫よりずっと冷たくするしかなく、その分だけむだが増えます。

    #kotae[図2。むだをなくすには温度の差をなくす必要があるが、空気が1周に運ぶ熱は、その温度の差に比例するので、同時に0になる。]

    #strong[(7)]　基本関係式 $dif U = T dif S - P dif V$ を、$T dif S = upright(d) U + P dif V$ と書き直します。理想気体 1 mol では $dif U = C_V dif T$ で、圧力が一定なら、$P V = R T$ から $P dif V = R dif T$ です。
    $ T dif S = (C_V + R) dif T = C_P dif T, quad "つまり" quad dif S = C_P (dif T) / T $
    積分すると $S = C_P ln T + "定数"$ なので、$T$ は $ee^(S \/ C_P)$ に比例します。

    #strong[図]　断熱で準静的な過程では $S$ が変わらないので、A→B と C→D は縦の線です。C と D の $S$ を0とおきます。A と B の $S$ は、$C_P ln(250 \/ 200) = C_P ln 1.25$ です。2つの圧力一定の過程は、次の曲線です（図3）。
    $ "B→C" quad T = 300 ee^(S \/ C_P), quad quad "D→A" quad T = 200 ee^(S \/ C_P) $

    #zu([3], fig3, [横軸 $S$、縦軸 $T$ に描いた1周。緑の破線は、同じ $S$ の幅で、250 K と 300 K のあいだを逆に回したカルノーサイクル。橙の部分が、そこからはみ出した分。縦軸は0から始まっていない。])

    #strong[面積]　準静的な過程で出入りする熱は $integral T dif S$ で、線の下の面積です。上の線の下が部屋へ捨てる熱、下の線の下が冷凍庫から受け取る熱なので、あいだの面積が仕事です。
    $ integral_0^(C_P ln 1.25) (300 - 200) ee^(S \/ C_P) dif S = 100 C_P [ee^(S \/ C_P)]_0^(C_P ln 1.25) = 100 C_P (1.25 - 1) = 25 C_P $

    #strong[カルノーサイクルとの違い]　逆に回したカルノーサイクルは、250 K と 300 K のあいだの長方形です。同じ $S$ の幅なら、面積は $50 times 0.223 C_P approx 11 C_P$ です。この機械の図は、上は 300 K をこえて 375 K まで、下は 250 K を下回って 200 K まで、はみ出しています。

    上のはみ出しは部屋より熱い空気、下のはみ出しは冷凍庫より冷たい空気です。どちらも、温度の差をつけて熱を移すために、よけいに要る仕事です。はみ出した分は約 $14 C_P$ で、(5) の $15 C_P$ より少し小さくなっています。同じ幅の長方形は、冷凍庫から $250 times 0.223 C_P approx 56 C_P$ と、少し多くの熱を取り出すからです。

    #kotae[圧力が一定なら $dif S = C_P dif T \/ T$ なので、$T$ は $ee^(S \/ C_P)$ に比例する。1周は図3のとおりで、面積は $25 C_P$。\ 長方形ではなく、部屋より熱い側と、冷凍庫より冷たい側にはみ出している。はみ出した分が、よけいな仕事。]

    #strong[(8)]　#strong[可逆に近づけられる理由]　すれちがう2つの空気は、同じ物質量で、圧力もそれぞれ一定なので、熱容量はどちらも $C_P$ です。向かい合わせに流すと、圧力の高い空気が 300 K から 250 K へ冷えるあいだに、圧力 $P_0$ の空気は 250 K から 300 K へ温まります（図4）。

    一方が 1 K 冷えると、もう一方はちょうど 1 K 温まります。そのため、管のどの場所でも、壁の両側の温度の差は同じで、その差を、いくらでも小さくできます。温度の差がほとんどないところを熱が移るので、エントロピーはほとんど生まれません。

    #zu([4], fig4, [壁をへだてて、向かい合わせにすれちがう2つの空気。どの場所でも、壁の両側の温度をほとんど等しくできる。])

    #strong[熱と仕事]　やりとりは、機械の中で閉じています。熱源との出入りは、次の2つだけです。
    - 部屋：300 K の空気を押し縮めると $300 t$ になり、部屋で 300 K に戻ります。捨てる熱は $Q_"H" = 300 C_P (t - 1)$ です。
    - 冷凍庫：250 K の空気をふくらませると $250 \/ t$ になり、冷凍庫で 250 K に戻ります。受け取る熱は $Q_"L" = 250 C_P (1 - 1 \/ t) = 250 C_P (t - 1) \/ t$ です。

    仕事は2つの差です。$C_P (t - 1)$ でくくり、比をとります。
    $ W = C_P (t - 1) (300 - 250 / t), quad Q_"L" / W = (250 \/ t) / (300 - 250 \/ t) = 250 / (300 t - 250) $

    #strong[比べる]　$t = 1.25$ を入れます。
    $ Q_"L" = 250 C_P times 0.25 / 1.25 = 50 C_P, quad Q_"H" = 300 C_P times 0.25 = 75 C_P, quad W = 25 C_P $
    仕事 1 J あたりの熱は 2.0 J です。熱も仕事も、はじめの機械の $t = 1.5$ のときと同じです。違うのは、圧力の比です。
    $ 1.25^(7 \/ 2) = 1.25^3 times sqrt(1.25) approx 1.953 times 1.118 approx 2.18 $
    はじめの機械では 4.13 倍まで上げていた圧力を、2.18 倍まで上げるだけで済みます。

    しかも、はじめの機械と違って、$t$ を 1.2 より小さくしても冷やせます。$t$ を1に近づけると、仕事 1 J あたりの熱は 5.0 J に近づきます。

    #kotae[2つの空気は熱容量が等しいので、どの場所でも温度の差をごく小さくでき、可逆に近づけられる。$Q_"L" \/ W = 250 \/ (300 t - 250)$。\ $t = 1.25$ では、熱 $50 C_P$、仕事 $25 C_P$ で、はじめの機械（$t = 1.5$）と同じ。圧力の比は 4.13 から 2.18 に下がる。]
  ]
  #verify(
    unit: [$50 C_P$ は K·(J/K) $=$ J です。$0.050 C_P$ は、温度どうしの比に $C_P$ をかけたもので、J/K です。$Q_"L" \/ W$ は J どうしの比で、単位はありません。],
    limit: [(3) の $1 \/ (t - 1)$ は、$t -> 1.2$ で 5.0 になります。(8) の $250 \/ (300 t - 250)$ は、$t -> 1$ で 5.0 になります。どちらも (4) の上限に近づき、こえません。],
    number: [(2) の仕事を、$P$-$V$ 図から直接足します。1 mol の $C_V$ を使うと、断熱の2つで $C_V (375 - 250) - C_V (300 - 200) = 25 C_V$ です。圧力が一定の2つは、$P$ と体積の変化の積が $R$ と温度の変化の積なので、$R (375 - 300) - R (250 - 200) = 25 R$ です。合わせて $25 (C_V + R) = 25 C_P$ になります。],
  )
  #pitfall[
    #slip([(1) で、圧力は $T^gamma$ に比例するとして、圧力の比を $1.5^1.4 approx 1.76$ とする], [一定なのは $P^(1 - gamma) T^gamma$ で、指数は $gamma \/ (gamma - 1) = 3.5$ です。], [このとき B の体積は、$P V = R T$ から $(1.5 \/ 1.76) V_"A" approx 0.85 V_"A"$ です。$P V^gamma$ が A の約 1.4倍になり、一定になりません。])
    #slip([(4) の上限を、$300 \/ (300 - 250) = 6.0$ とする], [これは、仕事 1 J あたりに部屋へ#emph[捨てる]熱です。取り出す熱は、仕事の分だけ少なくなります。], [取り出す熱が 6.0 J なら、部屋へ 7.0 J を捨てます。可逆な熱機関と組み合わせると、トムソンの原理が破れます。])
    #slip([(5) で、エントロピーの増加に、冷凍庫の 250 K をかける], [よけいな仕事が最後に捨てられる相手は、部屋です。], [$12.5 C_P$ となり、(4) の $25 C_P - 10 C_P = 15 C_P$ と合いません。])
  ]
  #further[
    飛行機の客室の冷房には、このように空気だけを動かす機械が使われています。家の冷蔵庫では、空気のかわりに、液体になったり気体になったりする物質を回します。温度を変えずにたくさんの熱を受け取れるので、温度の差によるむだを減らせます。そのもとになる性質は、第33巻第7節「クラウジウス-クラペイロンの式」で扱います。
  ]
]
