#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「加速する電車の中につるしたおもり」、確認問題6.2・6.3、到達テスト4(3) は、箱の加速度が与えられていて、水平か鉛直に加速する。ここは、摩擦のある坂の運動方程式から加速度を自分で求め、糸の向きが「坂が箱を押す力」の向きと同じになることまで一般化する。

// 図1：傾き 30° の坂をすべり下りる箱と、天井からつるした振り子。坂に垂直な線（破線）を基準にする
#let fig-box = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 30deg
  let d = (calc.cos(th), -calc.sin(th))
  let n = (calc.sin(th), calc.cos(th))
  let L = 6.4
  let top = (0, L * calc.tan(th))
  line((0, 0), (L, 0), top, close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  arc((L, 0), start: 180deg, stop: 180deg - th, radius: 0.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((L - 1.2, 0.3), lab(size: 8.5pt)[$theta$])
  // 坂の上の点 s（上端からの距離）と、坂からの高さ h
  let P(s, h) = (top.at(0) + s * d.at(0) + h * n.at(0), top.at(1) + s * d.at(1) + h * n.at(1))
  line(P(1.9, 0), P(4.5, 0), P(4.5, 2.1), P(1.9, 2.1), close: true, fill: white, stroke: (paint: c.blue, thickness: 1.1pt))
  // つるした点と、坂に垂直な線
  let S = P(3.2, 2.1)
  line(S, P(3.2, -0.55), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content(P(3.2, -0.62), anchor: "north", lab(size: 8pt, fill: c.sub)[坂に垂直な線])
  circle(S, radius: 0.05, fill: c.ink, stroke: none)
  content(P(3.2, 2.17), anchor: "south-west", lab(size: 8pt)[糸をつるした点])
  // すべる向き
  arr(P(4.75, 1.1), P(5.65, 1.1), color: c.green, w: 1.1pt)
  content(P(5.2, 1.22), anchor: "south-west", lab(size: 8pt, fill: c.green)[すべる向き])
})

#problem([5], level: "hyojun", title: [坂をすべる箱の中で、振り子はどちらへ傾くか], display: [坂をすべる箱の中で、\ 振り子はどちらへ傾くか], fuda: "7-6", time: [30分], types: ([作図], [説明]))[
  傾き $theta$ の坂を、箱がすべり下りています（図1）。箱と坂のあいだの動摩擦係数は $mu'$ で、$0 <= mu' <= tan theta$ とします。箱の天井には、長さ $ell$ の軽い糸で、質量 $m$ のおもりがつるしてあります。箱の質量 $M$ は $m$ に比べてとても大きく、おもりが箱の動きにおよぼす影響は無視できます。箱は坂から離れず、向きも変えません。

  #zu([1], fig-box, [坂をすべり下りる箱。糸の傾きは、つるした点を通り坂に垂直な線（破線）から測る。糸とおもりは描いていない。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　おもりが箱に対して止まっているとき、糸は、坂に垂直な線から、坂の下り側と上り側のどちらへ傾いていますか。箱の座標系でおもりにはたらく力を図に描き、傾きの角を $phi$ として $tan phi$ を求めなさい。また、$mu' = 0$ のときと $mu' = tan theta$ のときに、糸はどの向きを向きますか。],
    [(2)　(1) の位置のまわりで、おもりが小さく揺れるときの周期 $T$ は、箱が水平な床に止まっているときの周期 $T_0$ の何倍ですか。$theta$ と $mu'$ で表しなさい。また、$theta = 30 degree$、$mu' = 0.20$ として、糸が鉛直となす角と、$T \/ T_0$ の値を求めなさい。次の値を使ってかまいません。
    $ tan 11.3 degree approx 0.200, quad sqrt(3) approx 1.73, quad sqrt(1.04) approx 1.02, quad sqrt(0.882) approx 0.939 $],
    [(3)　箱に対して止まっているおもりの糸の向きは、坂が箱を押す力（垂直抗力と摩擦力の和）の向きと、いつも同じ直線に沿っています。その理由を、箱の運動方程式から説明しなさい。],
    [(4)　$theta = 30 degree$、$mu' = 0.20$ の同じ坂で、箱を下から勢いよくすべらせ、坂を上へすべっているあいだを考えます。箱に対して止まっているおもりの糸は、坂に垂直な線からどちらへ何度傾いていますか。加速度を計算し直さずに、(3) を使って答えなさい。],
  )
]
