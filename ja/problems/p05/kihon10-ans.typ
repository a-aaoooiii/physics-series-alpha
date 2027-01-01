#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：速度の数直線を3段に並べる（1 m/s を 0.85 cm）。矢印は0から速度の値まで。
// 上：床から見た前（5、−5、V = 1）。中：重心から見た前（4、−6、破線）とあと（−2、3、実線）。下：床から見たあと（−1、4、V = 1）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 0.85
  let axis(y, ticks) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-6.6 * S, y), (5.9 * S, y), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y - 0.1), (0, y + 0.1), stroke: (paint: c.ink, thickness: 0.8pt))
    content((0, y - 0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
  }
  // 速度 v の矢印。h は数直線からの高さ
  let vel(y, h, v, col, body, dash: "solid") = {
    line((0, y + h), (v * S, y + h), stroke: (paint: col, thickness: 1.5pt, dash: dash), mark: (end: "stealth", fill: col, scale: 0.55))
    content((v * S + (if v > 0 { 0.08 } else { -0.08 }), y + h), anchor: if v > 0 { "west" } else { "east" }, lab(fill: col, body))
  }
  let vmark(y) = {
    line((S, y - 0.14), (S, y + 0.95), stroke: (paint: c.purple, thickness: 0.8pt, dash: "dotted"))
    content((S, y - 0.16), anchor: "north", lab(size: 8pt, fill: c.purple)[$V = 1.0$])
  }
  let head(y, body) = content((-6.6 * S, y + 1.25), anchor: "west", lab(body))
  let (y1, y2, y3) = (0, -2.9, -5.8)
  head(y1, [床から見た、衝突の前])
  axis(y1, ()); vmark(y1)
  vel(y1, 0.62, 5, c.blue, [A　5.0])
  vel(y1, 0.3, -5, c.orange, [B　$-5.0$])
  head(y2, [重心から見た、衝突の前（破線）とあと（実線）])
  axis(y2, ())
  vel(y2, 0.86, 4, c.blue, [$u_A = 4.0$], dash: "dashed")
  vel(y2, 0.62, -2, c.blue, [$w_A = -2.0$])
  vel(y2, 0.3, -6, c.orange, [], dash: "dashed")
  content((-6 * S + 0.1, y2 - 0.14), anchor: "north", lab(fill: c.orange)[$u_B = -6.0$])
  vel(y2, 0.3, 3, c.orange, [$w_B = 3.0$])
  head(y3, [床から見た、衝突のあと])
  axis(y3, ()); vmark(y3)
  vel(y3, 0.62, -1, c.blue, [A　$-1.0$])
  vel(y3, 0.3, 4, c.orange, [B　4.0])
  // 段のあいだの操作
  arr((5.4 * S, y1 - 0.75), (5.4 * S, y1 - 1.45), color: c.purple, w: 0.9pt)
  content((5.4 * S - 0.12, y1 - 1.1), anchor: "east", lab(size: 8pt, fill: c.purple)[$V$ を引く])
  arr((5.4 * S, y2 - 0.75), (5.4 * S, y2 - 1.45), color: c.purple, w: 0.9pt)
  content((5.4 * S - 0.12, y2 - 1.1), anchor: "east", lab(size: 8pt, fill: c.purple)[$V$ を足す])
})

