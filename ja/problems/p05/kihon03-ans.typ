#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：半円の弧の上の5つの質点（1 m を 8 cm。半径 0.40 m が 3.2 cm）。原点は弧の中心。
// 重心は中心から (1 + √2) r / 5 の高さ。重心が最高点 1.90 m のとき、上端は 2.107 m、バー 2.00 m は重心の 0.10 m 上
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 8.0
  let r = 0.40 * S
  let yg = (1 + calc.sqrt(2)) * r / 5
  let ybar = yg + 0.10 * S
  // 高さの線（右側に高さの値）
  let hl(y, col, dash, body) = {
    line((-r - 0.3, y), (r + 0.55, y), stroke: (paint: col, thickness: 0.6pt, dash: dash))
    content((r + 0.65, y), anchor: "west", lab(fill: col, body))
  }
  hl(r, c.blue, "dotted")[弧の上端　2.11 m]
  hl(yg, c.purple, "dashed")[重心　1.90 m]
  line((-r - 0.3, 0), (r + 0.55, 0), stroke: (paint: c.line, thickness: 0.6pt))
  content((r + 0.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[弧の両端])
  // 弧と質点
  curve(t => (r * calc.cos(t * 1rad), r * calc.sin(t * 1rad)), 0, calc.pi, n: 60, stroke: (paint: c.blue, thickness: 1.2pt))
  for k in range(5) {
    let a = k * 45deg
    line((0, 0), (r * calc.cos(a), r * calc.sin(a)), stroke: (paint: c.line, thickness: 0.5pt))
    circle((r * calc.cos(a), r * calc.sin(a)), radius: 0.13, fill: c.blue, stroke: none)
  }
  arc((0.55, 0), start: 0deg, stop: 45deg, radius: 0.55, stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.72, 0.28), anchor: "west", lab(size: 8pt, fill: c.sub)[$45 degree$])
  content((-r / 2 * 1.0, 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$r$])
  // バー（断面）
  circle((0, ybar), radius: 0.11, fill: c.orange, stroke: none)
  content((0.2, ybar), anchor: "west", lab(fill: c.orange)[バー 2.00 m])
  // 重心
  circle((0, yg), radius: 0.13, fill: white, stroke: (paint: c.purple, thickness: 1.4pt))
  content((-0.22, yg + 0.05), anchor: "south-east", lab(fill: c.purple)[G])
})

