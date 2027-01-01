#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節のステップ1〜8、確認問題5.1〜5.3、到達テスト4 は、一直線の3原子分子（行列式を展開して解く）と、振動の数を数える問い。ここは三角形の分子で、行列式を使わず、力の向き・120°の回転・トレース・直交だけで角振動数と形を決める。

// 図1：正三角形に並ぶ3つの原子と3本のばね
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.35
  let P(d) = (R * calc.cos(d), R * calc.sin(d))
  let zig(a, b) = {
    let n = 13
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / l, dy / l)
    let s0 = 0.36
    let s1 = l - 0.36
    let pts = ((a.at(0) + 0.2 * ux, a.at(1) + 0.2 * uy), (a.at(0) + s0 * ux, a.at(1) + s0 * uy))
    for i in range(1, n) {
      let s = s0 + (s1 - s0) * i / n
      let h = if calc.rem(i, 2) == 1 { 0.09 } else { -0.09 }
      pts.push((a.at(0) + s * ux - h * uy, a.at(1) + s * uy + h * ux))
    }
    pts.push((a.at(0) + s1 * ux, a.at(1) + s1 * uy))
    pts.push((b.at(0) - 0.2 * ux, b.at(1) - 0.2 * uy))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  let ps = (P(90deg), P(210deg), P(330deg))
  zig(ps.at(0), ps.at(1))
  zig(ps.at(1), ps.at(2))
  zig(ps.at(2), ps.at(0))
  for (i, p) in ps.enumerate() {
    circle(p, radius: 0.2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content(p, lab(size: 8.5pt, fill: c.blue)[$#(i + 1)$])
  }
  circle((0, 0), radius: 0.035, fill: c.sub, stroke: none)
  content((0, -0.09), anchor: "north", lab(size: 8pt, fill: c.sub)[中心])
  content((ps.at(0).at(0) + 0.28, ps.at(0).at(1)), anchor: "west", lab(size: 8.5pt)[$m$])
  content((0.98, 0.48), anchor: "west", lab(size: 8.5pt)[$k$])
  arr((2.5, -0.5), (3.2, -0.5), color: c.sub, w: 0.7pt)
  arr((2.5, -0.5), (2.5, 0.2), color: c.sub, w: 0.7pt)
  content((3.25, -0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((2.5, 0.25), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([2], level: "hatten", title: [行列式を解かずに、三角形の分子をほどく], fuda: "13-4, 13-5, 9-2", time: [75分], types: ([作図], [説明]))[
  質量 $m$ の同じ原子3つが、正三角形の頂点でつり合っています。どの2つの原子も、ばね定数 $k$ のばねで結ばれていて、つり合いではどのばねも自然の長さです（図1）。原子は分子の面の中だけを動き、つり合いの位置からのずれは、三角形の1辺よりずっと小さいとします。座標は、3つの原子の $x$ と $y$ の向きのずれ、合わせて6個です。

  #zu([1], fig1, [同じ質量 $m$ の3つの原子と、ばね定数 $k$ の3本のばね。つり合いの形は正三角形。])

  この問題では、6行6列の行列式を計算せずに、角振動数と形をすべて求めます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　角振動数が0の動き方を、すべて挙げなさい。また、3つの原子がそろって、中心からまっすぐ外へ同じ大きさだけずれる形を考えます。この形が基準振動であることを、原子にはたらく力の向きと大きさから示し、角振動数を求めなさい。],
    [(2)　残りの基準振動は2つです。この分子を中心のまわりに $120 degree$ 回しても、もとと同じ分子であることを使って、この2つの角振動数が等しいことを示しなさい。また、その角振動数を求めなさい。],
    [(3)　(2) の角振動数で振動する形のうち、$y$ 軸について左右対称なものを1つ求め、原子のずれを矢印で描きなさい。この形での3本のばねの伸びから、角振動数を直接計算し、(2) と一致することを確かめなさい。],
  )
]
