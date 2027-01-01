#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.1 は、電流がすべて極板にたまるコンデンサーで、2つの面を比べる。ここは電流の一部だけがたまる金属球で、折り返した3つめの面を入れ、「食い違うのは、あいだに電荷がたまるときだけ」を見分ける。電場の形を知らないまま、変位電流の差を出す。

// 図1：左の導線・金属球・右の導線と、左の導線を囲む円 C（横から見た図）
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wx = -1.9
  line((-3.8, 0), (0.95, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  line((1.85, 0), (4.4, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  circle((1.4, 0), radius: 0.45, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  content((1.4, 0.55), anchor: "south", lab[金属球])
  circle((wx, 0), radius: (0.17, 0.7), stroke: (paint: c.blue, thickness: 1.1pt))
  content((wx, 0.78), anchor: "south", lab(fill: c.blue)[円 $C$])
  arr((-3.6, 0.2), (-2.7, 0.2), color: c.orange, w: 1.1pt)
  content((-3.15, 0.28), anchor: "south", lab(fill: c.orange)[5.0 mA])
  arr((2.9, 0.2), (3.8, 0.2), color: c.orange, w: 1.1pt)
  content((3.35, 0.28), anchor: "south", lab(fill: c.orange)[2.0 mA])
})

#problem([1], level: "kihon", title: [導線の途中にある金属球], fuda: "21-1, 21-2", time: [15分], types: ([作図], [説明]))[
  まっすぐな導線の途中に、金属球がつながっています（図1）。左の導線から 5.0 mA の電流が球に流れ込み、右の導線から 2.0 mA の電流が流れ出していて、差の分の電荷は球にたまっていきます。短い時間だけを考え、2つの電流は変わらず、導線の電荷も変わらないとします。

  #zu([1], fig-k01, [導線の途中にある金属球と、左の導線を囲む円 $C$（横から見た図）。])

  左の導線を囲む円 $C$ を縁とする面を、3つ考えます。
  - $S_1$：平らな円板。左の導線が1回だけ貫く。
  - $S_2$：$S_1$ を右へふくらませて、球をすっぽり包んだ袋のような面。右の導線だけが、1回貫く。
  - $S_3$：$S_1$ を、球の手前で折り返した面。左の導線が3回貫く。

  どの面も、$S_1$ の右側にあたる側を「表」とし、裏から表へ通り抜ける電流を正と数えます。変位電流も同じで、裏から表への向きの単位法線を $hat(bold(n))$ とすると、面 $S$ を通る変位電流は $epsilon_0 (upright(d) \/ upright(d) t) integral_S (bold(E) dot hat(bold(n))) dif S$ です。$mu_0 = 1.26 times 10^(-6) space "N/A"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つの面を、導線を含む平面で切った断面の図に描きなさい。また、それぞれの面を通る電流と、変位電流を入れないアンペールの法則の右辺（面を通る電流に $mu_0$ をかけた値）を求めなさい。],
    [(2)　(1) の右辺が食い違うのは、どの面とどの面ですか。2つの面を合わせてできる閉じた面の中の電荷に注目して、食い違う理由と、食い違わない理由を説明しなさい。],
    [(3)　球のまわりの電場の形は、わかっていません。それでも、$S_2$ を通る変位電流が、$S_1$ を通る変位電流より 3.0 mA だけ大きいことを、ガウスの法則から示しなさい。また、電流と変位電流の和が、3つの面で等しくなる理由を説明しなさい。],
  )
]
