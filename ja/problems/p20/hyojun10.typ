#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": acsource, inductor, resistor, capacitor, wire
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第7節 ステップ4・5、確認問題7.3、到達テスト8 は、どれも直列の RLC回路。ここは同じ部品を並列につなぎ、位相がそろうときに電源の電流が最小に近くなること、大きな電流が2つの部品のあいだだけを回ることを、複素振幅の矢印で調べる。

// 図1：交流の電源に、コイル（抵抗 r）とコンデンサーを並列につないだ回路
#let fig-parallel = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (h, x1, x2) = (1.9, 2.0, 3.7)
  acsource((0, 0), (0, h))
  content((-0.32, h / 2), anchor: "east", lab[$cal(E)(t)$])
  wire((0, h), (x2, h))
  wire((0, 0), (x2, 0))
  inductor((x1, h), (x1, h / 2), len: 0.6)
  resistor((x1, h / 2), (x1, 0), len: 0.5, amp: 0.09)
  content((x1 + 0.24, h * 0.75), anchor: "west", lab[$L$])
  content((x1 + 0.24, h * 0.25), anchor: "west", lab[$r$])
  capacitor((x2, h), (x2, 0))
  content((x2 + 0.32, h / 2), anchor: "west", lab[$C$])
  for (x, y) in ((x1, h), (x1, 0)) { circle((x, y), radius: 0.045, fill: c.ink, stroke: none) }
  arr((0.7, h + 0.14), (1.25, h + 0.14), color: c.orange, w: 1pt, s: 0.5)
  content((0.98, h + 0.2), anchor: "south", lab(fill: c.orange)[$I$])
  arr((x1 - 0.3, h * 0.92), (x1 - 0.3, h * 0.6), color: c.orange, w: 1pt, s: 0.5)
  content((x1 - 0.38, h * 0.76), anchor: "east", lab(fill: c.orange)[$I_L$])
  arr((2.7, h + 0.14), (3.25, h + 0.14), color: c.orange, w: 1pt, s: 0.5)
  content((2.98, h + 0.2), anchor: "south", lab(fill: c.orange)[$I_C$])
})

#problem([10], level: "hyojun", title: [並列につなぐと、共鳴で電流が最小になる], fuda: "20-7, 3-10", time: [35分], types: ([作図], [説明]))[
  コイル（自己インダクタンス $L = 2.0$~mH、導線の抵抗 $r = 5.0 thin Omega$）と、コンデンサー（静電容量 $C = 0.20$~μF）を並列にして、起電力 $cal(E)(t) = cal(E)_0 cos omega t$（$cal(E)_0 = 1.0$~V）の交流の電源につなぎます（図1）。電源の電流を $I$、コイルの枝の電流を $I_L$、コンデンサーの枝の電流を $I_C$ とし、それぞれの複素振幅を $tilde(I)$、$tilde(I)_L$、$tilde(I)_C$ と書きます（$I = op("Re") [tilde(I) ee^(-ii omega t)]$ など）。スイッチを入れてから十分時間がたち、どの電流も角振動数 $omega$ で振動しているとします。電流は準定常電流とし、つなぐ導線の抵抗と自己インダクタンスは無視します。

  #zu([1], fig-parallel, [コイル（自己インダクタンス $L$、抵抗 $r$）とコンデンサーを並列につないだ回路。橙の矢印は、電流を正とする向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　枝分かれのところに電荷がたまらないことを使い、電源から見たインピーダンス $Z = cal(E)_0 \/ tilde(I)$ が
      $ 1 / Z = 1 / (r - ii omega L) - ii omega C $
      を満たすことを示しなさい。],
    [(2)　電源の電流 $I$ と起電力の位相がそろう角振動数を、$L$、$C$、$r$ で表しなさい。このときの $Z$ が $L \/ (r C)$ になることを示し、数値を求めなさい。この角振動数は、$1 \/ sqrt(L C)$ から何パーセントずれていますか。],
    [(3)　(2) のとき、$tilde(I)$、$tilde(I)_L$、$tilde(I)_C$ を求め、複素平面に矢印で描きなさい。2つの枝の電流が、電源の電流よりずっと大きいのはなぜですか。また、電源がする仕事率の平均が、コイルの抵抗で熱に変わる仕事率の平均に等しいことを、数値で確かめなさい。],
    [(4)　同じコイルとコンデンサーを直列につなぐと、共鳴のときのインピーダンスは何Ωですか。並列のときの値との積が $L \/ C$ になることを示しなさい。また、直列の回路と並列の回路は、「ある角振動数の近くの電流だけをよく通す」「ある角振動数の近くの電流だけを通しにくい」の、それぞれどちらに使えますか。],
  )
]
