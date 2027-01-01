#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.3（シーソー）は1段のつり合い、確認問題8.1〜8.3 は1つの物体の重心。ここは何段もの重心の条件を順につなぎ、その和を面積ではさんで、要る枚数の上下を見積もる。

// 図1：机のふちから外へずらして積んだ3枚の板。d_k は、上から k 枚目の板が、すぐ下のもののふちから出ている長さ
#let fig-stack = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 4.0
  let h = 0.36
  // 机
  rect((-5.2, -1.0), (0, 0), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((-3.9, -0.5), lab[机])
  // 板（下から 3、2、1）。右端の位置
  let r3 = 0.55
  let r2 = r3 + 0.85
  let r1 = r2 + 1.5
  for (k, r, col, coll) in ((3, r3, c.green, c.green-l), (2, r2, c.orange, c.orange-l), (1, r1, c.blue, c.blue-l)) {
    let y = (3 - k) * h
    rect((r - L, y), (r, y + h), fill: coll, stroke: (paint: col, thickness: 0.9pt))
    content((r - L + 0.7, y + h / 2), lab(size: 8pt, fill: col)[#k 枚目])
  }
  // 出ている長さ
  let dim(x0, x1, y, t) = {
    line((x0, y), (x1, y), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
    content(((x0 + x1) / 2, y - 0.08), anchor: "north", lab[#t])
  }
  let g = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  line((r3, 0), (r3, -0.5), stroke: g)
  line((r2, h), (r2, -0.5), stroke: g)
  line((r1, 2 * h), (r1, -0.5), stroke: g)
  dim(0, r3, -0.32, $d_3$)
  dim(r3, r2, -0.32, $d_2$)
  dim(r2, r1, -0.32, $d_1$)
  // 板の長さ
  line((r1 - L, 3 * h + 0.18), (r1, 3 * h + 0.18), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
  content((r1 - L / 2, 3 * h + 0.24), anchor: "south", lab[$ell$])
})

#problem([8], level: "hyojun", title: [板を積んで、机の外へ], fuda: "5-4, 5-8", time: [40分], types: ([見積もり], [説明]))[
  長さ $ell$ の一様な板を、机のふちから外へ少しずつずらしながら積みます。板はどれも同じもので、曲がらず、すべりません。板は上から順に1枚目、2枚目、…と数えます。上から $k$ 枚目の板の右のふちが、すぐ下の板（いちばん下の板では机）の右のふちより外に出ている長さを $d_k$ とします（図1）。

  #zu([1], fig-stack, [3枚を積んだ例。$d_1$、$d_2$、$d_3$ は、それぞれの板がすぐ下のもののふちから出ている長さ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　上から $k$ 枚の板をひとまとまりと見て、それをのせている板（または机）の右のふちを P とします。ひとまとまりの板の各部分にはたらく重力の、P のまわりのトルクの和は、重心に全質量が集まったときのトルクと同じになることを示しなさい。また、ひとまとまりが P で傾いて落ちないための条件を、重心の位置で答え、その理由を説明しなさい。],
    [(2)　どの段でも、落ちないぎりぎりまでずらします（重心がちょうど P の真上にあるときを、ぎりぎりとします）。$d_k = ell \/ (2 k)$ となることを示しなさい。また、4枚積んだとき、いちばん上の板の右のふちは机のふちからどれだけ外に出ますか。いちばん上の板は、全体が机の外に出ていますか。],
    [(3)　$n$ 枚積むと、机のふちから $(ell \/ 2)(1 + 1 \/ 2 + 1 \/ 3 + dots.c + 1 \/ n)$ だけ外に出ます。かっこの中の和を $H_n$ とします。$y = 1 \/ x$ のグラフの下の面積とくらべて、$n >= 2$ のときに
      $ ln (n + 1) < H_n < 1 + ln n $
      が成り立つことを示しなさい。また、机のふちから $2 ell$ だけ外に出すには、少なくとも何枚要ると言えますか。何枚あれば足りると言えますか。$ee^3 approx 20.1$、$ee^4 approx 54.6$ とします。],
    [(4)　板の枚数に限りがなければ、いくらでも遠くへ出せますか。また、$10 ell$ だけ外に出すのに要る枚数を、(3) と同じように上下からはさみなさい。板の厚さが 1 cm なら、高さはどれくらいになりますか。$ee^19 approx 1.78 times 10^8$、$ee^20 approx 4.85 times 10^8$ とします。],
  )
]
