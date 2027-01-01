#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：4つの U の等高線と、U を変えない変換（青）、変える変換（赤）
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.5
  let lev = (paint: c.sub, thickness: 0.8pt)
  let frame(o, name) = {
    let (ox, oy) = o
    let st = (paint: c.line, thickness: 0.6pt)
    line((ox - r - 0.25, oy), (ox + r + 0.3, oy), stroke: st, mark: (end: "stealth", fill: c.line, scale: 0.35))
    line((ox, oy - r - 0.2), (ox, oy + r + 0.25), stroke: st, mark: (end: "stealth", fill: c.line, scale: 0.35))
    content((ox + r + 0.36, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, oy + r + 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    content((ox, oy - r - 0.35), anchor: "north", lab(size: 8.5pt, name))
  }
  // (a) 傾いた平行線。直線に沿う向き (4,-3)/5
  let A = (0, 0)
  frame(A, [(a) 平行な直線])
  let t = (0.8, -0.6)
  let n = (0.6, 0.8)
  for s in (-1.2, -0.4, 0.4, 1.2) {
    line((s * n.at(0) - 1.2 * t.at(0), s * n.at(1) - 1.2 * t.at(1)), (s * n.at(0) + 1.2 * t.at(0), s * n.at(1) + 1.2 * t.at(1)), stroke: lev)
  }
  let p = (0.4 * n.at(0) - 0.35 * t.at(0), 0.4 * n.at(1) - 0.35 * t.at(1))
  circle(p, radius: 0.06, fill: c.blue, stroke: none)
  arr(p, (p.at(0) + 1.1 * t.at(0), p.at(1) + 1.1 * t.at(1)), color: c.blue, w: 1.2pt)
  arr((-1.05 * t.at(0) - 0.4 * n.at(0), -1.05 * t.at(1) - 0.4 * n.at(1)), (-1.05 * t.at(0) + 0.4 * n.at(0), -1.05 * t.at(1) + 0.4 * n.at(1)), color: c.red, w: 0.9pt, s: 0.45)
  // (b) 楕円（横の半径が縦の2倍）。原点のまわりに回すと、別の楕円に移る
  let B = (5.4, 0)
  frame(B, [(b) 楕円])
  for q in (0.5, 1.0, 1.5) {
    line(..range(0, 73).map(i => (B.at(0) + q * calc.cos(5deg * i), 0.5 * q * calc.sin(5deg * i))), stroke: lev)
  }
  circle((B.at(0) + 1.0, 0), radius: 0.06, fill: c.red, stroke: none)
  line(..range(0, 19).map(i => (B.at(0) + calc.cos(2.6deg * i), calc.sin(2.6deg * i))), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  // (c) 点 (a, 0) を中心とする円
  let C = (0, -4.6)
  frame(C, [(c) 点 $(a, 0)$ を中心とする円])
  let ca = 0.45
  for q in (0.5, 0.8, 1.1) {
    circle((C.at(0) + ca, C.at(1)), radius: q, stroke: lev)
  }
  circle((C.at(0) + ca, C.at(1)), radius: 0.045, fill: c.ink, stroke: none)
  content((C.at(0) + ca + 0.02, C.at(1) - 0.12), anchor: "north", lab(size: 8pt)[$a$])
  let pc(d) = (C.at(0) + ca + 1.1 * calc.cos(d), C.at(1) + 1.1 * calc.sin(d))
  circle(pc(25deg), radius: 0.06, fill: c.blue, stroke: none)
  line(..range(0, 21).map(i => pc(25deg + 3.6deg * i)), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  // (d) y 軸に平行な直線。実線：U0（山）、破線：0、点線：-U0（谷）
  let D = (5.4, -4.6)
  frame(D, [(d) $y$ 軸に平行な直線])
  let q = 0.35
  for i in range(-4, 5) {
    let k = calc.rem(calc.abs(i), 4)
    let ds = if k == 0 { none } else if k == 2 { "dotted" } else { "dashed" }
    line((D.at(0) + i * q, D.at(1) - 1.3), (D.at(0) + i * q, D.at(1) + 1.3), stroke: (paint: c.sub, thickness: 0.9pt, dash: ds))
  }
  circle((D.at(0) + q, D.at(1) - 0.75), radius: 0.06, fill: c.blue, stroke: none)
  arr((D.at(0) + q, D.at(1) - 0.7), (D.at(0) + q, D.at(1) + 0.65), color: c.blue, w: 1.2pt)
  arr((D.at(0) + q + 0.05, D.at(1) - 0.75), (D.at(0) + 2 * q + 0.02, D.at(1) - 0.75), color: c.red, w: 0.9pt, s: 0.45)
})

#solution([1], level: "kihon", title: [等高線の地図から、保存量を読む], aim: [等高線の形から $U$ を変えない変換を自分で見つけ、座標を選び直して保存量を書くこと。], fuda: "13-1", back: [第1節の対称性の定義と、循環座標になる座標の選び方])[
  #plan[$U$ を変えない変換は、どの点も、もとと同じ等高線の上へ移します。そこで、まず等高線を描き、図を見ながら変換を探します。運動エネルギーは速さだけで決まるので、一定の距離のずらしでも、一定の角の回転でも変わりません。

  変換が見つかったら、その変換が1つの座標をずらすだけになるように、座標を選び直します。その座標はラグランジアンに含まれない循環座標になるので、対応する一般化運動量が保存量です。]
  #solve[
    #strong[(1)]　$U$ が一定となる式を、そのまま図形として読みます。
    - (a) $3 x + 4 y$ が一定：傾き $-3 \/ 4$ の、平行な直線です。
    - (b) $x^2 + 4 y^2$ が一定：原点を中心とし、$x$ の向きの半径が $y$ の向きの半径の2倍の楕円です。
    - (c) $(x - a)^2 + y^2$ が一定：点 $(a, 0)$ を中心とする円です。
    - (d) $x$ が一定：$y$ 軸に平行な直線です。$x$ が $lambda_0$ 進むごとに、同じ $U$ の値がくり返します。
    #kotae[図1の (a)〜(d)。]

    #zu([1], fig-k01, [4つの $U$ の等高線（灰）。青の矢印は $U$ を変えない変換、赤の矢印は $U$ を変える変換の例。(d) は、実線が $U = U_0$、破線が $U = 0$、点線が $U = -U_0$。])

    #strong[(2)]　(a) では、直線に沿ってずらせば $U$ は変わりません。直線に沿う向きの単位ベクトルは $(4, -3) \/ 5$ です（$3 times 4 + 4 times (-3) = 0$ なので、この向きに動いても $3 x + 4 y$ は変わりません）。この向きの座標を $s$、それに垂直な $(3, 4) \/ 5$ の向きの座標を $n$ とします。
    $ s = (4 x - 3 y) / 5, quad n = (3 x + 4 y) / 5 $
    2つの向きは、たがいに垂直な単位ベクトルなので、これは座標軸を回しただけの取りかえです。速さの2乗は $dot(s)^2 + dot(n)^2$ で、$U = 5 alpha n$ なので
    $ L = 1 / 2 m (dot(s)^2 + dot(n)^2) - 5 alpha n $
    です。$s$ は循環座標で、$m dot(s) = m (4 dot(x) - 3 dot(y)) \/ 5$ が一定です。回す変換は直線の傾きを変えるので、使えません。

    (b) では、$U = 0$ となる点は原点だけです。$U$ を変えない変換は原点を $U = 0$ の点へ移すので、原点を動かせません。したがって、平行にずらす変換と、原点以外の点のまわりに回す変換は使えません。残るのは原点のまわりの回転ですが、点 $(d, 0)$（$d > 0$）を角 $beta$ だけ回すと、$U$ の値は
    $ 1 / 2 k (d^2 cos^2 beta + 4 d^2 sin^2 beta) = 1 / 2 k d^2 (1 + 3 sin^2 beta) $
    になり、小さな角でも（$beta != 0$ なら）もとの $k d^2 \/ 2$ より大きくなります。使える変換はありません。

    (c) では、円の中心 $(a, 0)$ のまわりに回しても、$U$ は変わりません。中心を原点にした極座標 $x = a + r cos phi$、$y = r sin phi$ をとると
    $ L = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) - 1 / 2 k r^2 $
    で、$phi$ が循環座標です。一般化運動量 $m r^2 dot(phi)$ は、点 $(a, 0)$ のまわりの角運動量で、直交座標では $m {(x - a) dot(y) - y dot(x)}$ です。$U = 0$ の点が $(a, 0)$ だけなので、(b) と同じ理由で、ほかの変換は使えません。

    (d) では、$U$ は $y$ を含みません。$y$ の向きにずらしても $U$ は変わらず、$y$ がそのまま循環座標で、$m dot(y)$ が一定です。$x$ の向きの成分をもつずらしや、回す変換では、少し動かすだけで $x$ が変わり、$U$ も変わります。
    #kotae[(a) $(4, -3) \/ 5$ の向きのずらし：$m (4 dot(x) - 3 dot(y)) \/ 5$ が一定。　(b) なし。\ (c) 点 $(a, 0)$ のまわりの回転：$m {(x - a) dot(y) - y dot(x)}$ が一定。\ (d) $y$ の向きのずらし：$m dot(y)$ が一定。]

    #strong[(3)]　ずらす変換から保存量が出るのは、ずらす量 $b$ をどれだけ小さくしても $L$ が変わらないからです。そのときは $L$ の変わった量を $b$ で割って $b -> 0$ とした $partial L \/ partial x$ が0になり、$dot(p)_x = partial L \/ partial x = 0$ となります。

    (d) で $x$ の向きに許されるずらしは、$lambda_0$ の整数倍だけです。0でない小さなずらしは含まれていないので、$b -> 0$ とできず、$partial L \/ partial x = 0$ とは言えません。実際に計算すると
    $ (dif) / (dif t) (m dot(x)) = -(partial U) / (partial x) = (2 pi U_0) / lambda_0 sin (2 pi x) / lambda_0 $
    で、山の頂上と谷の底のほかでは0になりません。
    #kotae[$lambda_0$ のずらしはとびとびで、いくらでも小さくできるずらしではないので、$partial L \/ partial x = 0$ が出てこないから。]
  ]
  #verify(
    limit: [(d) で $lambda_0$ を限りなく大きくすると、$U$ は $x$ によらない定数 $U_0$ に近づきます。(3) の右辺は0に近づき、$m dot(x)$ も一定になります。力を受けない物体に戻ります。],
    other: [運動方程式で確かめます。(a) では $m dot.double(x) = -3 alpha$、$m dot.double(y) = -4 alpha$ なので、$m (4 dot.double(x) - 3 dot.double(y)) = -12 alpha + 12 alpha = 0$ です。(c) では $m dot.double(x) = -k (x - a)$、$m dot.double(y) = -k y$ なので、保存量の時間微分は $(x - a)(-k y) - y {-k (x - a)} = 0$ です。],
  )
  #pitfall[
    - (a) で、式の係数を見て $(3, 4) \/ 5$ の向きの運動量 $m (3 dot(x) + 4 dot(y)) \/ 5$ を答える→$(3, 4)$ は等高線に垂直な、$U$ がいちばん急に変わる向きです。→運動方程式を入れると、時間微分は $(-9 alpha - 16 alpha) \/ 5 = -5 alpha$ で、0になりません。
    - (c) で、原点のまわりの角運動量 $m (x dot(y) - y dot(x))$ を答える→回す中心は、座標の原点ではなく、円の中心です。→運動方程式を入れると、時間微分は $-k a y$ で、物体が $x$ 軸から離れると0でなくなります。
  ]
  #further[(b) で保存量が「なし」なのは、場所をずらす・回す変換だけを探したからです。4つの場合とも $L$ は時刻をじかに含まないので、力学的エネルギーは一定です。(d) のような、とびとびのずらしの対称性も、量子力学では大切な役目をもちます（第39巻第7節「周期ポテンシャル」）。]
]
