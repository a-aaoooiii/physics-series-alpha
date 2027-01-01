#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左は慣性系、右は地面の座標系。力（矢の長さは割合どおりではない）と、中心向きの加速度
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let scene(ox, name, forces, acc, spd) = {
    // 地面の弧（赤道の一部）
    line(..range(0, 25).map(i => { let a = 60deg + 2.5deg * i; (ox + 4.2 * calc.cos(a), -4.2 + 4.2 * calc.sin(a)) }), stroke: (paint: c.ink, thickness: 1pt))
    circle((ox, 0.22), radius: 0.2, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
    for (x, y0, y1, col, t, dash) in forces {
      line((ox + x, y0), (ox + x, y1), stroke: (paint: col, thickness: 1.2pt, dash: dash), mark: (end: "stealth", fill: col, scale: 0.45))
      let up = y1 > y0
      content((ox + x, y1 + if up { 0.06 } else { -0.06 }), anchor: if up { "south" } else { "north" }, lab(size: 8pt, fill: col, t))
    }
    // 速さ
    arr((ox - 0.25, 0.22), (ox - 1.25, 0.22), color: c.orange, w: 1.1pt)
    content((ox - 1.3, 0.24), anchor: "east", lab(size: 8pt, fill: c.orange, spd))
    // 加速度
    arr((ox - 0.95, -0.55), (ox - 0.95, -1.35), color: c.green, w: 1pt)
    content((ox - 1.05, -1.0), anchor: "east", lab(size: 8pt, fill: c.green, acc))
    content((ox, -2.15), anchor: "north", lab(name))
  }
  scene(0, [慣性系], ((0, 0.42, 1.5, c.blue, [$N$], "solid"), (0, 0.02, -1.5, c.red, [$m g_0$], "solid")), [$(omega R + v)^2 \/ R$], [$omega R + v$])
  scene(6.8, [地面の座標系], ((0, 0.42, 1.5, c.blue, [$N$], "solid"), (0, 0.02, -1.5, c.red, [$m g_0$], "solid"), (0.75, 0.42, 1.25, c.purple, [$m omega^2 R$], "dashed"), (1.75, 0.42, 1.25, c.purple, [$2 m omega v$], "dashed")), [$v^2 \/ R$], [$v$])
})

