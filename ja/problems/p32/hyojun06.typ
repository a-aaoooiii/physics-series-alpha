#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題5.3 と到達テスト3 は、仕事で動かす冷凍機とヒートポンプ。ここは、仕事ではなく高温の熱で動かす。3つの熱源のクラウジウスの不等式から上限を出し、熱と仕事の値うちの違いを温度で読む。

// 図1：3つの熱源と装置。Q1（炎から）、Q3（冷凍庫から）、部屋へ捨てる熱
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(x, y, w, body, col, coll) = {
    rect((x - w / 2, y - 0.38), (x + w / 2, y + 0.38), fill: coll, stroke: (paint: col, thickness: 1pt), radius: 0.06)
    content((x, y), anchor: "center", lab(size: 8.5pt, fill: col, body))
  }
  bx(-3.7, 0, 2.3, [炎　500 K], c.red, c.red-l)
  bx(3.9, 0, 2.7, [冷凍庫　250 K], c.blue, c.blue-l)
  bx(0, -1.95, 2.6, [部屋　300 K], c.green, c.green-l)
  circle((0, 0), radius: 0.62, fill: white, stroke: (paint: c.ink, thickness: 1.1pt))
  content((0, 0), anchor: "center", lab(size: 8.5pt)[装置])
  arr((-2.5, 0), (-0.7, 0), color: c.red, w: 1.3pt)
  content((-1.6, 0.1), anchor: "south", lab(fill: c.red)[$Q_1$])
  arr((2.5, 0), (0.7, 0), color: c.blue, w: 1.3pt)
  content((1.6, 0.1), anchor: "south", lab(fill: c.blue)[$Q_3$])
  arr((0, -0.68), (0, -1.5), color: c.green, w: 1.3pt)
  content((0.14, -1.06), anchor: "west", lab(size: 8pt, fill: c.green)[捨てる熱])
})

#problem([6], level: "hyojun", title: [火で冷やし、火で暖める], fuda: "32-6, 32-7, 32-8", time: [30分], types: ([説明],))[
  電気のないところで、炎の熱だけを使って冷やす冷凍庫を考えます。装置は、炎で 500 K に保たれた熱源から熱 $Q_1$、250 K の冷凍庫から熱 $Q_3$ を受け取り、300 K の部屋へ熱を捨てます（図1）。これを1サイクルとして、装置は元に戻ります。外との仕事のやりとりはありません。炎、冷凍庫、部屋は、どれも温度の変わらない熱源とみなします。$Q_1$、$Q_3$ は大きさ（正の値）です。

  #zu([1], fig-three, [炎の熱だけで動く冷凍庫。装置は、炎と冷凍庫から熱を受け取り、部屋へ捨てる。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　部屋へ捨てる熱を $Q_1$ と $Q_3$ で表し、クラウジウスの不等式を使って、$Q_3 \/ Q_1$ の上限を求めなさい。],
    [(2)　カルノーサイクルを2つ使うと、(1) の上限にちょうど届く装置が作れます。どの熱源のあいだで、どちら向きに回せばよいかを説明し、$Q_3 \/ Q_1$ を計算して確かめなさい。熱が 250 K の冷凍庫から 300 K の部屋へ移っているのに、クラウジウスの原理に反しない理由も述べなさい。],
    [(3)　冬に、同じ装置で、250 K の外の空気から熱をくみ上げて、300 K の部屋を暖めます。炎の熱 1 J あたり、部屋へ最大で何 J の熱を入れられますか。同じ燃料を部屋の中で燃やす場合と、効率0.40の発電所で電気に変えて、部屋の電気ヒーターで使う場合（発電所が捨てる熱は部屋に届きません）とも比べなさい。1 J をこえる分は、どこから来ますか。],
    [(4)　500 K の熱源を、もっと高い温度 $T_1$ の熱源に取りかえます。$T_1$ を限りなく高くすると、(1) の上限はいくらに近づきますか。その値を、同じ冷凍庫を仕事で動かすときの、仕事 1 J あたりに取り出せる熱の上限と比べ、熱の温度と「値うち」の関係を言葉で説明しなさい。],
  )
]
