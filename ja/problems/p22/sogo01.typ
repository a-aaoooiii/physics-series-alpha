#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題「どれくらいの力か」は板を横に引きこむ力、第8節の例題・確認問題8.2・到達テスト8(3) は、すき間が1つの鉄の輪の磁場の大きさまで。第20巻 第6節の例題は、2つの場のエネルギー密度を比べるだけ。ここは、板を引き上げる2つの装置の力を、電荷と仮想仕事、インダクタンスから求めて比べ、桁の違いを、原子1個あたりの分極と磁化までたどる。

// 図1：左 電場の装置（電極・膜・すき間・導体の板）。右 磁場の装置（コの字の鉄心・導線・すき間・鉄の板）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let metal = c.sub.lighten(55%)
  let dim(x, y0, y1, t, side: "west") = {
    line((x, y0), (x, y1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.28))
    content((x + if side == "west" { 0.08 } else { -0.08 }, (y0 + y1) / 2), anchor: side, lab(size: 8pt, t))
  }
  // 左：電場の装置
  rect((0, 2.3), (3.8, 2.75), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  rect((0, 1.75), (3.8, 2.3), fill: c.green.lighten(75%), stroke: (paint: c.green, thickness: 0.7pt))
  rect((0, 0.65), (3.8, 1.1), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  content((1.9, 2.525), anchor: "center", lab(size: 8pt)[電極])
  content((1.9, 2.025), anchor: "center", lab(size: 8pt, fill: c.green)[膜（比誘電率 $epsilon_upright(r)$）])
  content((1.9, 1.425), anchor: "center", lab(size: 8pt, fill: c.sub)[空気])
  content((1.9, 0.875), anchor: "center", lab(size: 8pt)[導体の板])
  dim(4.0, 1.75, 2.3, [$t$])
  dim(4.0, 1.1, 1.75, [$g$])
  content((1.9, 0.2), anchor: "north", lab(size: 8.5pt)[電場の装置])
  // 右：磁場の装置
  let ox = 6.3
  let w = 0.75
  let W = 3.8
  line((ox, 1.45), (ox, 3.6), (ox + W, 3.6), (ox + W, 1.45), (ox + W - w, 1.45), (ox + W - w, 2.85), (ox + w, 2.85), (ox + w, 1.45), close: true, fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  rect((ox, 0.4), (ox + W, 1.1), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
  // 巻き線
  for k in range(7) {
    let x = ox + 1.15 + 0.25 * k
    line((x, 2.76), (x + 0.1, 3.69), stroke: (paint: c.orange, thickness: 1.5pt))
  }
  content((ox + W / 2, 3.76), anchor: "south", lab(size: 8pt, fill: c.orange)[導線（$N$ 回、電流 $I$）])
  content((ox + W / 2, 0.75), anchor: "center", lab(size: 8pt)[鉄の板])
  content((ox + W / 2, 2.1), anchor: "center", lab(size: 8pt)[鉄心])
  line((ox + W / 2 + 0.4, 2.1), (ox + W - w / 2, 2.1), stroke: (paint: c.sub, thickness: 0.4pt))
  dim(ox + W + 0.2, 1.1, 1.45, [$g$])
  content((ox + W / 2, 0.2), anchor: "north", lab(size: 8.5pt)[磁場の装置])
})

#problem([1], level: "sogo", title: [電場で引くか、磁場で引くか], fuda: "22", secs: "22-1, 22-2, 22-3, 22-4, 22-5, 22-6, 22-7, 22-8", time: [120分], types: ([見積もり], [説明]))[
  下に置いた板を引き上げる、2つの装置を比べます（図1）。端の効果と、装置の外へもれる場は無視します。空気の比誘電率と比透磁率は1とします。

  - #strong[電場の装置]：平らな電極の下の面に、厚さ $t$、比誘電率 $epsilon_upright(r)$ の、電気を通さない膜をはります。その下に、空気のすき間 $g$ をあけて、導体の板を平行に置きます。向かい合う面積は $2 A$ です。電極のポテンシャルを、板より $V$ だけ高くします。膜の表面に自由な電荷はありません。
  - #strong[磁場の装置]：コの字の形の鉄心に導線を $N$ 回巻き、電流 $I$ を流します。下を向いた2つの端（面積 $A$ ずつ）から $g$ だけあけて、鉄の板を置きます。磁場は、鉄心、すき間、鉄の板、もう1つのすき間を通って1周します。鉄の中の道のりは、板の中も合わせて $ell$、断面積はどこでも $A$ です。鉄は線形とみなし、比透磁率を $mu_upright(r)$ とします。

  #zu([1], fig1, [2つの装置を横から見た図。どちらも、板と向かい合う面積の合計は $2 A$。すき間と膜の厚さは、大きく描いてある。])

  数値が要るときは、次の値を使います。電気素量は $e = 1.6 times 10^(-19)$~C、重力加速度は $9.8 space "m/s"^2$ とします。
  $ A = 1.0 times 10^(-3) space "m"^2, quad g = 0.50 "mm", quad ell = 0.40 "m", quad mu_upright(r) = 2000 $
  $ epsilon_0 = 8.85 times 10^(-12) "C/(V·m)", quad mu_0 = 4 pi times 10^(-7) "T·m/A", quad 1 / sqrt(epsilon_0 mu_0) = 3.0 times 10^8 "m/s" $

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電場の装置で、すき間の電場の大きさが $E_upright(g) = V \/ (g + t \/ epsilon_upright(r))$、膜の中の電場の大きさがその $1 \/ epsilon_upright(r)$ 倍であることを示しなさい。],
    [(2)　電極・膜・板の表面に現れる、自由な電荷と分極電荷を図に描きなさい。それを使って、板が引かれる力の大きさが、面積あたり $epsilon_0 E_upright(g)^2 \/ 2$ であることを示しなさい。膜の分極電荷が、板を引く力に加わらない理由も説明しなさい。],
    [(3)　(2) の力を、ポテンシャルの差を一定に保つ場合と、電荷を一定に保つ場合の、2通りのエネルギーの計算で確かめなさい。],
    [(4)　すき間の空気は、電場が $3.0 times 10^6$~V/m をこえると放電します。電場の装置が板を引く力は、最大で何 N ですか。また、このとき膜の分極の大きさは $epsilon_0 E_upright(g)$ をこえないことを示し、膜の中の原子の数を 1 m³ あたり $1.0 times 10^29$ 個として、原子1個あたり電気量 $e$ の電荷が何 m ずれたことになるか、その上限を見積もりなさい。],
    [(5)　磁場の装置で、すき間の磁場の大きさが $B = mu_0 N I \/ (2 g + ell \/ mu_upright(r))$ であることを示しなさい。また、磁場の通り道を1周するとき、$B$ と $H$ の大きさがどう変わるかを、道のりを横軸にとったグラフの形で描きなさい。],
    [(6)　導線のコイルの自己インダクタンスを求め、板が引かれる力の大きさが、面積あたり $B^2 \/ (2 mu_0)$ であることを、電流を一定に保つ場合と、磁束を一定に保つ場合の、2通りのエネルギーの計算で示しなさい。],
    [(7)　$B = 1.5$~T のとき、鉄の板を引く力と、要る $N I$ を求めなさい。また、鉄の磁化の大きさを求め、鉄の原子の数を 1 m³ あたり $8.5 times 10^28$ 個として、原子1個あたりの磁気モーメントを求めなさい。それを、原子の中を円運動する電子1個の磁気モーメントの目安 $10^(-23) space "A·m"^2$ と比べなさい。],
    [(8)　(7) の力は、(4) の力の何倍ですか。電場の装置で (7) と同じ力を出すには、すき間の電場をいくらにしなければなりませんか。重い物を持ち上げる装置に磁場が使われる理由を、分極と磁化のしくみの違いを入れて説明しなさい。],
  )
]