#solution([10], level: "kihon", title: [重心から見て、折り返して、もどす], aim: [衝突を重心から見ると、速度が $-e$ 倍になるだけの単純な形になること。その見方で、連立方程式を解かずにあとの速度を出すこと。], fuda: "5-2, 5-10", back: [第2節の反発係数の定義、第10節の重心から見た速度と、運動エネルギーの分け方])[
  #plan[重心の速度は、衝突の前後で変わりません（運動量の和が保存されるため）。そこで、両方の速度から $V$ を引いて重心から見ると、運動量の和はいつも0です。このとき、2つの速度の比はいつも決まっているので、反発係数の式だけで、あとの速度が決まります。最後に $V$ を足して、床から見た速度に戻します。]
  #solve[
    #strong[(1)]　運動量の和を全質量で割って
    $ V = (3.0 times 5.0 + 2.0 times (-5.0)) / (3.0 + 2.0) = 5.0 / 5.0 = 1.0 "m/s" $
    です。重心から見た速度は $u_A = 5.0 - 1.0 = 4.0$~m/s、$u_B = -5.0 - 1.0 = -6.0$~m/s です。運動量の和は $3.0 times 4.0 + 2.0 times (-6.0) = 0$ です。
    #kotae[$V = 1.0$~m/s（右向き）、$u_A = 4.0$~m/s、$u_B = -6.0$~m/s。運動量の和は0。]

    #strong[(2)]　水平の外力がないので、$V$ は衝突の前後で変わりません。だから、重心から見た運動量の和は、前もあとも0です。
    $ 3.0 u_A + 2.0 u_B = 0, quad 3.0 w_A + 2.0 w_B = 0 $
    ここから $u_B = -1.5 u_A$、$w_B = -1.5 w_A$ です。2台の速度の差は、床から見ても重心から見ても同じです（$V$ は引き算で消えます）。だから、反発係数の定義は、重心から見た速度でも $w_A - w_B = -e (u_A - u_B)$ です。上の2つの関係を入れると、次のようになります。
    $ 2.5 w_A = -e times 2.5 u_A quad "より" quad w_A = -e u_A $
    $w_B = -1.5 w_A = -e (-1.5 u_A) = -e u_B$ も成り立ちます。

    $e = 0.50$ を入れると $w_A = -2.0$~m/s、$w_B = 3.0$~m/s です。$V = 1.0$~m/s を足して、床から見た速度に戻すと、A は $-2.0 + 1.0 = -1.0$~m/s、B は $3.0 + 1.0 = 4.0$~m/s です（図1）。
    #kotae[A は左へ 1.0 m/s、B は右へ 4.0 m/s。数直線は図1。]

    #zu([1], fig-k10, [速度の数直線（単位は m/s）。A が青、B が橙。$V$ を引いて重心から見ると、衝突は、どちらの矢印も逆向きにして 0.50 倍にするだけ。$V$ を足すと、床から見たあとの速度になる。])

    #strong[(3)]　重心の運動の部分は $(1 \/ 2) times 5.0 times 1.0^2 = 2.5$~J で、前もあとも同じです。重心から見た運動の部分は、次のとおりです。
    $ "前：" quad 1 / 2 times 3.0 times 4.0^2 + 1 / 2 times 2.0 times 6.0^2 = 24 + 36 = 60 "J" $
    $ "あと：" quad 1 / 2 times 3.0 times 2.0^2 + 1 / 2 times 2.0 times 3.0^2 = 6.0 + 9.0 = 15 "J" $
    重心から見た速度がどちらも $-e$ 倍になるので、この部分は $e^2 = 0.25$ 倍になっています。
    #kotae[前は $2.5 + 60 = 62.5$~J、あとは $2.5 + 15 = 17.5$~J。失われたのは 45 J。]
  ]
  #verify(
    limit: [$e = 1$ なら、重心から見た速度は向きだけが変わり、運動エネルギーは失われません。$e = 0$ なら、重心から見た速度は0になり、2台は重心の速度 1.0 m/s でいっしょに動きます。弾性衝突と、くっつく衝突の、知っている結果に戻ります。],
    number: [床から見た値で確かめます。運動量の和は、前が $15 - 10$、あとが $-3.0 + 8.0$ で、どちらも 5.0 kg·m/s です。運動エネルギーは、前が $37.5 + 25 = 62.5$~J、あとが $1.5 + 16 = 17.5$~J で、(3) と一致します。],
  )
  #pitfall[
    - 床から見た速度を、そのまま $-e$ 倍して、A を $-2.5$~m/s、B を $+2.5$~m/s とする→$-e$ 倍になるのは、重心から見た速度だけです。→運動量の和が $-7.5 + 5.0 = -2.5$~kg·m/s になり、はじめの 5.0 kg·m/s と合いません。
    - 運動エネルギーの和が全部 $e^2$ 倍になるとして、$62.5 times 0.25 approx 15.6$~J が残るとする→重心の運動の 2.5 J は、衝突で変わりません。→あとの速度から計算した 17.5 J と合いません。
  ]
  #further[平面の上の衝突でも、重心から見た運動量の和はいつも0なので、2つの物体は、いつも反対向きに動きます。弾性衝突なら、重心から見た速さはどちらも変わらず、向きだけが変わります。小さな粒子の衝突は、この見方で調べます（第7巻第9節「散乱と断面積」）。]
]
