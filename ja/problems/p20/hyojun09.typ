#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第6節 ステップ2・確認問題6.1 は、長いソレノイドのエネルギーを求めるところまで。第18巻 確認問題4.3 はコンデンサーの板の力。ここは磁場のエネルギーの微分から、コイルを縮める力と側面をふくらませる力を求め、磁束一定と電流一定で同じになることを示し、面電流が受ける力とも比べる。

// 図1：長いソレノイド（横から見た図）と、求める2つの力の向きのとり方
#let fig-coil = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let (l, a) = (3.6, 0.55)
  rect((0, -a), (l, a), fill: c.green.lighten(90%), stroke: none)
  let n = 18
  for i in range(n + 1) {
    let x = l * i / n
    line((x, -a), (x + 0.06, a), stroke: (paint: c.orange, thickness: 1.2pt))
  }
  for yy in (-0.25, 0.25) { arr((0.5, yy), (3.2, yy), color: c.green, w: 1.1pt) }
  content((l + 0.2, 0), anchor: "west", lab(fill: c.green)[$bold(B)$])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((0, -a - 0.2), (l, -a - 0.2), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((l / 2, -a - 0.25), anchor: "north", lab[$ell$])
  line((-0.2, 0), (-0.2, a), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((-0.27, a / 2), anchor: "east", lab[$a$])
  line((-0.35, 0), (l + 0.12, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dash-dotted"))
  content((l / 2, a + 0.1), anchor: "south", lab(size: 8pt, fill: c.orange)[$N$ 回巻き、電流 $I$])
})

#problem([9], level: "hyojun", title: [コイルは縮み、ふくらもうとする], fuda: "20-5, 20-6, 18-4", time: [35分], types: ([長い計算],))[
  長さ $ell$、半径 $a$、$N$ 回巻きの長いソレノイドがあり、電流 $I$ が流れて、中に一様な磁場 $B$ ができています（図1）。中には何も入っていません。端の効果は無視し、自己インダクタンスを $L = mu_0 N^2 pi a^2 \/ ell$ とします。コイルの長さ $ell$ や半径 $a$ が少しだけ変わると仮定し、そのときの磁場のエネルギーの変化から、磁場がコイルに及ぼす力を求めます。

  #zu([1], fig-coil, [長いソレノイドを横から見た図。中の磁場（緑）は一様で、外の磁場は0とみなす。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　コイルの両端をつないで閉じた回路にし、抵抗を0とみなします。コイルを通る磁束の合計 $Phi = L I$ が、$ell$ や $a$ を変えても変わらない理由を答えなさい。次に、磁場のエネルギーを $Phi$、$ell$、$a$ で表し、長さの向きの力と、側面が面積あたりに受ける力を、$B$ と $a$ で表しなさい。それぞれの向きも答えなさい。],
    [(2)　今度は、コイルに電源をつなぎ、電流 $I$ を一定に保ちます。抵抗は、ここでも0とみなします。$ell$ や $a$ が変わるとき、電源は、磁束の変化で生まれる起電力に逆らって仕事をします。電源の仕事が、磁場のエネルギーの増えた分のちょうど2倍になることを示し、力が (1) と同じになることを確かめなさい。],
    [(3)　側面の力を、巻き線の電流が磁場から受ける力として直接求め、(1) と一致することを確かめなさい。$B = 10$~T のときの、面積あたりの力の大きさも求めなさい。大気圧（$1.0 times 10^5$~Pa）のおよそ何倍ですか（1 Pa = 1 N/m²）。],
    [(4)　(1) の2つの力の向きを、平行な2本の電流が引き合い、逆向きの2本の電流が反発することから説明しなさい。],
  )
]
