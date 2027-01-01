#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.3 と到達テスト8 は、栓を1回通したときの温度の変化を求める（途中で $h$ の圧力による変わり方も出すので、(3) では $h$ の式を与え、定圧熱容量の違いと、すれちがう管の温度の差を問う）。ここは、もどる気体で冷やす装置全体のエネルギーの収支から液体になる割合を出し、いちばんよい圧力、必要な仕事とその下限まで求める。臨界点の値（第8節の例題）は与える。

// 図1：装置
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let hot = (paint: c.red, thickness: 1.6pt)
  let cold = (paint: c.blue, thickness: 1.6pt)
  // 圧縮機
  rect((0.2, 1.75), (2.0, 2.95), fill: c.gray-l, stroke: st, radius: 0.08)
  content((1.1, 2.35), anchor: "center", lab(size: 8pt)[#set align(center)
    圧縮機\ 300 K])
  arr((1.1, 3.55), (1.1, 3.0), color: c.orange, w: 1.2pt)
  content((1.22, 3.35), anchor: "west", lab(size: 8pt, fill: c.orange)[仕事])
  arr((0.6, 3.0), (0.6, 3.55), color: c.red, w: 1.2pt)
  content((0.48, 3.35), anchor: "east", lab(size: 8pt, fill: c.red)[熱])
  arr((-1.1, 2.35), (0.15, 2.35), color: c.ink, w: 1.4pt)
  content((-0.55, 2.47), anchor: "south", lab(size: 8pt)[1 mol])
  content((-0.55, 2.23), anchor: "north", lab(size: 8pt)[$P_0$])
  // すれちがう管
  rect((3.6, 0.95), (7.2, 2.8), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), radius: 0.08)
  line((2.0, 2.35), (8.6, 2.35), stroke: hot)
  arr((4.9, 2.35), (5.6, 2.35), color: c.red, w: 1.6pt)
  line((9.0, 1.4), (2.6, 1.4), stroke: cold)
  arr((5.6, 1.4), (4.9, 1.4), color: c.blue, w: 1.6pt)
  arr((3.0, 1.4), (1.9, 1.4), color: c.blue, w: 1.6pt)
  for x in (4.2, 6.5) { arr((x, 2.22), (x, 1.53), color: c.orange, w: 1.1pt, s: 0.45) }
  content((4.3, 1.88), anchor: "west", lab(size: 8pt, fill: c.orange)[熱])
  content((5.4, 2.9), anchor: "south", lab(size: 8pt)[壁をへだててすれちがう])
  content((2.8, 2.45), anchor: "south", lab(size: 8pt, fill: c.red)[$P_1$、300 K])
  content((1.8, 1.4), anchor: "east", lab(size: 8pt, fill: c.blue)[$1 - y$（$P_0$、300 K）])
  // 弁
  line((8.6, 2.6), (8.6, 2.1), (9.1, 2.6), (9.1, 2.1), close: true, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  content((8.85, 2.72), anchor: "south", lab(size: 8pt)[弁])
  line((9.1, 2.35), (9.75, 2.35), stroke: cold)
  arr((9.75, 2.35), (9.75, 1.75), color: c.blue, w: 1.6pt)
  // 液だめ
  rect((9.0, 0.1), (10.5, 1.7), fill: white, stroke: st, radius: 0.08)
  rect((9.04, 0.14), (10.46, 0.75), fill: c.blue-l, stroke: none)
  line((9.0, 0.75), (10.5, 0.75), stroke: (paint: c.blue, thickness: 0.8pt))
  content((9.75, 0.45), anchor: "center", lab(size: 8pt)[液体])
  content((9.75, 1.22), anchor: "center", lab(size: 8pt)[気体])
  content((8.88, 0.45), anchor: "east", lab(size: 8pt, fill: c.blue)[$P_0$、77 K])
  arr((10.5, 0.45), (11.2, 0.45), color: c.blue, w: 1.6pt)
  content((10.85, 0.57), anchor: "south", lab(size: 8pt, fill: c.blue)[$y$])
})

