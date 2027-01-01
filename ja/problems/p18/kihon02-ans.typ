#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：b = 2a のときの E(r)（上）と φ(r)（下）。縦の単位は φ0/a と φ0（φ0 = Q/(4πε0 b)）。x = r/a
// 0<x<1：E = 0、φ = 0　1<x<2：E = −1/x²、φ = 1 − 1/x　x>2：E = 1/x²、φ = 1/x
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let dash = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  let ax(oy, y0, y1, sy, yl, ticks) = {
    line((0, oy), (4.35 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, oy + y0 * sy), (0, oy + y1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4.35 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
    content((0.1, oy + y1 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub, yl))
    for (v, t) in ticks {
      line((-0.06, oy + v * sy), (0.06, oy + v * sy), stroke: st)
      content((-0.12, oy + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
    }
  }
  // 上：E
  let (oy, sy) = (4.3, 1.7)
  ax(oy, -1.15, 0.62, sy, [$E$（単位 $phi_0 \/ a$）], ((-1, [$-1$]), (-0.25, [$-1 \/ 4$]), (0.25, [$1 \/ 4$]), (0, [0])))
  for x in (1, 2) { line((x * sx, oy - 1.15 * sy), (x * sx, oy + 0.42 * sy), stroke: dash) }
  let blue = (paint: c.orange, thickness: 1.5pt)
  line((0, oy), (sx, oy), stroke: blue)
  curve(x => (x * sx, oy - sy / (x * x)), 1, 2, stroke: blue)
  curve(x => (x * sx, oy + sy / (x * x)), 2, 4, stroke: blue)
  // 下：φ
  let (py, qy) = (0, 2.4)
  ax(py, 0, 0.72, qy, [$phi$（単位 $phi_0$）], ((0.5, [$1 \/ 2$]), (0, [0])))
  for x in (1, 2) { line((x * sx, 0), (x * sx, 0.6 * qy), stroke: dash) }
  line((0, 0.5 * qy), (2 * sx, 0.5 * qy), stroke: dash)
  let green = (paint: c.blue, thickness: 1.5pt)
  line((0, 0), (sx, 0), stroke: green)
  curve(x => (x * sx, qy * (1 - 1 / x)), 1, 2, stroke: green)
  curve(x => (x * sx, qy / x), 2, 4, stroke: green)
  for (x, t) in ((1, [$a$]), (2, [$b = 2 a$]), (3, [$3 a$]), (4, [$4 a$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((0.5 * sx, 0.12), anchor: "south", lab(size: 8pt)[球の中])
  content((1.5 * sx, 0.12), anchor: "south", lab(size: 8pt)[あいだ])
  content((3 * sx, 0.12), anchor: "south", lab(size: 8pt)[球殻の外])
})

#solution([2], level: "kihon", title: [大地につないでも、電荷は0とは限らない], aim: [「大地につなぐ」を「ポテンシャルが0」と読み、電荷のほうを未知数にして求めること。], fuda: "18-1, 18-2", back: [第1節の導体の表面の電荷、第2節の同心球コンデンサーと並列])[
  #plan[大地につなぐことで決まるのは、球のポテンシャルが0ということです。電荷は決まっていないので、$q$ とおきます。球対称なので、電場は内側の電荷だけで決まります。無限遠から球の表面まで、電場をたどって球のポテンシャルを $q$ で書き、0とおけば $q$ が求まります。(3) では、球殻から電場が出ていく先が、中の球と無限遠の2つあることに注目します。]
  #solve[
    #strong[(1)]　球の電荷を $q$ とします。中心から $r$ の点の電場は、半径 $r$ の球面の中にある電荷を中心に集めた点電荷の電場と同じです。
    $ E = q / (4 pi epsilon_0 r^2) quad (a < r < b), quad E = (Q + q) / (4 pi epsilon_0 r^2) quad (r > b) $
    ポテンシャルは、無限遠の0から始めます。球殻のポテンシャルは $(Q + q) \/ (4 pi epsilon_0 b)$ です。そこから球の表面まで、あいだの電場を積分した分だけ変わるので、球のポテンシャルは
    $ (Q + q) / (4 pi epsilon_0 b) + integral_a^b q / (4 pi epsilon_0 r^2) dif r = (Q + q) / (4 pi epsilon_0 b) + q / (4 pi epsilon_0) (1 / a - 1 / b) = 1 / (4 pi epsilon_0) (Q / b + q / a) $
    です。球は大地につながっているので、これが0です。$Q \/ b + q \/ a = 0$ から、$q$ が決まります。
    #kotae[$q = -Q a \/ b$（0ではなく、球殻と逆の符号）。]

    #strong[(2)]　$b = 2 a$ なら $q = -Q \/ 2$ です。$phi_0 = Q \/ (4 pi epsilon_0 b)$ から $Q \/ (4 pi epsilon_0) = 2 a phi_0$ なので、電場は
    $ E = -a phi_0 / r^2 = -(a / r)^2 phi_0 / a quad (a < r < 2 a), quad E = +(a / r)^2 phi_0 / a quad (r > 2 a) $
    です。球殻の外では、内側の電荷の合計が $Q - Q \/ 2 = +Q \/ 2$ なので、大きさの式が同じで、向きだけが逆になります。$r < a$ は導体の中なので $E = 0$ です。

    ポテンシャルは、球の表面で0、球殻の外では電荷 $+Q \/ 2$ の点電荷と同じなので、次のようになります。
    $ phi = phi_0 (1 - a / r) quad (a < r < 2 a), quad phi = phi_0 a / r quad (r > 2 a) $
    どちらの式も $r = 2 a$ で $phi_0 \/ 2$ になり、つながっています。グラフは図2です。

    #zu([2], fig-k02a, [$b = 2 a$ のときの電場（上）とポテンシャル（下）。電場は球殻のところで跳び、ポテンシャルはつながって、球殻のところでいちばん高い。])

    #kotae[図2。$E$ は $r = a$ で $-1$、$r = 2 a$ で $-1 \/ 4$ から $+1 \/ 4$ へ跳ぶ（単位 $phi_0 \/ a$）。\ $phi$ は球の中で0、球殻で最大の $phi_0 \/ 2$ になり、外で $1 \/ r$ に比例して下がる。]

    #strong[(3)]　(1) の $q$ を使うと、球殻のポテンシャルは
    $ V = (Q + q) / (4 pi epsilon_0 b) = (Q (1 - a \/ b)) / (4 pi epsilon_0 b) = (Q (b - a)) / (4 pi epsilon_0 b^2) $
    なので、比は $Q \/ V = 4 pi epsilon_0 b^2 \/ (b - a)$ です。中の球がなければ、半径 $b$ の導体球と同じ $4 pi epsilon_0 b$ なので、比べると $b \/ (b - a)$ 倍、$b = 2 a$ では2倍です。

    球殻から出る電場は、内側の面からは中の球へ、外側の面からは無限遠へ向かいます。中の球も無限遠もポテンシャルは0なので、球殻は、同じポテンシャルの差 $V$ の2つのコンデンサーの、共通の極になっています。
    - 内側：球殻と中の球の、同心球コンデンサー。静電容量は $4 pi epsilon_0 a b \/ (b - a)$
    - 外側：球殻と無限遠。静電容量は $4 pi epsilon_0 b$

    ポテンシャルの差が同じで、電荷が2つの面に分かれるので、並列です。足すと
    $ (4 pi epsilon_0 a b) / (b - a) + 4 pi epsilon_0 b = (4 pi epsilon_0 b (a + b - a)) / (b - a) = (4 pi epsilon_0 b^2) / (b - a) $
    で、上の比と一致します。中の球があると、電荷をためる面が1つ増えるので、同じポテンシャルでも、球殻に多くの電荷がたまります。
    #kotae[比は $4 pi epsilon_0 b^2 \/ (b - a)$ で、$b = 2 a$ では2倍。\ 内側の同心球コンデンサーが、外側（球殻と無限遠）と並列に加わるから。]
  ]
  #verify(
    limit: [$a$ を0に近づけると、球の電荷は0、比は $4 pi epsilon_0 b$ に近づき、球殻だけの場合に戻ります。$a$ を $b$ に近づけると、球の電荷は $-Q$、比は限りなく大きくなります。すき間のせまいコンデンサーの静電容量が大きいことと合います。],
    other: [球殻のところでの電場の跳びは、(2) の単位で $1 \/ 4 - (-1 \/ 4) = 1 \/ 2$ です。これは $phi_0 \/ (2 a) = Q \/ (4 pi epsilon_0 b^2)$ で、球殻の面電荷密度 $Q \/ (4 pi b^2)$ を $epsilon_0$ で割った値と一致します。],
  )
  #pitfall[
    #slip([大地につないだので、球の電荷は0とする], [大地につなぐと決まるのは、ポテンシャルです。電荷が0のままだと、球のポテンシャルは、まわりの球殻と同じ $Q \/ (4 pi epsilon_0 b)$ で、0ではありません。], [電荷0ではあいだの電場も0なので、球の0と球殻の $phi_0$ が、電場なしでつながることになってしまいます。])
    #slip([球殻のポテンシャルを、いつも $Q \/ (4 pi epsilon_0 b)$ とする], [球殻の外の電場は、中の球の電荷も合わせた $Q + q$ で決まります。], [$b = 2 a$ のとき、球殻の値が、内側からたどると $phi_0 \/ 2$、外側からたどると $phi_0$ になり、グラフがつながりません。])
  ]
  #further[球殻のほうを大地につなぎ、中の球に電荷 $q$ を与えると、外側の面の電荷は0になります。静電容量を決めるのは内側の $4 pi epsilon_0 a b \/ (b - a)$ だけです。どちらの導体を大地につなぐかで、外の電場がなくなるかどうかが変わります。]
]
