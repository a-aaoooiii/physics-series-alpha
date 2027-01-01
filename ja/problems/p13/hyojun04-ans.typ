#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つの振動の形。矢印は各原子のずれの向きと大きさ（比 b/a：同じ向き −1/12、逆向きの速いほう −0.137、遅いほう 0.610。a = 1 に 0.75 cm）
#let fig-modes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = (0.0, 1.9, 3.8, 5.7)
  let row(y, name, v) = {
    line((0, y), (5.7, y), stroke: (paint: c.line, thickness: 0.8pt))
    for (i, x) in xs.enumerate() {
      let heavy = i == 1 or i == 2
      circle((x, y), radius: if heavy { 0.26 } else { 0.18 }, fill: if heavy { c.gray-l } else { white }, stroke: (paint: c.ink, thickness: 0.7pt))
      content((x, y), anchor: "center", lab(size: 8pt)[#if heavy [C] else [H]])
      let d = 0.75 * v.at(i)
      arr((x, y + 0.42), (x + d, y + 0.42), color: c.red, w: 1.0pt, s: if calc.abs(d) < 0.2 { 0.3 } else { 0.5 })
      line((x, y + 0.34), (x, y + 0.5), stroke: (paint: c.red, thickness: 0.6pt))
    }
    content((-0.55, y), anchor: "east", lab(size: 8pt, name))
  }
  row(2.6, [$omega_1$（逆向き、速い）], (1, -0.137, 0.137, -1))
  row(1.3, [$omega_3$（同じ向き）], (1, -0.083, -0.083, 1))
  row(0.0, [$omega_2$（逆向き、遅い）], (1, 0.610, -0.610, -1))
})

