#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5・7節の例題（一様な球、球殻）と到達テスト6 は、1つずつ電場とポテンシャルの式を導く。ここは、中の並びが違う4つの球を並べ、同じ点での値の表と2枚のグラフで、「外では同じ、中では違う」を見る。中心の 2Q と球面の −Q を重ねた D は、本編にない。

// 図1：4つの球。A：中心に Q、B：一様、C：球面、D：中心に 2Q と球面に −Q
#let ball(kind) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  if kind == "A" { circle((0, 0), radius: R, stroke: dash) }
  if kind == "B" { circle((0, 0), radius: R, fill: c.red-l, stroke: dash) }
  if kind == "C" { circle((0, 0), radius: R, stroke: (paint: c.red, thickness: 2.2pt)) }
  if kind == "D" { circle((0, 0), radius: R, stroke: (paint: c.blue, thickness: 2.2pt)) }
  if kind in ("A", "D") { circle((0, 0), radius: if kind == "A" { 0.08 } else { 0.11 }, fill: c.red, stroke: none) }
  if kind == "A" { content((0.14, 0), anchor: "west", lab(fill: c.red)[$Q$]) }
  if kind == "B" { content((0, 0), lab(fill: c.red)[$Q$]) }
  if kind == "C" { content((0, R - 0.12), anchor: "north", lab(fill: c.red)[$Q$]) }
  if kind == "D" {
    content((0.17, 0), anchor: "west", lab(fill: c.red)[$2 Q$])
    content((0, R - 0.12), anchor: "north", lab(fill: c.blue)[$-Q$])
  }
})

#problem([7], level: "kihon", title: [外からは見分けられない4つの球], fuda: "17-5, 17-7", time: [20分], types: ([作図],))[
  半径 $R$ の球の中か表面に、電荷を固定します。並べ方の違う4つの球 A、B、C、D を考えます（図1）。どれも、電荷の合計は $Q$（$Q > 0$）です。
  - A：中心に点電荷 $Q$。
  - B：球の中に $Q$ が一様に広がる。
  - C：球面に $Q$ が一様に広がる。
  - D：中心に点電荷 $2 Q$、球面に $-Q$ が一様に広がる。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 4, column-gutter: 9mm, row-gutter: 5pt, align: center + bottom,
      ball("A"), ball("B"), ball("C"), ball("D"), [A], [B], [C], [D],
    )
  }, [4つの球の断面。破線は、半径 $R$ の球の位置を示すだけで、そこに電荷はない。])

  中心からの距離を $r$、中心から遠ざかる向きの電場の成分を $E(r)$、無限遠を基準とする静電ポテンシャルを $phi(r)$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　球の外（$r > R$）では、$E(r)$ も $phi(r)$ も4つとも同じになる理由を説明し、その式を書きなさい。],
    [(2)　$r = R \/ 2$ での $E$ と $phi$ を、4つの球について求め、表にまとめなさい。$E$ は $Q \/ (4 pi epsilon_0 R^2)$ の何倍か、$phi$ は $Q \/ (4 pi epsilon_0 R)$ の何倍かで答えなさい。],
    [(3)　(2) の表を手がかりに、$0 < r <= 2 R$ の範囲で、4つの球の $E(r)$ を1枚に、$phi(r)$ をもう1枚に描きなさい。$r = R$ で $E$ が跳ぶのはどれですか。跳び（外側の値から内側の値を引いたもの）の大きさと符号も答えなさい。そのとき $phi$ はどうなりますか。],
    [(4)　「外で電場をどれだけくわしく測っても、4つを見分けることはできない。中へ入って測れば見分けられる」と言える理由を、ガウスの法則を使って説明しなさい。],
  )
]
