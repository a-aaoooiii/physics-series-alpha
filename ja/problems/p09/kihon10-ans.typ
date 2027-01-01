#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：分散関係の上の N = 7（青い点）、N = 3（橙の丸）、N = 1（緑の四角）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12
  let sy = 2.1
  let w(t) = 2 * calc.sin(t * calc.pi / 16) * sy
  for i in range(1, 9) { line((i * sx, 0), (i * sx, 2 * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  arr((-0.15, 0), (8 * sx + 0.45, 0), color: c.sub, w: 0.5pt, s: 0.45)
  arr((0, -0.15), (0, 2 * sy + 0.4), color: c.sub, w: 0.5pt, s: 0.45)
  content((8 * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 2 * sy + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega \/ sqrt(k \/ m)$])
  for (i, tt) in ((2, $pi \/ 4$), (4, $pi \/ 2$), (6, $3 pi \/ 4$), (8, $pi$)) {
    content((i * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tt))
  }
  for (v, tt) in ((1, $1$), (2, $2$)) { content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tt)) }
  curve(t => (t * sx, w(t)), 0, 8, n: 90, stroke: (paint: c.blue, thickness: 1.0pt))
  // N = 1（四角）、N = 3（大きい丸）、N = 7（点）の順に、外側から重ねる
  rect((4 * sx - 0.24, w(4) - 0.24), (4 * sx + 0.24, w(4) + 0.24), stroke: (paint: c.green, thickness: 1.3pt), fill: white)
  for i in (2, 4, 6) { circle((i * sx, w(i)), radius: 0.16, stroke: (paint: c.orange, thickness: 1.3pt), fill: white) }
  for i in range(1, 8) { circle((i * sx, w(i)), radius: 0.075, fill: c.blue, stroke: none) }
  // 凡例
  let (lx, ly) = (5.15 * sx, 0.42)
  rect((lx - 0.25, ly - 0.3), (lx + 3.0, ly + 1.35), fill: white, stroke: (paint: c.line, thickness: 0.4pt))
  circle((lx, ly + 1.05), radius: 0.075, fill: c.blue, stroke: none)
  content((lx + 0.3, ly + 1.05), anchor: "west", lab(size: 8pt)[$N = 7$（7個）])
  circle((lx, ly + 0.53), radius: 0.15, stroke: (paint: c.orange, thickness: 1.3pt), fill: white)
  content((lx + 0.3, ly + 0.53), anchor: "west", lab(size: 8pt)[$N = 3$（3個）])
  rect((lx - 0.14, ly - 0.14), (lx + 0.14, ly + 0.14), stroke: (paint: c.green, thickness: 1.3pt), fill: white)
  content((lx + 0.3, ly), anchor: "west", lab(size: 8pt)[$N = 1$（1個）])
})