#solution([4], level: "hyojun", title: [アセチレン：3つの振動数で、ばねの模型を試す], aim: [左右の対称性を使って、大きな固有値の問題を小さな問題に割ること。わからないばね定数を消し、測れる量どうしの関係で模型を試すこと。], fuda: "13-4, 13-5", back: [第4節の $(K - omega^2 M) bold(a) = bold(0)$、第5節の3原子分子の伸び縮み])[
  #plan[
    4行4列の行列式を、そのまま展開する必要はありません。左右の対称性で形を2種類に分けると、未知数は $a$ と $b$ の2つに減ります。それぞれの形から2つずつ、合わせて4つの角振動数が出れば、自由度の数とそろい、見落としはありません。

    $k_1$ と $k_2$ の値はわからないので、3つの角振動数から2つの文字を消します。残る1つの関係式が、模型を試す式です。
  ]
  #solve[
    #strong[(1)]　ばねの伸びは、左から順に $x_2 - x_1$、$x_3 - x_2$、$x_4 - x_3$ です。それぞれの原子が、両どなりのばねから受ける力を書くと
    $ m_upright(H) dot.double(x)_1 & = k_1 (x_2 - x_1) \
      m_upright(C) dot.double(x)_2 & = -k_1 (x_2 - x_1) + k_2 (x_3 - x_2) \
      m_upright(C) dot.double(x)_3 & = -k_2 (x_3 - x_2) + k_1 (x_4 - x_3) \
      m_upright(H) dot.double(x)_4 & = -k_1 (x_4 - x_3) $
    です。基準振動では、どの $x_j$ も同じ角振動数 $omega$ で振動するので、$dot.double(x)_j = -omega^2 x_j$ です。

    同じ向きの形 $(a, b, b, a)$ では、まん中のばねは伸びません（$x_3 - x_2 = 0$）。1つめと2つめの式は
    $ -m_upright(H) omega^2 a = k_1 (b - a), quad -m_upright(C) omega^2 b = -k_1 (b - a) $
    です。4つめの式は1つめと、3つめの式は2つめと同じになります。

    逆向きの形 $(a, b, -b, -a)$ では、まん中のばねの伸びは $-b - b = -2 b$ です。1つめと2つめの式は
    $ -m_upright(H) omega^2 a = k_1 (b - a), quad -m_upright(C) omega^2 b = -k_1 (b - a) - 2 k_2 b $
    です。3つめと4つめの式は、両辺の符号がどちらも逆になるだけで、同じ式です。
    #kotae[同じ向き：$-m_upright(H) omega^2 a = k_1 (b - a)$、$-m_upright(C) omega^2 b = -k_1 (b - a)$。\ 逆向き：1つめは同じ、2つめは $-m_upright(C) omega^2 b = -k_1 (b - a) - 2 k_2 b$。]

    #strong[(2)]　同じ向きの形の2つの式を足すと、右辺が打ち消し合って
    $ -omega^2 (m_upright(H) a + m_upright(C) b) = 0 $
    です。$omega^2 = 0$ なら、1つめの式から $a = b$ で、分子全体の平行移動です。そうでなければ $b = -(m_upright(H) \/ m_upright(C)) a$ で、重心が動かない形です。1つめの式に入れると
    $ m_upright(H) omega^2 a = k_1 (1 + m_upright(H) / m_upright(C)) a quad "より" quad omega_3^2 = k_1 (1 / m_upright(H) + 1 / m_upright(C)) $
    です。まん中のばねは伸びないので、$k_2$ は入りません。

    逆向きの形では、2つの式を $a$ と $b$ について整理します。
    $ (k_1 - m_upright(H) omega^2) a - k_1 b = 0, quad -k_1 a + (k_1 + 2 k_2 - m_upright(C) omega^2) b = 0 $
    $a = b = 0$ でない解があるのは、係数の行列式が0のときなので
    $ (k_1 - m_upright(H) omega^2)(k_1 + 2 k_2 - m_upright(C) omega^2) - k_1^2 = 0 $
    です。展開すると $k_1^2$ が消えます。$omega^2$ の次数でまとめて
    $ m_upright(H) m_upright(C) omega^4 - (m_upright(H) (k_1 + 2 k_2) + m_upright(C) k_1) omega^2 + 2 k_1 k_2 = 0 $
    です。これは $omega^2$ の2次方程式で、2つの解が $omega_1^2$ と $omega_2^2$ です。解と係数の関係から、次のようになります。
    $ omega_1^2 + omega_2^2 = k_1 (1 / m_upright(H) + 1 / m_upright(C)) + (2 k_2) / m_upright(C), quad omega_1^2 omega_2^2 = (2 k_1 k_2) / (m_upright(H) m_upright(C)) $
    #kotae[同じ向き：$omega^2 = 0$（平行移動）と $omega_3^2 = k_1 (1 \/ m_upright(H) + 1 \/ m_upright(C))$。\ 逆向き：$omega_1^2 + omega_2^2 = k_1 (1 \/ m_upright(H) + 1 \/ m_upright(C)) + 2 k_2 \/ m_upright(C)$、$omega_1^2 omega_2^2 = 2 k_1 k_2 \/ (m_upright(H) m_upright(C))$。]

    #strong[(3)]　和の式の右辺の最初の項は、ちょうど $omega_3^2$ です。したがって
    $ (2 k_2) / m_upright(C) = omega_1^2 + omega_2^2 - omega_3^2 $
    で、$k_2$ が振動数で書けました。$k_1$ は $omega_3^2$ の式から
    $ k_1 / m_upright(H) = omega_3^2 / (1 + m_upright(H) \/ m_upright(C)) = m_upright(C) / (m_upright(H) + m_upright(C)) omega_3^2 $
    です。積の式の右辺は、この2つの積 $(k_1 \/ m_upright(H)) (2 k_2 \/ m_upright(C))$ なので、$k_1$ と $k_2$ が消えます。
    $ omega_1^2 omega_2^2 = m_upright(C) / (m_upright(H) + m_upright(C)) omega_3^2 (omega_1^2 + omega_2^2 - omega_3^2) $
    #kotae[$omega_1^2 omega_2^2 = m_upright(C) \/ (m_upright(H) + m_upright(C)) dot omega_3^2 (omega_1^2 + omega_2^2 - omega_3^2)$]

    #strong[(4)]　角振動数を $omega = 2 pi f$ で振動数に直しても、両辺に同じ $(2 pi)^4$ がかかるだけです。だから、(3) の関係式は $omega$ を $f$ に書きかえても成り立ちます。振動数を $10^13$~Hz の何倍かで表し、求める $f_1^2$ を $F$ とおきます。質量の比から $m_upright(C) \/ (m_upright(H) + m_upright(C)) = 12 \/ 13$ なので
    $ 35.0 F = 12 / 13 times 97.2 times (F + 35.0 - 97.2) = 89.7 (F - 62.2) $
    です。$F$ を左辺に集めると
    $ (89.7 - 35.0) F = 89.7 times 62.2, quad F = 5579 / 54.7 approx 102 $
    で、$10.1^2 = 102$ なので、$f_1 approx 10.1 times 10^13$~Hz と予想できます。この値を使って、3つの振動の形（$b \/ a$）を1つめの式から求めて描くと、図2のようになります。

    #zu([2], fig-modes, [3つの振動の形（$m_upright(H) : m_upright(C) = 1 : 12$ と (4) の振動数の場合）。矢印は、ある瞬間の各原子のずれの向きと大きさ。遅い逆向きの振動では、H と C がいっしょに動き、おもに C と C の結合が伸び縮みする。])

    $f_1$ がこの値だったなら、予想と合います。確かめられたのは、「となりの原子どうしだけを結ぶ2種類のばね」という考え方です。わからない定数は2つ、振動数は3つなので、合うかどうかを1回だけ試せました。となりでない原子どうしの力が大きければ、この関係は成り立たなかったはずです。

    まだわからないこともあります。試せたのは関係式1つだけで、有効数字3桁より細かいずれは見えません。$k_1$ と $k_2$ の値そのものは、振動数から決めただけで、ほかの測定と比べたわけではありません。また、軸に垂直な、曲がる振動や、大きく伸びたときの力については、何もいえません。
    #kotae[$f_1 approx 10.1 times 10^13$~Hz。\ となりどうしだけを結ぶ2種類のばねで、軸の向きの振動が説明できる。曲がる振動や、大きく伸びたときの力はわからない。]
  ]
  #verify(
    unit: [$k \/ m$ は（N/m）÷ kg = 1/s² で、$omega^2$ の単位です。(3) の関係式は、両辺とも $omega^4$ の単位 1/s⁴ です。],
    limit: [$k_2 -> 0$ とすると、分子は2つの CH に切れます。このとき積は0、和は $omega_3^2$ なので、$omega_2 -> 0$、$omega_1 -> omega_3$ です。切れた2つは、同じ向きに振動しても逆向きに振動しても、同じ角振動数になるはずなので、合います。],
    number: [$k_1 -> infinity$ とすると、H と C は1つのかたまりになります。2次方程式を $k_1$ で割って極限をとると $(m_upright(H) + m_upright(C)) omega^2 = 2 k_2$ で、質量 $m_upright(H) + m_upright(C)$ の2つのおもりを、ばね $k_2$ でつないだときの値です。(4) の数では $2 k_2 \/ (m_upright(H) + m_upright(C))$ にあたる $f^2$ は $12 \/ 13 times 39.8 approx 36.7$ で、$f_2^2 = 35.0$ に近く、図2の遅い振動の形と合います。],
  )
  #pitfall[
    #slip([逆向きの形で、まん中のばねの伸びを $-b$ とし、$2 k_2$ を $k_2$ と書く], [まん中のばねは両端が逆向きに動くので、伸びは $x_3 - x_2 = -2 b$ です。], [和でも積でも $2 k_2$ が $k_2$ に変わるだけなので、(3) と (4) の答えは同じになり、気づけません。$k_1 -> infinity$ とした値が $k_2 \/ (m_upright(H) + m_upright(C))$ と半分になることで気づけます。])
    #slip([(4) で、$f$ を2乗せずに関係式へ入れる], [関係式は $omega^2$ についての式です。], [$f_1 approx 11.3 times 10^13$~Hz と出ます。両辺の単位はそろってしまうので、単位では気づけません。(2) の和の式の右辺が $k \/ m$、つまり $omega^2$ の単位であることにもどって確かめます。])
    #slip([(3) の質量の比を $m_upright(H) \/ (m_upright(H) + m_upright(C)) = 1 \/ 13$ と取りちがえる], [$k_1 = omega_3^2 m_upright(H) m_upright(C) \/ (m_upright(H) + m_upright(C))$ を $m_upright(H)$ で割るので、分子に残るのは $m_upright(C)$ です。], [$F approx -16.9$ と負になり、振動数の2乗になれません。])
  ]
  #further[
    (3) の途中の式から、$k_2 \/ k_1 approx 2.7$ です。同じ C でも、三重の結合は、H との結合よりずっと硬いとわかります。形を対称性で分けて問題を小さく割る方法は、もっと入り組んだ分子でも使えます。その一般のやり方は、第46巻第3節「指標」で扱います。
  ]
]
