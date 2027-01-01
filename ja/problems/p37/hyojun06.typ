#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第37巻の反強磁性は、いちばん低いエネルギーの並び（確認問題3.3(1)）、1次元の鎖（到達テスト4）、秩序変数の名前（到達テスト6(3)）まで。確認問題5.2 は、測った C/(T − θ) を読む。本編 第54巻 確認問題2.3 は、高温の磁化率 C/(T + T_N) と並び始める温度を、1次の式から別々に出す（θ と T_N が等しい場合）。ここは、T_c の両側の磁化率を1つの式で出して山の形と発散しない理由を調べ、同じ色どうしの相互作用を入れて、等しくない θ と T_c から2つの強さを分ける。

// 図1：市松模様の正方格子。白の隣はすべて黒、黒の隣はすべて白
#let fig-ab = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.95
  for i in range(5) {
    line((i * d, -0.3), (i * d, 3 * d + 0.3), stroke: 0.6pt + c.line)
  }
  for j in range(4) {
    line((-0.3, j * d), (4 * d + 0.3, j * d), stroke: 0.6pt + c.line)
  }
  for i in range(5) {
    for j in range(4) {
      let on = calc.rem(i + j, 2) == 0
      circle((i * d, j * d), radius: 0.2, fill: if on { white } else { c.ink }, stroke: 0.9pt + c.ink)
      if on { arr((i * d, j * d - 0.15), (i * d, j * d + 0.17), color: c.blue, w: 1.2pt, s: 0.4) } else { arr((i * d, j * d + 0.15), (i * d, j * d - 0.17), color: c.orange, w: 1.2pt, s: 0.4) }
    }
  }
  circle((5.35 * d, 2.3 * d), radius: 0.2, fill: white, stroke: 0.9pt + c.ink)
  content((5.35 * d + 0.32, 2.3 * d), anchor: "west", lab(size: 8.5pt)[白の格子点（平均 $m_"白"$）])
  circle((5.35 * d, 1.5 * d), radius: 0.2, fill: c.ink, stroke: 0.9pt + c.ink)
  content((5.35 * d + 0.32, 1.5 * d), anchor: "west", lab(size: 8.5pt)[黒の格子点（平均 $m_"黒"$）])
})

#problem([6], level: "hyojun", title: [互い違いにそろう磁石に、磁場をかける], fuda: "37-5, 37-6", time: [35分], types: ([長い計算], [作図]))[
  隣どうしが逆向きになろうとする磁石を、イジング模型（強さ $J = -abs(J) < 0$、磁場がそろえる強さ $h$）で考えます。格子は、図1の正方格子のように、市松模様に白と黒の格子点に分けられ、白の隣 $z$ 個はすべて黒、黒の隣 $z$ 個はすべて白です。

  #zu([1], fig-ab, [市松模様に分けた正方格子（$z = 4$）。矢印は、いちばんエネルギーの低い並びの1つ。])

  白の格子点の向きの平均を $m_"白"$、黒の格子点の向きの平均を $m_"黒"$ として、別々に決めます。隣の向きを、その色の平均で置きかえる平均場近似を使います。磁化は、格子点1つあたりの平均 $m = (m_"白" + m_"黒") \/ 2$ で、磁化率を、弱い磁場での $chi = m \/ h$ とします。$T_upright(c) = z abs(J) \/ k_upright(B)$ とおきます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つの平均が満たす自己無撞着方程式を、それぞれ立てなさい。次に、$h = 0$ として $m_"白" = -m_"黒" = m_"s"$ とおきます。$m_"s"$ が、強さ $abs(J)$ でそろおうとする強磁性のイジング模型と同じ式を満たすことと、$T_upright(c)$ より下で0でない $m_"s"$ が現れることを示しなさい。],
    [(2)　そろう向きに、弱い磁場 $h$ をかけます。$m_"白"$ と $m_"黒"$ が、$h = 0$ の値（$T < T_upright(c)$ では $m_"s"$ と $-m_"s"$、$T > T_upright(c)$ ではどちらも0）から少しずれるとして、磁化率を $T$、$T_upright(c)$、$m_"s"$ で表しなさい。$T = T_upright(c)$、$m_"s" = 0.80$ になる温度、$T -> 0$ での値を求め、$chi$ のグラフを $T_upright(c)$ の両側で描きなさい（$tanh (ln 3) = 0.80$、$ln 3 = 1.099$）。],
    [(3)　2次転移なのに、この $chi$ は $T_upright(c)$ で発散しません。白に $+h'$、黒に $-h'$ と、色で符号を変えた磁場をかけられるとして、$T > T_upright(c)$ での $m_"s" = (m_"白" - m_"黒") \/ 2$ の応答を求めなさい。磁化率が発散するのは、どんな磁場への応答ですか。],
    [(4)　同じ色どうしにも相互作用がある磁石を考えます。1つの格子点のまわりに同じ色の相手が $z_2$ 個あり（図1なら、斜めの隣の4個）、強さ $J_2 > 0$ で同じ向きにそろおうとします。そろい始める温度 $T_upright(c)$ は、もう $z abs(J) \/ k_upright(B)$ ではありません。$T > T_upright(c)$ の $1 \/ chi$ は、$T$ に対して直線になり、左へのばすと、横軸と温度 $-theta$ で交わります。$T_upright(c)$ と $theta$ を、$z abs(J)$ と $z_2 J_2$ で表しなさい。$T_upright(c) = 120$~K、$theta = 60$~K と測れた磁石では、$z abs(J) \/ k_upright(B)$ と $z_2 J_2 \/ k_upright(B)$ は、それぞれ何 K ですか。],
  )
]
