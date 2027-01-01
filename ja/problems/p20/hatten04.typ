#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": wire, resistor, inductor, capacitor, acsource
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト7 は、抵抗も電源もない、同じ2つの回路の自由な振動。第7節の例題・確認問題7.3 は、1つの RLC回路。ここは、電源のある回路から、離れた回路の抵抗へどれだけの割合が渡るかを求め、最大にする条件を出す。
// 目次案からの変更：(3) の「k ≤ 1 の理由」は、第6節 ステップ6 と確認問題6.4 そのものなのでやめ、かわりに「受ける側を取り去ると、送る側の発熱が何倍になるか」を入れた。目次案の U は、エネルギーの U と重なるので u と書く。

// 図1：送る側（左）と受ける側（右）の回路。電流はどちらもコイルを下向きに流れるときを正とし、2つのコイルの巻き方は同じ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ar(p, q) = line(p, q, stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  // 送る側
  acsource((0, 0), (0, 2))
  resistor((0, 2), (1.7, 2))
  capacitor((1.7, 2), (3.2, 2))
  inductor((3.2, 2), (3.2, 0), len: 1.0)
  wire((3.2, 0), (0, 0))
  content((-0.34, 1), anchor: "east", lab(size: 8.5pt)[$cal(E)_0 cos omega t$])
  content((0.85, 2.18), anchor: "south", lab(size: 8.5pt)[$r_1$])
  content((2.45, 2.28), anchor: "south", lab(size: 8.5pt)[$C_1$])
  content((3.05, 1), anchor: "east", lab(size: 8.5pt)[$L_1$])
  ar((1.9, 0), (1.3, 0))
  content((1.6, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I_1$])
  content((1.6, -0.25), anchor: "north", lab(size: 8.5pt)[送る側])
  // 受ける側
  inductor((4.6, 0), (4.6, 2), len: 1.0)
  capacitor((4.6, 2), (6.1, 2))
  resistor((6.1, 2), (7.8, 2))
  resistor((7.8, 2), (7.8, 0), col: c.blue, w: 1pt)
  wire((7.8, 0), (4.6, 0))
  content((4.75, 1), anchor: "west", lab(size: 8.5pt)[$L_2$])
  content((5.35, 2.28), anchor: "south", lab(size: 8.5pt)[$C_2$])
  content((6.95, 2.18), anchor: "south", lab(size: 8.5pt)[$r_2$])
  content((7.98, 1), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$R$（機器）])
  ar((5.9, 0), (6.5, 0))
  content((6.2, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$I_2$])
  content((6.2, -0.25), anchor: "north", lab(size: 8.5pt)[受ける側])
  // 相互インダクタンス
  line((3.5, 1.0), (4.3, 1.0), stroke: (paint: c.green, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.45))
  content((3.9, 1.1), anchor: "south", lab(size: 8.5pt, fill: c.green)[$M$])
})

#problem([4], level: "hatten", title: [置くだけの充電：離れたコイルに、どれだけ渡せるか], fuda: "20-5, 20-6, 20-7, 3-10", time: [60分], types: ([長い計算],))[
  送る側の回路（コイル $L_1$、コンデンサー $C_1$、抵抗の合計 $r_1$、起電力 $cal(E)_0 cos omega t$ の電源）と、受ける側の回路（コイル $L_2$、コンデンサー $C_2$、回路の抵抗 $r_2$、充電される機器の抵抗 $R$）があります（図1）。2つの回路は導線ではつながっておらず、コイルどうしの相互インダクタンス $M$ だけで結ばれています。

  電流 $I_1$、$I_2$ の正の向きは、$M > 0$ となるようにとります。$C_1$ と $C_2$ は、もう一方の回路がないときに、どちらの回路も電源の角振動数 $omega$ でちょうど共鳴するように選んであります。電流は準定常電流とし、電源をつないでから十分時間がたったとします。また、次の単位のない数を使います。
  $ k = M / sqrt(L_1 L_2), quad Q_1 = (omega L_1) / r_1, quad Q_2 = (omega L_2) / r_2, quad u = k sqrt(Q_1 Q_2), quad x = R / r_2 $

  #zu([1], fig1, [送る側と受ける側の回路。青の抵抗 $R$ に渡った分だけが、充電に役立つ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つの回路の式を立て、電源から見たインピーダンス（起電力の複素振幅と、$I_1$ の複素振幅の比）を求めなさい。受ける側の回路は、電源からはどんな部品に見えますか。],
    [(2)　電源がする仕事率の平均のうち、機器の抵抗 $R$ に渡る割合を、$x$ と $u$ だけで表しなさい。$u$ を決めたとき、割合を最大にする $x$ と、そのときの割合を求めなさい。],
    [(3)　$Q_1 = 100$、$Q_2 = 80$ とします。コイルを重ねて $k = 0.10$ のときと、離して $k = 0.010$ のとき、割合の最大はそれぞれ何%ですか（$sqrt(1.8) = 1.34$ とします）。$k = 0.10$ で割合が最大になっているところから、$cal(E)_0$ を変えずに受ける側の回路を遠くへ取り去ると、送る側の抵抗 $r_1$ で出る熱は何倍になりますか。また、2つのコンデンサーのうち、割合を大きくするのに役立っているのはどちらですか。理由も答えなさい。],
  )
]
