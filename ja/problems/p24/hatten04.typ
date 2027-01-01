#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題7.3 と到達テスト7 は、表皮の深さよりずっと厚い金属の面での反射と熱。ここは、表皮の深さよりずっと薄い膜を面電流とみて、反射・透過・吸収を求め、鏡と組み合わせて反射も透過もない壁を作る。例題「レンズの反射防止膜」は反射を透過に回すが、ここは熱に回す。

// 図1：(a) 膜だけ。(b) 膜のうしろ、距離 D に完全導体の板
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.05
  let film(x) = {
    rect((x - 0.05, -H), (x + 0.05, H), fill: c.orange, stroke: none)
  }
  // (a)
  film(0)
  arr((-2.1, 0.55), (-0.2, 0.55), color: c.red, w: 1.0pt, s: 0.45)
  arr((-0.2, 0.0), (-1.7, 0.0), color: c.red, w: 0.8pt, s: 0.4)
  arr((0.2, 0.55), (1.7, 0.55), color: c.red, w: 0.8pt, s: 0.4)
  content((-1.3, 0.62), anchor: "south", lab(size: 8pt, fill: c.red)[入射波])
  content((-1.0, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[反射波])
  content((1.0, 0.62), anchor: "south", lab(size: 8pt, fill: c.red)[透過波])
  content((0, H + 0.06), anchor: "south", lab(size: 8pt, fill: c.orange)[膜（厚さ $s$）])
  arr((0.35, -0.75), (1.15, -0.75), color: c.sub, w: 0.5pt, s: 0.35)
  content((1.2, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, -H - 0.14), anchor: "north", lab(size: 8.5pt)[(a)　膜だけ])
  // (b)
  let ox = 5.8
  film(ox)
  let D = 1.5
  rect((ox + D, -H), (ox + D + 0.32, H), fill: c.line, stroke: none)
  line((ox + D, -H), (ox + D, H), stroke: (paint: c.ink, thickness: 1.2pt))
  arr((ox - 2.1, 0.55), (ox - 0.2, 0.55), color: c.red, w: 1.0pt, s: 0.45)
  arr((ox - 0.2, 0.0), (ox - 1.7, 0.0), color: c.red, w: 0.8pt, s: 0.4)
  content((ox - 1.3, 0.62), anchor: "south", lab(size: 8pt, fill: c.red)[入射波])
  content((ox - 1.0, -0.08), anchor: "north", lab(size: 8pt, fill: c.red)[反射波])
  line((ox + 0.07, -0.6), (ox + D - 0.02, -0.6), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((ox + D / 2, -0.54), anchor: "south", lab(size: 8pt)[$D$])
  content((ox, H + 0.06), anchor: "south", lab(size: 8pt, fill: c.orange)[膜])
  content((ox + D + 0.16, H + 0.06), anchor: "south", lab(size: 8pt)[完全導体の板])
  content((ox + D / 2, -H - 0.14), anchor: "north", lab(size: 8.5pt)[(b)　膜と板])
})

#problem([4], level: "hatten", title: [電波を残らず吸収する壁], fuda: "24-2, 24-4, 24-7, 22-8", time: [75分], types: ([見積もり], [説明]))[
  電波の測定には、壁で電波がはね返らない部屋が要ります。電流の流れるごく薄い膜を使って、電波を残らず吸収する壁を作ります。

  膜は一様で平らで、厚さを $s$、電気伝導度を $sigma$ とします。電波は角振動数 $omega$ で、真空から膜に垂直に当たります。真空の中の波数を $k_0$、波長を $lambda_0$、電磁波のインピーダンスを $Z_0 = 377 thin Omega$、光の速さを $c = 3.00 times 10^8$~m/s とします。$s$ は、膜の物質の表皮の深さ $delta$ よりずっと小さく、膜の中の電場は、厚さの向きに一定とみてかまいません。膜の中では、変位電流は電流よりずっと小さいので無視します。電場の反射の比 $r$ と透過の比 $t$ は、膜の位置での、入射波の電場との比とします。

  #zu([1], fig1, [(a) 薄い膜だけを真空の中に置く。(b) 膜のうしろに、完全導体の板を平行に置く（膜の厚さは大きく描いた）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　膜だけのとき（図1(a)）、反射と透過の比 $r$、$t$ と、入ってきたエネルギーのうち膜が吸収する割合が、1つの数 $g = Z_0 sigma s$ だけで決まることを示し、それぞれを $g$ で表しなさい。膜は、最大で何%を吸収できますか。また、厚さ 0.10 μm の銅の膜（$sigma = 6.0 times 10^7$~S/m）に 10 GHz の電波を当てます。この振動数での銅の表皮の深さは 0.65 μm です。電波の強度の何倍が通りぬけますか。「表皮の深さより薄い金属は、電波をほとんど通す」という考えのどこが誤りか、説明しなさい。],
    [(2)　膜のうしろ、距離 $D$ のところに、完全導体の板を膜と平行に置きます（図1(b)）。膜と板のあいだは真空です。反射が完全に消える $g$ と $D$ を、すべて求めなさい。],
    [(3)　10 GHz の電波を残らず吸収する壁を、$sigma = 1.0 times 10^4$~S/m の炭素の膜（10 GHz での表皮の深さは 50 μm）で作ります。膜の厚さ $s$ と、いちばん小さい $D$ を求めなさい。できた壁に 12 GHz の電波を当てると、強度の何%がはね返りますか（$sigma$ は同じとします。$tan 108 degree approx -3.08$）。また、膜だけでは (1) の割合までしか吸収できないのに、何も吸収しない板を加えると、残らず吸収できるのはなぜですか。電場の重なりと、膜が吸収するエネルギーの、2つの見方から説明しなさい。],
  )
]
