#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2・例題「2つのおもりの振動を、ばらばらにする」・到達テスト6 は、行列 A と基底を与えられて P⁻¹AP を計算し、簡単な形になることを読む（A から A′ へ）。ここは向きが逆で、操作の言葉から、うまい基底での行列 A′ を先に書き、ふつうの成分の行列 A を作る。円の行き先を描き、A が対称な形になる理由を、作り方から言う。到達テスト2(3) も円の行き先の面積を行列式で求めるので、(3) では、描いた図形の形からも求めて、2通りを照らす。

// 図1：半径1の円と、引きのばす向き f1 = (2, 1)/√5、縮める向き f2 = (−1, 2)/√5
#let fig-k08 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.35, pad: 0.2)
  let (f1, f2) = ((2 / calc.sqrt(5), 1 / calc.sqrt(5)), (-1 / calc.sqrt(5), 2 / calc.sqrt(5)))
  let ds = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line((-1.35 * f1.at(0), -1.35 * f1.at(1)), (1.9 * f1.at(0), 1.9 * f1.at(1)), stroke: ds)
  line((-1.4 * f2.at(0), -1.4 * f2.at(1)), (1.6 * f2.at(0), 1.6 * f2.at(1)), stroke: ds)
  circle((0, 0), radius: 1, stroke: (paint: c.ink, thickness: 1pt))
  arr((0, 0), f1, color: c.blue, w: 1.5pt)
  arr((0, 0), f2, color: c.red, w: 1.5pt)
  content((1.78 * f1.at(0) + 0.1, 1.78 * f1.at(1)), anchor: "west", lab(fill: c.blue)[$bold(f)_1$ の向き：3倍])
  content((1.55 * f2.at(0) - 0.1, 1.55 * f2.at(1)), anchor: "east", lab(fill: c.red)[$bold(f)_2$ の向き：$1 \/ 2$ 倍])
  content((-0.72, -0.78), anchor: "north-east", lab[半径1の円])
})

#problem([8], level: "kihon", title: [斜めに引きのばす], fuda: "8-8", time: [15分], types: ([作図],))[
  平面のベクトルを、$(2, 1)$ の向きには3倍に引きのばし、それに垂直な向きには半分に縮める線形変換を考えます（図1）。この線形変換の、ふつうの成分での行列を $A$ とします。

  #zu([1], fig-k08, [引きのばす向き $bold(f)_1$（青）と、縮める向き $bold(f)_2$（赤）。黒い線は、原点を中心とする半径1の円。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$(2, 1)$ の向きの大きさ1のベクトル $bold(f)_1$ と、それを反時計回りに $90 degree$ 回した $bold(f)_2$ を求めなさい。また、基底 $bold(f)_1$、$bold(f)_2$ で、この線形変換を表す行列 $A'$ を書きなさい（「′」は、新しい基底での行列の印です）。],
    [(2)　$bold(f)_1$、$bold(f)_2$ を列に並べた行列を $P$ とします。$A$ を、$P$ と $A'$ で表し、計算しなさい。],
    [(3)　(2) の $A$ が、ベクトル $(2, 1)$ と $(-1, 2)$ を正しく移すことを確かめなさい。また、図1の円が $A$ で移る先の図形を描き、その内側の面積を、描いた図形の形から求める方法と、$A$ の行列式から求める方法の2通りで求めなさい。],
    [(4)　(2) の $A$ は、転置しても変わりません（$A^upright(T) = A$）。引きのばす向きや倍率を変えても、垂直な2つの向きに伸び縮みさせる線形変換なら、いつも $A^upright(T) = A$ となることを、$P$ と $A'$ の形から説明しなさい。],
  )
]