#solution([8], level: "kihon", title: [東へ飛ぶ人、西へ飛ぶ人：コリオリ力の「2」を円運動から読む], display: [東へ飛ぶ人、西へ飛ぶ人：\ コリオリ力の「2」を円運動から読む], aim: [同じ運動を慣性系と回転座標系で書き、2つの式を項ごとに見比べて、コリオリ力が何を表しているかを読むこと。], fuda: "7-7, 7-8", back: [第7節の回転座標系の運動方程式、第8節の地球の角速度ベクトルとコリオリ力の成分])[
  #plan[どちらの立場でも、人は地球の中心のまわりに円を描くので、「中心向きの力の和 = 質量 × 中心向きの加速度」を書きます。慣性系では、自転の速さと地面に対する速さを足した速さで回ります。地面の座標系では速さが $v$ だけになり、かわりに2つの慣性力が加わります。(1) の2乗を開くと、2つの式を1項ずつ比べられます。]
  #solve[
    #strong[(1)]　赤道の地面は、慣性系から見ると東へ速さ $omega R$ で動いています。人は地面に対してさらに東へ $v$ で動くので、慣性系から見た速さは $omega R + v$ です。

    人は、半径 $R$ の円を一定の速さで回るので、中心向きの加速度は $(omega R + v)^2 \/ R$ です。中心向きの力は $m g_0$、中心から遠ざかる向きの力は $N$ なので（図2の左）、運動方程式と $N$ は次のとおりです。
    $ m (omega R + v)^2 / R = m g_0 - N quad "より" quad N = m g_0 - m (omega R + v)^2 / R $
    #kotae[速さは $omega R + v$。$N = m g_0 - m (omega R + v)^2 \/ R$。]

    #strong[(2)]　地面の座標系では、人は同じ円を速さ $v$ で回っているので、中心向きの加速度は $v^2 \/ R$ です。力には、2つの慣性力が加わります（図2の右）。
    - 遠心力：軸から遠ざかる向き。赤道では真上向きで、大きさ $m omega^2 R$
    - コリオリ力：赤道では $bold(omega)$ は真北、$bold(v)'$ は東を向く。東を $x$、北を $y$、上を $z$ とすると、$bold(omega) times bold(v)' = (0, omega, 0) times (v, 0, 0) = (0, 0, -omega v)$ なので、$-2 m bold(omega) times bold(v)'$ は真上向きで、大きさ $2 m omega v$

    中心向きを正として、運動方程式は次のとおりです。
    $ m v^2 / R = m g_0 - N - m omega^2 R - 2 m omega v $
    $N$ について解くと
    $ N = m g_0 - m omega^2 R - 2 m omega v - m v^2 / R $
    です。一方、(1) の2乗を開くと $(omega R + v)^2 = omega^2 R^2 + 2 omega R v + v^2$ なので、$R$ で割って $m$ をかけると、同じ3つの項が出ます。2つの立場の $N$ は一致します。

    1項ずつ比べると、$m omega^2 R$ が遠心力、$2 m omega v$ がコリオリ力、$m v^2 \/ R$ が地面の座標系で見た円運動の分です。コリオリ力の「2」は、2乗を開いたときの、$omega R$ と $v$ をかけた項の「2」です。自転の速さと地面に対する速さは、足してから2乗するので、2つが組み合わさった項が、2倍で現れるのです。
    #kotae[$N = m g_0 - m omega^2 R - 2 m omega v - m v^2 \/ R$ で、(1) と一致する。「2」は、$(omega R + v)^2$ を開いたときの交差の項 $2 omega R v$ の2。]

    #strong[(3)]　地面に止まっているときは、$v = 0$ とした $N = m g_0 - m omega^2 R$ です。東へ飛ぶときの $N$ は、これより $m (2 omega v + v^2 \/ R)$ だけ小さくなります。数を入れると、次の値になります。
    $ 2 omega v &= 2 times 7.29 times 10^(-5) times 250 approx 0.0365 space "m/s"^2 \
      v^2 / R &= 250^2 / (6.37 times 10^6) approx 0.0098 space "m/s"^2 $
    東へ飛ぶときは $60 times (0.0365 + 0.0098) approx 2.8$~N 小さくなります。

    西へ飛ぶときは、(2) の式で $v$ を $-v$ にかえます。コリオリ力の項は符号が変わり、$v^2 \/ R$ の項は変わりません。$N$ は $60 times (0.0365 - 0.0098) approx 1.6$~N だけ大きくなります。

    $N = m g_0$ になるのは、(1) から $omega R + v = 0$ のとき、つまり西へ
    $ omega R = 7.29 times 10^(-5) times 6.37 times 10^6 approx 464 "m/s" $
    で動くときです。自転で東へ動く分をちょうど打ち消すので、慣性系から見ると、人は止まっています。円を描いていないので、支える力は、重力とちょうどつり合います。
    #kotae[東向きは 2.8 N 小さく、西向きは 1.6 N 大きい。$N = m g_0$ になるのは、西へ 464 m/s で動くときで、慣性系から見ると止まっている。]
  ]
  #zu([2], fig-k08a, [同じ人を、慣性系（左）と地面の座標系（右）から見た図。破線は慣性力、緑は中心向きの加速度。右の2つの慣性力と小さい加速度を合わせると、左の大きい加速度1つと同じはたらきになる。矢印の長さは、大きさの割合を表さない。])
  #verify(
    limit: [$omega = 0$（自転がない）なら、2つの慣性力は消えて $N = m g_0 - m v^2 \/ R$ となり、円い丘の頂上を速さ $v$ でこえるときの、ふつうの円運動の式に戻ります。],
    number: [止まっている人でも、遠心力で $60 times omega^2 R = 60 times 0.0339 approx 2.0$~N だけ軽くなっています。東へ 250 m/s で動くと、その上にさらに 2.8 N 軽くなります。60 kg の人にはたらく重力はおよそ 590 N なので、変化は 0.5% ほどで、体では気づきません。],
  )
  #pitfall[
    - 「赤道では、コリオリ力ははたらかない」→水平に動く物体で0になるのは、コリオリ力の水平な成分だけです。東西に動く物体には、鉛直な向きに $2 m omega v$ がはたらきます。→(2) でコリオリ力を0にすると、(1) を開いた式の $2 m omega v$ が余るので気づけます。
    - 地面の座標系で、円運動の加速度 $v^2 \/ R$ を忘れる→地面に沿って水平に進む人も、地球の丸みに沿って円を描いています。→忘れると、東で 2.2 N 軽く、西で 2.2 N 重くなり、(1) から出した 2.8 N・1.6 N と合いません。
    - 慣性系の式に、遠心力も加える→遠心力は、回る座標系で書くときにだけ加えるものです。→西へ 464 m/s で動いて慣性系で止まっている人の $N$ が、$m g_0$ より小さくなってしまい、つり合いと合わないので気づけます。
  ]
  #further[赤道のほかの緯度 $lambda$ では、上向きのコリオリ力は $2 m omega v cos lambda$ になり、残りの分は水平に、南へ向かってはたらきます（北半球で東へ動くとき）。船の上で重力を精密に測るときには、船の東西の速さの分を、この式で差し引きます。]
]
