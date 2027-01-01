#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題2.1 は、止まった2つの時計を1回そろえるだけ。例題「新幹線と、光に近い速さの列車」と確認問題3.3 は、同時のずれを1つの区間で求める。ここは、となりどうしのそろえ方を輪にそって1周つなぐと閉じないことを示し、輪を1周する光と、1周運んだ時計に、同じずれが現れることを見る。到達テスト1 の腕の往復では、光が同じ道をもどるので、このずれは出ない。

// 図1：回る輪と、縁に並べた時計。0番から、回る向き（反時計回り）に番号をつける。N 番は0番と同じ場所（図では外側にずらして描いた）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.65
  let n = 12
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 1.4pt))
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  line((0, 0), (R * calc.cos(200deg), R * calc.sin(200deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((R * 0.5 * calc.cos(200deg), R * 0.5 * calc.sin(200deg) + 0.1), anchor: "south", lab(size: 8pt)[$R$])
  for k in range(n) {
    let a = k * 360deg / n
    let col = if k == 0 { c.blue } else { c.ink }
    circle((R * calc.cos(a), R * calc.sin(a)), radius: 0.15, fill: white, stroke: (paint: col, thickness: 0.8pt))
    line((R * calc.cos(a), R * calc.sin(a)), (R * calc.cos(a), R * calc.sin(a) + 0.11), stroke: (paint: col, thickness: 0.7pt))
  }
  // N 番
  circle((R + 0.42, 0), radius: 0.15, fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
  line((R + 0.42, 0), (R + 0.42, 0.11), stroke: (paint: c.orange, thickness: 0.7pt))
  content((R + 0.66, 0), anchor: "west", lab(size: 8pt, fill: c.orange)[$N$ 番（0番と同じ場所）])
  content((R - 0.24, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[0番])
  content(((R + 0.25) * calc.cos(30deg), (R + 0.25) * calc.sin(30deg)), anchor: "west", lab(size: 8pt)[1番])
  content(((R + 0.25) * calc.cos(60deg), (R + 0.25) * calc.sin(60deg)), anchor: "south-west", lab(size: 8pt)[2番])
  // 速度
  let p = (R * calc.cos(120deg), R * calc.sin(120deg))
  let q = (p.at(0) - 1.15 * calc.sin(120deg), p.at(1) + 1.15 * calc.cos(120deg))
  arr(p, q, color: c.red, w: 1.1pt)
  content((q.at(0) - 0.08, q.at(1)), anchor: "east", lab(size: 8pt, fill: c.red)[速さ $V$])
})

#problem([1], level: "hatten", title: [輪にそって、時計をそろえる], fuda: "29-2, 29-3, 29-4, 4-4", time: [80分], types: ([見積もり], [説明]))[
  慣性系 S で、半径 $R$ の細い輪が、S に止まった中心のまわりを一定の角速度で回っています。輪の速さは、どこでも $V$ です。輪には、同じ作りの時計が、すきまなく並べて取りつけてあります（図1）。

  時計の進み方は、その瞬間の速さだけで決まります。となりあう2つの時計はとても近いので、短い時間のあいだは、2つと同じ速度で動く1つの慣性系に、どちらも止まっているとみなせます。真空中の光の速さを $c$ とし、数値が要るときは $c = 3.0 times 10^8$~m/s とします。

  #zu([1], fig1, [縁に時計を並べた輪。0番から、回る向きの前へ順に番号をつける。$N$ 番は、1周して0番と同じ場所に取りつけた、別の時計（図では、少し外側にずらして描いた）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　1番を0番に、2番を1番に、…と、となりどうしを、その2つが止まっている慣性系で、光の信号を使ってそろえていきます。$N$ 番までそろえてから、同じ場所にある0番と $N$ 番を見比べると、どちらが、どれだけ遅れていますか。$R$、$V$、$c$ で表しなさい。],
    [(2)　輪にそって、真空の細い管を1周させます。0番の場所から、回る向きと、その逆向きに、同時に短い光のパルスを出します。S では、光は管にそって、どこでも速さ $c$ で進みます。2つのパルスが0番の場所にもどる時刻の差は、0番の時計で測るといくらですか。輪の上の人は、「どの場所で測っても、光の速さは、どちらの向きにも $c$ だった」と言います。それなのに差が出るわけを、(1) と結びつけて説明しなさい。],
    [(3)　地球の中心と一緒に動き、自転しない座標系を、慣性系とみなします。赤道（半径 $R = 6.4 times 10^6$~m）の地面は、この系で、東向きに $V = 465$~m/s で動いています。時計を積んだ2機の飛行機が、空港の時計と合わせて出発し、地面に対して同じ速さ $w = 250$~m/s で、東回りと西回りに1機ずつ、赤道を1周してもどります。もどったとき、それぞれの時計は、空港の時計に比べて、どれだけ進んでいますか、または遅れていますか。2機の時計の差は、$w$ を変えるとどうなりますか。その理由も、(1) を使って説明しなさい。飛行機の高さは $R$ に比べて無視し、速さの効果だけを考えます（重力による効果は2機で等しいので、2機の差には入りません）。],
  )
]
