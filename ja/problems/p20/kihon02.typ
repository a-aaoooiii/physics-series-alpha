#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1（磁石が輪を通り抜けるときの電流の向き）は向きだけ、確認問題2.1(2)(3)（流れた電荷）は一定の割合で減る磁場。ここは起電力の時間の形をグラフに描き、山の面積が磁束の変化で決まることを読んで、磁束の最大値と2つめの山の高さを求める。
// 目次案からの変更：1つめの山を 20 ms・0.30 V から 60 ms・0.10 V に、2つめの底辺を 15 ms から 50 ms に変えた。自由落下では、輪の大きさの距離を落ちるあいだに速さが 4/3 倍になるのは、もっと遅いときだけで、もとの組は現実の落下にならないため（検算で、半径 3.0 cm・8 cm 上から落とす双極子の落下を追って確かめた）。

// 図1：輪（100回巻き）と、上から落ちる磁石、記録計
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (rx, ry) = (1.15, 0.32)
  let pt(t, dy) = (rx * calc.cos(t), ry * calc.sin(t) + dy)
  // 軸
  line((0, -1.15), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 輪の奥の側
  for dy in (-0.08, 0, 0.08) {
    line(..range(37).map(i => pt(calc.pi * i / 36, dy)), stroke: (paint: c.orange, thickness: 0.8pt))
  }
  // 磁石
  rect((-0.16, 1.3), (0.16, 1.75), fill: c.red.lighten(70%), stroke: (paint: c.ink, thickness: 0.6pt))
  rect((-0.16, 1.75), (0.16, 2.2), fill: c.blue.lighten(70%), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0, 1.52), lab(size: 8pt)[N])
  content((0, 1.98), lab(size: 8pt)[S])
  arr((-0.45, 2.1), (-0.45, 1.35), color: c.red, w: 1pt)
  content((-0.55, 1.72), anchor: "east", lab(size: 8pt, fill: c.red)[落ちる向き])
  content((0.3, 1.75), anchor: "west", lab(size: 8pt)[小さな磁石])
  // 輪の手前の側
  for dy in (-0.08, 0, 0.08) {
    line(..range(37).map(i => pt(calc.pi + calc.pi * i / 36, dy)), stroke: (paint: c.orange, thickness: 0.8pt))
  }
  content((-rx - 0.12, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[輪（100回巻き）])
  // 記録計
  line((rx, 0.08), (2.3, 0.08), stroke: (paint: c.ink, thickness: 0.7pt))
  line((rx, -0.08), (2.3, -0.08), stroke: (paint: c.ink, thickness: 0.7pt))
  rect((2.3, -0.35), (3.7, 0.35), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.7pt), radius: 2pt)
  content((3.0, 0), lab(size: 8pt)[記録計])
})

#problem([2], level: "kihon", title: [磁石が輪をくぐるときの、2つの山], fuda: "20-2", time: [15分], types: ([作図], [説明]))[
  導線を100回巻いた、半径 3.0 cm のうすい輪を、水平に固定します（図1）。輪の中心の約 8 cm 上で、N 極を下にした小さな磁石を静かに放すと、磁石は向きを変えずに、輪の中心を通って落ちていきます。輪は、電流がほとんど流れない記録計につないであり、輪の起電力 $cal(E)$ の時間変化が記録されます。電流がほとんど流れないので、磁石は輪から力を受けず、自由落下します。

  #zu([1], fig-k02, [水平に固定した輪の中心を、小さな磁石が上から下へ通り抜ける。])

  100回の輪は、どれも同じ位置にあるとみなします。1回の輪を通る磁束を $Phi$ とし、下向きの磁場が通るときを正とします。起電力は、この向きと右ねじの関係になる向き（上から見て時計回り）を正とします。磁石を放したときと、遠くへ落ちたあとの $Phi$ は、0とみなします。磁石の大きさは無視し、磁石が輪の中心から上に離れているときと、下に同じ距離だけ離れているときの $Phi$ は等しいとします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$Phi$ と $cal(E)$ のおおまかなグラフを、時刻の軸をそろえて、上下に並べて描きなさい。磁石が輪の中心を通る時刻を $t_0$ として、$t_0$ での $cal(E)$ の値と、$t_0$ の前と後での $cal(E)$ の符号を、理由とともに答えなさい。],
    [(2)　$cal(E)$ のグラフには、$t_0$ の前と後に、山が1つずつあります（時刻の軸より下に出ているものも、山と呼びます）。2つの山が時刻の軸とのあいだに囲む面積は等しくなります。その理由を示しなさい。1つめの山を、底辺 60 ms、高さ 0.10 V の三角形とみなして、$Phi$ の最大値を求めなさい。2つめの山を、底辺 50 ms の三角形とみなすと、高さはいくらですか。],
    [(3)　2つめの山のほうが、1つめより幅がせまく、高くなるのはなぜですか。また、磁石をもっと高いところから落とすと、山の面積と高さは、それぞれどうなりますか。],
  )
]
