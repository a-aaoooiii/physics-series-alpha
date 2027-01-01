#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第1節 ステップ3・4 と第2節 ステップ1 は、電荷の保存からアンペールの法則の足りない項を見つける。ここは同じ考え方を、本編が第3節の深追い注意で名前だけ出した磁荷に使い、ファラデーの法則の足りない項を見つける。輪に残る電流は本編にない。

// 図1：抵抗0の輪と、法線の向きに通り抜ける磁荷
#let fig-ring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-4.0, 0), (-0.28, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0, 0), radius: (0.38, 1.1), stroke: (paint: c.orange, thickness: 1.8pt))
  arr((0, 0), (1.05, 0), color: c.green, w: 1.2pt)
  content((0.85, 0.2), anchor: "south", lab(fill: c.green)[$hat(bold(n))$])
  circle((-2.9, 0), radius: 0.13, fill: c.red, stroke: none)
  content((-2.9, -0.2), anchor: "north", lab(fill: c.red)[磁荷 $q_"m"$])
  arr((-2.7, 0.3), (-1.7, 0.3), color: c.red, w: 1.0pt)
  content((0.3, -1.12), anchor: "west", lab(size: 8pt, fill: c.orange)[抵抗0の輪（自己インダクタンス $L$）])
})

#problem([4], level: "hyojun", title: [もし磁荷があったら：足りないもう1つの項], fuda: "21-1, 21-2, 21-3, 20-5", time: [35分], types: ([説明],))[
  磁荷（単独の N 極や S 極）は、これまで見つかっていません。この問題では、もし磁荷があったら、マクスウェル方程式をどう直せばよいかを考えます。磁荷密度を $rho_"m"$、磁荷の流れの密度を $bold(J)_"m"$ とし、次の2つを仮定します。
  $ op("div") bold(B) = mu_0 rho_"m", quad (partial rho_"m") / (partial t) + op("div") bold(J)_"m" = 0 $
  2つめの式は、磁荷も、電荷と同じように保存することを表します。この決め方では、$rho_"m"$ の単位は A/m²、磁荷 $q_"m"$ の単位は A·m です。図1は (3) で使います。

  #zu([1], fig-ring, [抵抗が0とみなせる輪と、輪の面を法線 $hat(bold(n))$ の向きに通り抜ける磁荷 $q_"m"$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ファラデーの法則 $op("rot") bold(E) = -partial bold(B) \/ partial t$ をこのまま使うと、$rho_"m"$ が時間とともに変わる場所で、上の仮定と矛盾することを示しなさい。],
    [(2)　ファラデーの法則の右辺にベクトル場 $bold(X)$ を足して、この矛盾をなくします。磁荷が流れていないところでは0になる、いちばん簡単な $bold(X)$ を求めなさい。直した法則を、動かない面 $S$ と、その縁 $C$ について、積分の形にも書きなさい。],
    [(3)　抵抗が0とみなせる細い導線の輪があり、はじめ電流は流れていません（図1）。輪の自己インダクタンスは $L$ です。磁荷 $q_"m"$ が遠くから近づき、輪の面を法線 $hat(bold(n))$ の向きに通り抜けて、遠くへ去りました。輪に残る電流 $I$ を求めなさい。$I$ は、$hat(bold(n))$ と右手の関係にある向きを正とします。輪の電流が磁荷の動きを変えることは、考えなくてかまいません。],
    [(4)　磁荷の代わりに、ふつうの棒磁石が同じように通り抜けたとき、輪に残る電流はいくらですか。(3) の実験が、磁荷を探す方法になる理由を説明しなさい。],
  )
]