#problem([1], level: "sogo", title: [窒素を液体にする装置を設計する], fuda: "33", secs: "33-1, 33-2, 33-3, 33-4, 33-5, 33-6, 33-7, 33-8", time: [120分], types: ([長い計算], [作図], [見積もり]))[
  $T_0 = 300$~K、$P_0 = 1.0 times 10^5$~Pa の窒素から、同じ圧力の 77 K の液体を作ります。

  #strong[装置（図1）]　圧縮機が、300 K、$P_0$ の窒素を吸いこみ、300 K に保ちながら圧力 $P_1$ まで押し縮めて送り出します（出る熱は大気に捨てます）。窒素は、もどってくる冷たい窒素と壁をへだててすれちがいながら冷え、弁（細いすき間）を通って、圧力 $P_0$ にふくらみます。物質量の割合 $y$ が 77 K の液体になって取り出され、残りの $1 - y$ は 77 K の気体のままもどり、すれちがう窒素から熱を受け取って、300 K、$P_0$ で出ていきます。圧縮機のほかでは、まわりと熱も仕事もやりとりしません。装置は、変わらない状態で動き続けます。

  #zu([1], fig1, [窒素を液体にする装置。赤は圧力 $P_1$、青は圧力 $P_0$ の窒素。])

  #strong[値]　ファン・デル・ワールスの定数 $a = 0.137$~Pa·m⁶/mol²、$b = 3.87 times 10^(-5)$~m³/mol。うすい気体の 1 mol あたりの定圧熱容量 $c_P = 29.1$~J/(mol·K)（一定）。77 K、$P_0$ では液体と気体が共存し、蒸発熱は $L = 5.57 times 10^3$~J/mol。臨界点は 126 K、$3.4 times 10^6$~Pa、三重点は 63 K、$1.25 times 10^4$~Pa。圧力 $P_0$ の気体は、理想気体とみなします。1 mol あたりのエンタルピーを $h$、エントロピーを $s$、体積を $v$ と書きます。$R = 8.314$~J/(mol·K)、$ln(300 \/ 77) = 1.36$、$ln 10 = 2.303$ です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　横軸に温度、縦軸に圧力をとって相図の略図を描き、はじめの状態、終わりの状態、臨界点、三重点を書き入れなさい（目盛りは正確でなくてかまいません）。300 K では、どんなに押しても、途中から液体になり始める変化が起きない理由を説明しなさい。],
    [(2)　熱をやりとりする相手が 300 K の大気だけなら、どんな装置でも、1 mol の窒素を液体にするのに要る仕事は $Delta h - T_0 Delta s$ より小さくできないことを、エントロピー増大則から示しなさい（$Delta h$、$Delta s$ は、窒素のエンタルピーとエントロピーの変化）。また、この下限が $2.15 times 10^4$~J/mol となることを確かめなさい。],
    [(3)　うすい気体では、$v approx R T \/ P + b - a \/ (R T)$ から、次の式が出ます（使ってよい）。
      $ h(T, P) = c_P T + (b - (2 a) / (R T)) P + "定数" $
      300 K では、押すほど $h$ が減ります。圧縮機で出る熱と仕事は、どちらが大きいですか。また、$P_1$ と $P_0$ での定圧熱容量を比べ、すれちがう管のどちらの端で、2つの流れの温度が大きく違うかを答えなさい。],
    [(4)　液体窒素の 1 mol あたりのエンタルピーを $h_"液"$ とします。次の式を示しなさい。
      $ y = (h(T_0, P_0) - h(T_0, P_1)) / (h(T_0, P_0) - h_"液") $
      また、窒素がどんな圧力でも理想気体だったら、この装置で液体は作れない理由を説明しなさい。],
    [(5)　$P_1 = 1.0 times 10^7$~Pa のとき、$y$ が約 0.059 となることを示しなさい。次に、別の冷凍機で $P_1$ の窒素を 200 K まで冷やしてから、すれちがう管に入れると（出ていく気体も 200 K とします）、$y$ はいくらですか。大きくなる理由も2つ挙げなさい。],
    [(6)　$P_1$ を高くするほど、$y$ は大きくなるでしょうか。$y$ が最大になる $P_1$ では、状態 $(T_0, P_1)$ での $(partial T \/ partial P)_H$ が0であることを示しなさい。また、うすい気体の近似をしない式 $h = c T + R T v \/ (v - b) - 2 a \/ v + "定数"$（$c = c_P - R$）を使って、そのときの $v$、$P_1$、$y$ を求めなさい。$sqrt(b R T_0 \/ (2 a)) = 0.594$ を使ってかまいません。],
    [(7)　圧縮機の仕事を、押し縮める窒素 1 mol ごとに $R T_0 ln(P_1 \/ P_0)$ と見積もります。$P_1 = 1.0 times 10^7$~Pa、入り口が 300 K の装置で液体 1 mol を作るには、(2) の下限の約9倍の仕事が要ることを示しなさい。エントロピーは装置のどこで増えますか。],
    [(8)　(1) の相図に、$P_1 = 1.0 times 10^7$~Pa の装置で窒素がたどる道（弁の直前の温度は、およそ 150 K）と、$(partial T \/ partial P)_H = 0$ となる点を結んだ線の略図を描き加えなさい。この線は、低い圧力では 852 K に近づき、378 K でいちばん高く（$3.05 times 10^7$~Pa）、300 K では $2.9 times 10^7$~Pa で、低い温度では下がって液体の領域に入ります。最後に、装置の各部分が、この巻のどの考え方で動いているかを、表にまとめなさい。],
  )
]