// 図3：N = 7 の j = 2, 4, 6 の形（ずれを縦に描く）。4番目は動かない
#let fig-k10b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.95
  let h = 0.55
  for (row, j) in ((0, 2), (1, 4), (2, 6)) {
    let y0 = -row * 1.75
    // 左の4区間（N = 3 の列にあたる部分）
    rect((0, y0 - 0.7), (4 * d, y0 + 0.7), fill: c.orange-l, stroke: none)
    line((0, y0), (8 * d, y0), stroke: (paint: c.sub, thickness: 0.5pt))
    for x in (0, 8 * d) { line((x, y0 - 0.55), (x, y0 + 0.55), stroke: (paint: c.ink, thickness: 2.2pt)) }
    curve(n => (n * d, y0 + h * calc.sin(n * j * calc.pi / 8)), 0, 8, n: 120, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    for n in range(1, 8) {
      let v = h * calc.sin(n * j * calc.pi / 8)
      let still = calc.abs(v) < 1e-9
      if not still { line((n * d, y0), (n * d, y0 + v), stroke: (paint: c.blue, thickness: 1pt)) }
      circle((n * d, y0 + v), radius: 0.12, fill: if still { white } else { c.blue }, stroke: (paint: if still { c.red } else { c.blue }, thickness: 1.2pt))
    }
    content((8 * d + 0.25, y0), anchor: "west", lab(size: 8pt)[$j = #j$])
  }
  for n in range(1, 8) { content((n * d, 0.78), anchor: "south", lab(size: 8pt, fill: c.sub)[$#n$]) }
  content((-0.15, 0.78), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$n =$])
})

#solution([10], level: "kihon", title: [動かないおもりは、壁と同じ], aim: [長さの違う列の角振動数が重なるわけを、動かないおもりを壁とみなして説明すること。], fuda: "9-9", back: [第9節の、両端を固定した列の基準振動と分散関係])[
  #plan[角振動数は $theta$ だけで決まり、どの列の点も同じ曲線の上にのります。だから、(1) では $theta_j$ を $pi \/ 8$ の何倍かでそろえて比べます。(2) は、形の式に $theta_j$ を入れて比べるだけです。止まっていられるわけは、「左右のばねの力が、いつも打ち消し合っているか」で調べます。]
  #solve[
    #strong[(1)]　$theta_j = j pi \/ (N + 1)$ に入れると
    - $N = 1$：$pi \/ 2$
    - $N = 3$：$pi \/ 4$、$pi \/ 2$、$3 pi \/ 4$
    - $N = 7$：$pi \/ 8$、$pi \/ 4$、$3 pi \/ 8$、$pi \/ 2$、$5 pi \/ 8$、$3 pi \/ 4$、$7 pi \/ 8$
    です。点を打つと、図2のようになります。
    #zu([2], fig-k10a, [3つの列の基準振動。$N = 1$ の点は $N = 3$ の点の1つに、$N = 3$ の点は $N = 7$ の点の1つおきに重なる。])
    #kotae[$theta_j$ は上のとおり。$N = 1$ の点は $N = 3$ の点に、$N = 3$ の点は $N = 7$ の点に含まれる（図2）。]

    #strong[(2)]　$N = 7$ では $theta_j = j pi \/ 8$ なので、4番目のおもりのずれは $x_4 = sin(4 j pi \/ 8) = sin(j pi \/ 2)$ です。$j = 2, 4, 6$ では $sin pi$、$sin 2 pi$、$sin 3 pi$ で、どれも0です。

    $j = 2 j'$（$j' = 1, 2, 3$）と書くと、左の3つ（$n = 1, 2, 3$）のずれは
    $ x_n = sin (n dot 2 j' pi) / 8 = sin (n j' pi) / 4 $
    です。これは $N = 3$ の列の $j'$ 番目の形そのものです。$theta$ の値も $j' pi \/ 4$ で同じなので、角振動数も同じです。

    4番目のおもりが受ける力は、右のばねから $k (x_5 - x_4)$、左のばねから $-k (x_4 - x_3)$ です。$x_4 = 0$ なら、合わせて $k (x_3 + x_5)$ です。ここで、$5 = 8 - 3$ と見て、$j$ が偶数であることを使うと
    $ x_5 = sin (5 j pi) / 8 = sin(j pi - (3 j pi) / 8) = -sin (3 j pi) / 8 = -x_3 $
    なので、この力はいつも0です。左右のおもりが、いつも逆向きに同じだけずれるので、左右のばねの力が打ち消し合い、止まっていられます（図3）。左の3つから見ると、動かないおもりは、壁と区別がつきません。

    #zu([3], fig-k10b, [$N = 7$ の列の、$j = 2, 4, 6$ の基準振動。ずれ（実際は列の向き）を縦に描いた。赤い輪は動かないおもり。色をつけた左の部分は、4番目のおもりを壁とみた、$N = 3$ の列と同じ。])
    #kotae[$x_4 = sin(j pi \/ 2) = 0$。左の3つは $x_n = sin(n j' pi \/ 4)$（$j' = j \/ 2$）で、$N = 3$ の列と形も $omega$ も同じ。4番目が止まっていられるのは、$x_5 = -x_3$ で、左右のばねの力がいつも打ち消し合うから。]

    #strong[(3)]　$j = 4$ では $theta = pi \/ 2$ で、ずれは順に $1, 0, -1, 0, 1, 0, -1$ です。動かないのは、2、4、6番目です。

    動いているおもり、たとえば3番目に注目します。両隣の2番目と4番目は動かないので、このおもりは、動かないものに2本のばねでつながれているのと同じです。$x_3$ だけずれると、2本のどちらからも $-k x_3$ の力を受けるので、次のように求まります。
    $ m x''_3 = -2 k x_3, quad "つまり" quad omega = sqrt((2 k) / m) $
    #kotae[2、4、6番目。$omega = sqrt(2 k \/ m)$（2本のばねにはさまれた1つのおもり、つまり $N = 1$ の列と同じ）。]
  ]
  #verify(
    number: [$omega_j$ の式に $theta = pi \/ 2$ を入れると、$2 sqrt(k \/ m) sin(pi \/ 4) = sqrt(2) sqrt(k \/ m)$ で、(3) と一致します。],
    other: [$N = 7$ の $j = 2, 4, 6$ では、$omega^2 = 4 (k \/ m) sin^2(theta \/ 2) = 2 (1 - cos theta) k \/ m$ に $theta = 45 degree$、$90 degree$、$135 degree$ を入れて、$(2 - sqrt(2)) k \/ m$、$2 k \/ m$、$(2 + sqrt(2)) k \/ m$ です。3つのおもりの運動方程式を直接解いた値と同じです。],
  )
  #pitfall[
    #slip([$N = 3$ の点は、$N = 7$ の $j = 1, 2, 3$ に重なる], [重なるかどうかは、番号 $j$ でなく $theta_j$ の値で決まります。分母の $N + 1$ が違うので、同じ番号でも $theta$ は違います。], [$N = 3$ の $j = 1$ は $theta = pi \/ 4$、$N = 7$ の $j = 1$ は $theta = pi \/ 8$ です。図2でも、$N = 7$ の1つ目の点は、$N = 3$ のどの点よりも左にあります。])
    #slip([真ん中が動かないのは、真ん中がつり合いの位置にいるから], [$x_4 = 0$ でも、力が0でなければ動きだします。左右のずれが逆向きで等しいことが必要です。], [$j$ が奇数の基準振動では、$x_4 = plus.minus 1$ で動きます。$x_3$ と $x_5$ は同じ向きにずれていて、力は打ち消し合いません。])
  ]
  #further[おもりの数が $N$ の列をちょうど2つ、動かないおもり1つをはさんでつなぐと、$2 N + 1$ 個の列になります。$1 -> 3 -> 7 -> 15$ とのばしていくと、前の列の角振動数はすべて残り、そのあいだに新しい角振動数が加わります。]
]
