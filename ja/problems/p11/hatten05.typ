#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の第11節（例題「2つのスピーカー」・確認問題11.1・11.2）は、強め合う向きと、位相の差について平均した強さまで。「弱め合う場所のエネルギーは並べかえられただけ」という本編の説明が、音源どうしを波長より近づけたときにどうなるかを、すべての向きの和と、音源がする仕事の両方から調べる。

// 図1：2つの音源 S1、S2（間隔 d）と、軸から角 α の向き。遠くの点への向きは平行とみなす
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let al = 48deg
  let d = 2.2
  let ux = calc.cos(al)
  let uy = calc.sin(al)
  line((-1.0, 0), (d + 2.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((d + 2.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  for x0 in (0, d) {
    line((x0, 0), (x0 + 1.5 * ux, 1.5 * uy), stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
    circle((x0, 0), radius: 0.09, fill: c.orange, stroke: none)
  }
  content((0, -0.16), anchor: "north", lab(size: 8pt, fill: c.orange)[$upright(S)_1$])
  content((d, -0.16), anchor: "north", lab(size: 8pt, fill: c.orange)[$upright(S)_2$])
  arc((d, 0), start: 0deg, stop: al, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((d + 0.66, 0.3), anchor: "west", lab(size: 8pt)[$alpha$])
  line((0, -0.55), (d, -0.55), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((d / 2, -0.6), anchor: "north", lab(size: 8pt, fill: c.sub)[$d$])
  content((d + 1.5 * ux + 0.1, 1.5 * uy), anchor: "west", lab(size: 8pt, fill: c.blue)[遠くの点 P へ])
})

#problem([5], level: "hatten", title: [近くに並べた2つの音源], fuda: "11-7, 11-10, 11-11, 5-7", time: [75分], types: ([長い計算], [説明]))[
  2つの小さな音源 $upright(S)_1$、$upright(S)_2$ を間隔 $d$ で置き、同じ角振動数 $omega$、同じ位相で鳴らします（図1）。単独では、距離 $r$ での空気の圧力の変化は $(A \/ r) cos(k r - omega t)$、四方へ出る仕事率の時間平均は $P_0$ です。もう一方があっても、それぞれが出す波は変わりません。

  遠くでの音の強さ（面積1あたり、1秒あたりに運ばれるエネルギーの時間平均）は、圧力の変化の振幅の2乗に比例します。音の速さは 340 m/s とします。

  #zu([1], fig1, [2つの音源を結ぶ直線を軸とし、遠くの点 P の向きを、軸からの角 $alpha$ で表す。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　軸から角 $alpha$ の向きの、遠くでの強さを求めなさい。それを大きな球面の全体で足して、2つの音源が出す仕事率の和の時間平均 $P$ を、$P_0$、$k$、$d$ で表しなさい。],
    [(2)　$d$ が波長よりずっと長いときと、ずっと短いときの $P$ の極限を求めなさい。34 Hz の音では、$d = 1.0$~m と 5.0 m のときの $P$ は、$P_0$ の何倍ですか。また、$P$ と $2 P_0$ の違いが $2 P_0$ の10%以下だと、$abs(sin x) <= 1$ だけから言い切れるのは、$d$ が波長の何倍以上のときですか。一方の位相を逆にしたときの $P$ も求め、$k d$ がとても小さいとき、$k d$ の何乗に比例するかを答えなさい。必要なら、$sin 36 degree approx 0.588$、$sin x approx x - x^3 \/ 6$（$x$ が小さいとき）を使いなさい。],
    [(3)　2つの音源を近づけたときに増えたエネルギーは、どこから来ましたか。どちらの音源も、いつも1秒あたり体積 $Q_0 sin omega t$ の空気を押し出し、空気にする仕事率は、（音源の場所の圧力の変化）×（1秒あたりに押し出す体積）だとします。$upright(S)_1$ がする仕事率の時間平均を、自分の波の圧力に対する分と、$upright(S)_2$ から来た波の圧力に対する分に分けて求め、(1) と一致することを確かめなさい。自分の波に対する分は、音源から距離 $r$ での圧力で計算し、$r -> 0$ とします。また、「干渉はエネルギーを並べかえるだけだ」と言えるのは、どんなときですか。],
  )
]
