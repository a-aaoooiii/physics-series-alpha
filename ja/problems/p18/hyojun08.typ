#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題「電荷0の孤立した導体球」と確認問題5.3(3) は、像から力を求めるところまで。確認問題8.1 は一様な電場の中の双極子の大きさを求める。ここは、2つの節の道が同じ力になることを示し、エネルギーの 1/2 の理由と、持ち上がる距離が球の大きさによらないことを問う。

// 図1：帯電した物体（点電荷とみなす）と、真下の小さな導体球
#let fig-lift = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.1
  circle((0, a), radius: 0.16, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content((0.28, a), anchor: "west", lab(size: 8pt, fill: c.red)[帯電した物体（電荷 $q$、点電荷とみなす）])
  circle((0, 0), radius: 0.24, fill: luma(225), stroke: (paint: c.ink, thickness: 0.9pt))
  content((0.38, 0), anchor: "west", lab(size: 8pt)[小さな導体球（半径 $R$、電荷0）])
  line((-0.55, 0), (-0.55, a), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((-0.7, a), (-0.2, a), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-0.7, 0), (-0.28, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.65, a / 2), anchor: "east", lab[$a$])
  arr((0, -0.28), (0, -0.95), color: c.green, w: 1.0pt, s: 0.4)
  content((0.12, -0.72), anchor: "west", lab(size: 8pt, fill: c.green)[重力])
})

#problem([8], level: "hyojun", title: [帯電したものは、なぜ小さな金属の球を引きよせるのか], display: [帯電したものは、なぜ\ 小さな金属の球を引きよせるのか], fuda: "18-5, 18-8, 17-10", time: [35分], types: ([説明],))[
  電荷 $q$ をもつ小さな物体（点電荷とみなします）から、距離 $a$ のところに、電荷0の孤立した導体球（半径 $R$）の中心があります（図1）。$R$ は $a$ よりずっと小さいとします。

  2つの像を使うと、導体球と点電荷のあいだにはたらく力は、次の式になります。負の符号は、引き合う向きを表します。この式は使ってかまいません。
  $ F = -(q^2 R) / (4 pi epsilon_0 a) (a^2 / (a^2 - R^2)^2 - 1 / a^2) $

  #zu([1], fig-lift, [帯電した物体の真下に置いた、小さな導体球。球は実際にはもっと小さい。重力は (4) だけで考える。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$F$ を、$R \/ a$ が小さいとして展開し、0でない最初の項を求めなさい。],
    [(2)　大きさ $E$ の一様な電場の中の導体球には、電場の向きに $p = 4 pi epsilon_0 R^3 E$ の双極子モーメントが生じます。この双極子を、少し離れた正と負の点電荷の組とみなし、点電荷 $q$ の電場から受ける力を求めて、(1) と同じ式になることを示しなさい。また、$q$ が負でも引き合う理由と、一様な電場の中では力が0になる理由を説明しなさい。],
    [(3)　$q$ から無限に遠いときを0として、導体球のポテンシャルエネルギーが、$-p E$ ではなく $-p E \/ 2$ になることを、(2) の力から示しなさい。$1 \/ 2$ がつく理由も説明しなさい。],
    [(4)　球を、帯電した物体の真下の、距離 $a$ のところで静かに放します。球が落ちずに引き上げられる、いちばん大きな $a$ を求め、それが球の半径によらないことを示しなさい。発泡スチロールの小さな玉をアルミニウムの箔（はく）で包んだ球（平均の密度 $rho = 1.0 times 10^2 space "kg/m"^3$）と、$q = 7.5 times 10^(-8)$~C のとき、この $a$ は何 cm ですか。そのとき、球の表面でいちばん強い電場が、空気の放電の目安 $3 times 10^6$~V/m をこえないことを確かめなさい（$g = 9.8 space "m/s"^2$、$1 \/ (4 pi epsilon_0) = 8.99 times 10^9$~N·m²/C²、$3^5 = 243$ とします）。],
  )
]