#solution([3], level: "kihon", title: [バーをこえる体と、バーの下を通る重心], aim: [重心が体の外にくることを計算で確かめること。空中では外力が重力だけなので、体の動かし方では重心の道すじが変わらないことを使うこと。], fuda: "5-3", back: [第3節の重心の定義、重心の運動方程式、質量で重みをつけた変位の和])[
  #plan[(1) は、同じ質量の質点なので、重心の高さは5つの高さの平均です。(2) は、重心が1つの質点のように動くことから、投げ上げの式で高さを求めます。(3) は、引き上げても重心の位置は変わらないので、5つの質点の「高さのずれ」の和が0になることを使います。]
  #solve[
    #strong[(1)]　弧の中心を原点とし、中心を通る水平な線から測った高さを考えます。両端の質点の高さは 0、そのとなりの2つは $r sin 45 degree = r \/ sqrt(2)$、上端の1つは $r$ です。質量がどれも同じなので、重心の高さは5つの平均で
    $ Y = 1 / 5 (0 + r / sqrt(2) + r + r / sqrt(2) + 0) = (1 + sqrt(2)) / 5 r $
    です（$2 \/ sqrt(2) = sqrt(2)$ を使いました）。左右対称なので、重心は弧の中心の真上にあります。上端の高さは $r$ なので、上端から重心までの差は
    $ r - (1 + sqrt(2)) / 5 r = (4 - sqrt(2)) / 5 r = (4 - 1.41) / 5 times 0.40 approx 0.21 "m" $
    です。弧の内側の、体のないところに重心があります（図1）。
    #kotae[重心は弧の上端より $(4 - sqrt(2)) r \/ 5 approx 0.21$~m 下で、体の外にある（図1）。]

    #strong[(2)]　空中で外からはたらく力は重力だけなので、重心は、投げ上げた1つの質点と同じように動きます。速度の鉛直成分が 4.2 m/s から0になるまでに上がる高さは
    $ 4.2^2 / (2 times 9.8) = 17.64 / 19.6 = 0.90 "m" $
    なので、重心のいちばん高い高さは $1.0 + 0.90 = 1.90$~m です。弧の上端は、それより 0.21 m 高い 2.11 m です。

    2.00 m のバーは、重心より 0.10 m 上、弧の上端より 0.11 m 下で、反った体の内側にあります。体の各部分は、自分がバーの真上にくるときだけ、バーより上にあれば十分です。だから、重心がバーの下を通っても、体はバーをこえられます。
    #kotae[重心は 1.90 m（バーより下）、弧の上端は約 2.11 m（バーより上）。]

    #strong[(3)]　引き上げる力は、体の部分どうしがおよぼし合う力（内力）です。外力は、引き上げても引き上げなくても重力だけなので、同じ時刻の重心の位置は、どちらの場合も同じです。

    引き上げなかった場合と比べた、質点 $i$ の高さのずれを $Delta y_i$ とします。重心の高さのずれ $sum_i m_i Delta y_i \/ M$（$M$ は全質量）が0で、質量はどれも同じなので、ずれの和が0になります。残りの3つのずれの平均を $Delta y$ とすると、次のようになります。
    $ 2 times 0.15 + 3 Delta y = 0 quad "より" quad Delta y = -0.10 "m" $
    #kotae[平均で 0.10 m 低くなる。]

    #strong[(4)]　足を引き上げる力は、足と、体のほかの部分とのあいだの内力です。足が上向きに引かれるとき、ほかの部分は、作用反作用の法則から、同じ大きさの力で下向きに引かれます。重心の運動を決めるのは外力だけで、空中の外力は重力だけなので、足を上げても重心の道すじは変わりません。(3) のように、ほかの部分が下がります。空中での体の動かし方で変えられるのは、重心の高さではなく、重心のまわりの体の形です。
    #kotae[足を引き上げる力は内力なので、重心は高くならない。重心の道すじは、踏み切った直後の位置と速度と、外力の重力だけで決まる。]
  ]
  #zu([1], fig-k03, [弧の形の5つの質点（青）と重心 G（紫）。重心がいちばん高いときの高さを右に書いた。バー（橙）は、重心と弧の上端のあいだにある。])
  #verify(
    unit: [重心が上がる高さ（速さの2乗 $div$ 加速度）は、m²/s² を m/s² で割って m です。],
    number: [弧の両端から測った重心の高さは $(1 + 1.41) \/ 5 times 0.40 approx 0.19$~m です。上端から測った 0.21 m と足すと、半径 0.40 m になります。(3) のずれの和は $2 times 0.15 - 3 times 0.10 = 0$ です。],
  )
  #pitfall[
    - (2) で、重心が弧の上端にあると思い、上端も 1.90 m とする→重心は、上端より 0.21 m 下の、体の外にあります。→体のどこも 2.00 m のバーに届かなくなります。(1) の図に重心を描いてあれば、気づけます。
    - (3) で「両端が 0.15 m 上がるので、残りは 0.15 m 下がる」とする→上がるのは2つ、下がるのは3つなので、同じ大きさにはなりません。→ずれの和が $2 times 0.15 - 3 times 0.15 = -0.15$~m となり、空中で重心が 0.03 m 下がったことになってしまいます。
  ]
  #further[体をまっすぐ水平に寝かせた形なら、重心は体の中なので、2.00 m より上げなければバーをこえられません。それには、鉛直の速さが約 4.4 m/s（$4.4^2 approx 2 times 9.8 times 1.0$）は要ります。4.2 m/s でこえられるのは、反った形のおかげです。]
]
