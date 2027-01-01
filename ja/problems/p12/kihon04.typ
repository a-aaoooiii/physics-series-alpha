#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本文の最小回転面と確認問題4.3 は、面積の停留から膜の形を出し、面積を計算する。ここは面積を計算せず、第一積分を「軸の向きの力のつり合い」と読み、円筒が例外になる理由（本文では −1 になることだけを示す）を、つり合っていない力の向きで説明する。

// 図1：2つの輪のあいだの膜の断面 y = c cosh(x/c)（c = 1、a = 1）。x で切った断面で、右側の膜が左側を引く力（橙）
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let a = 1.0
  let Y(X) = (calc.exp(X) + calc.exp(-X)) / 2
  let r0 = Y(a)
  let xc = 0.52
  let yc = Y(xc)
  let ps = calc.atan((calc.exp(xc) - calc.exp(-xc)) / 2)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-a * s - 0.8, 0), (a * s + 1.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((a * s + 1.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（軸）])
  curve(X => (X * s, Y(X) * s), -a, a, n: 80, stroke: (paint: c.blue, thickness: 1.3pt))
  curve(X => (X * s, -Y(X) * s), -a, a, n: 80, stroke: (paint: c.blue, thickness: 1.3pt))
  for sg in (-1, 1) {
    circle((sg * a * s, 0), radius: (0.2, r0 * s), stroke: (paint: c.sub.darken(30%), thickness: 1.4pt))
  }
  // 切り口
  line((xc * s, -yc * s - 0.1), (xc * s, 2.05), stroke: (paint: c.red, thickness: 0.9pt, dash: "dotted"))
  content((xc * s, 2.1), anchor: "south", lab(size: 8pt, fill: c.red)[$x$ で切る])
  // 力（膜に沿う）
  let f = 1.35
  for sg in (-1, 1) {
    arr((xc * s, sg * yc * s), (xc * s + f * calc.cos(ps), sg * (yc * s + f * calc.sin(ps))), color: c.orange, w: 1.4pt)
  }
  line((xc * s, yc * s), (xc * s + 1.6, yc * s), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((xc * s, yc * s), start: 0deg, stop: ps, radius: 0.78, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
  content((xc * s + 0.86, yc * s + 0.2), anchor: "west", lab(size: 8pt, fill: c.orange)[$psi$])
  content((xc * s + f * calc.cos(ps) + 0.1, yc * s + f * calc.sin(ps) + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[1 m あたり $tau$])
  line((-0.35 * s, 0), (-0.35 * s, Y(0.35) * s), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.35 * s + 0.08, 0.5 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[$y(x)$])
  content((-a * s - 0.3, r0 * s - 0.1), anchor: "east", lab(size: 8pt, fill: c.sub)[輪])
})

#problem([4], level: "kihon", title: [第一積分は、力のつり合いだった], fuda: "12-4", time: [20分], types: ([説明],))[
  同じ大きさの2つの輪を、共通の軸（$x$ 軸）に垂直に置き、あいだにシャボン膜を張りました（図1）。止まっている膜は、断面 $y(x) > 0$ を軸のまわりに回した形です。

  膜を線に沿って切ると、切り口の両側は、切り口の長さ 1 m あたり $tau$（N/m）の力で引き合います。力の向きは、膜に沿って、切り口に垂直です。$tau$ は膜の表と裏の2つの面を合わせた値で、どこでも同じです。膜の重さは無視します。輪は枠だけなので、空気の圧力は膜の内側と外側で同じです。

  #zu([1], fig-k04, [2つの輪のあいだの膜の断面（青）。$x$ で切ったときに、右側の膜が左側の膜を引く力（橙）は、膜に沿っていて、軸の向きと角 $psi$ をなす。])

  $y' = upright(d) y \/ upright(d) x$ とし、膜の断面が軸の向きとなす角を $psi$ とします（$tan psi = y'$）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　軸に垂直な平面で、膜を $x$ で切ります。右側の膜が左側の膜を引く力を、切り口の全体で足すと、軸の向きの成分だけが残ることを説明し、その大きさが $F = 2 pi tau y \/ sqrt(1 + y'^2)$ となることを示しなさい。],
    [(2)　膜を $x_1$ と $x_2$ の2か所で切ったとき、あいだの部分が止まっていることから、$y \/ sqrt(1 + y'^2)$ が、$x$ によらず一定であることを示しなさい。この一定の値を $c$ とすると、$c$ は膜のどこの半径ですか。また、$tau = 0.050$~N/m、$c = 1.0$~cm のとき、1つの輪が膜から受ける力の、軸の向きの成分の大きさを求めなさい。],
    [(3)　円筒 $y = r_0$（一定）も、(2) の関係を満たします。ところが、膜の面積が停留する条件（オイラー-ラグランジュ方程式）は、整理すると $y y'' = 1 + y'^2$ です（使ってかまいません）。円筒がこれを満たさないことを確かめなさい。また、円筒の膜でつり合っていないのはどの向きの力かを、軸のまわりを回る向きに引き合う力を考えて説明しなさい。(2) の関係だけでは、それに気づけない理由も答えなさい。],
  )
]
