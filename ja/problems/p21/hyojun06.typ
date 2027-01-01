#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト5 は2つの点電荷で、電場の T_z の流束を計算する。ここは磁場の部分を使い、ソレノイドの半分どうしの力を求める。もう1つの道（下半分だけの磁場の磁束と div B = 0）で同じ力になることを確かめる。問題集 第20巻 標準9 は、磁場のエネルギーの変化から同じ形の力を出す（道すじが違う）。問題集 第19巻 標準7(1)〜(3) は、(2) と同じ端の面の磁束と流線を扱う。ここでは、それを力の計算の部品として使う。

// 図1：長いソレノイドの断面（⊙・⊗ は巻き線の電流）と、z = 0 で分けた上半分・下半分
#let odot(p, r: 0.1, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.1, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}
#let fig-sol = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.8
  let n = 7
  for k in range(n) {
    let z = 0.17 + k * 0.29
    for sg in (1, -1) {
      odot((-a, sg * z), r: 0.11)
      otimes((a, sg * z), r: 0.11)
    }
  }
  arr((0, -1.7), (0, 1.75), color: c.green, w: 1.2pt)
  content((0.1, 1.3), anchor: "west", lab(fill: c.green)[$bold(B)$])
  line((-2.3, 0), (2.3, 0), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  content((2.36, 0), anchor: "west", lab(size: 8pt)[面 $z = 0$])
  content((-1.15, 1.05), anchor: "east", lab(size: 8pt, fill: c.blue)[上半分])
  content((-1.15, -1.05), anchor: "east", lab(size: 8pt, fill: c.purple)[下半分])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((0, -2.12), (a, -2.12), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((a / 2, -2.2), anchor: "north", lab(size: 8pt)[$a$])
  content((1.1, 1.05), anchor: "west", lab(size: 8pt, fill: c.orange)[巻き線の電流])
})

#problem([6], level: "hyojun", title: [長いソレノイドの、上半分と下半分のあいだの力], fuda: "21-5, 19-3", time: [40分], types: ([作図],))[
  半径 $a$ の長いソレノイドに一定の電流が流れています（図1）。軸を $z$ 軸とし、ソレノイドは $z = -ell$ から $z = ell$ まで続いています（$ell$ は $a$ よりずっと長い）。巻き線の電流は、上から見て反時計回りに、長さあたり $K$ です。中の磁場は上向きで、大きさは $B = mu_0 K$ です。真ん中の面 $z = 0$ の上では、巻き線の内側の磁場は一様に $B$、外側の磁場は0とみなします。

  ソレノイドを面 $z = 0$ で上半分と下半分に分け、上半分の電流が下半分の電流から受ける力を、2つの道で求めます。次の2つは使ってかまいません。
  - 場が時間によらず、電場がないとき、領域の中の電流が受ける力の $z$ 成分は、ベクトル場
    $ bold(T)_z = 1 / mu_0 (B_z bold(B) - B^2 / 2 bold(e)_z) $
    の、その領域の表面での流束（外向きを正）に等しい。
  - 上半分の電流どうしが及ぼし合う力は、全部足すと0になる。

  #zu([1], fig-sol, [長いソレノイドの、軸を含む断面（真ん中のあたり）。$dot.o$ は紙面の裏から表へ、$times.o$ は表から裏へ向かう電流。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　面 $z = 0$ と、遠くの大きな半球面で囲まれた、$z > 0$ の領域を考えます。$bold(T)_z$ の流束から、上半分が下半分から受ける力の向きと大きさ $F$ を求めなさい。遠くの面を通る流束を0としてよい理由も答えなさい。],
    [(2)　今度は、下半分の電流だけがつくる磁場を考えます。この磁場が、面 $z = 0$ の半径 $a$ の円板を上向きに通る磁束を、上半分と下半分の対称性から求めなさい。また、下半分だけがつくる磁場の流線のようすを、面 $z = 0$ の近くについて図に描きなさい。円板を通った流線は、そのあとどこを通りますか。],
    [(3)　上半分の巻き線の細い輪が、下半分の磁場から受ける力の $z$ 成分を考え、(2) の磁束を使って、上半分が受ける力の合計を求めなさい。(1) と一致しますか。],
    [(4)　$B = 3.0$~T、$a = 0.50$~m のとき、$F$ と、断面積 $pi a^2$ で割った単位面積あたりの力を求めなさい。後者は、大気圧 $1.0 times 10^5$~Pa の何倍ですか。$mu_0 = 1.26 times 10^(-6) space "N/A"^2$ とします。],
  )
]
