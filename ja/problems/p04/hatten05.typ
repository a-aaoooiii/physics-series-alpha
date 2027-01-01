#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題11.3 は、もどす力 −k r だけの運動でエネルギーが変わらないことを確かめ、第9節の例題と確認問題9.3・10.4 は、回る力の仕事だけを計算する。ここは、もどす力・抵抗・回る風が同時にはたらくときに、エネルギーが増えるか減るかと、小さなゆれが育つかしずまるかの境目を、エネルギーと複素数の2つの道で求める。

// 図1：真上から見た図。まわりの空気は反時計回りに回る（矢印の長さは風の速さに比例）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  for (R, n) in ((0.75, 6), (1.45, 10), (2.1, 14)) {
    for i in range(n) {
      let a = 360deg * i / n + 13deg
      let w = 0.19 * R
      let (x, y) = (R * calc.cos(a), R * calc.sin(a))
      // 玉と、もどす力の矢印のまわりはあける
      if R < 2 and x > 0.3 and y > 0.05 { continue }
      arr((x + w * calc.sin(a), y - w * calc.cos(a)), (x - w * calc.sin(a), y + w * calc.cos(a)), color: c.green, w: 0.8pt, s: 0.4)
    }
  }
  line((-2.6, 0), (2.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.4), (0, 2.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.81, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let P = (1.45 * calc.cos(31deg) * 1.2, 1.45 * calc.sin(31deg) * 1.2)
  line((0, 0), P, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  arr(P, (P.at(0) * 0.42, P.at(1) * 0.42), color: c.red, w: 1.4pt)
  content((P.at(0) * 0.62 + 0.04, P.at(1) * 0.62 - 0.06), anchor: "north-west", lab(fill: c.red)[$-k bold(r)$])
  circle(P, radius: 0.11, fill: c.blue, stroke: none)
  content((P.at(0) + 1.1, P.at(1) + 0.12), anchor: "west", lab(size: 8.5pt, fill: c.blue)[玉])
  line((P.at(0) + 1.06, P.at(1) + 0.12), (P.at(0) + 0.14, P.at(1) + 0.02), stroke: (paint: c.blue, thickness: 0.4pt))
  content((-1.75, 1.75), anchor: "south-east", lab(size: 8.5pt, fill: c.green)[風])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})
#problem([5], level: "hatten", title: [回る風は、ゆれを育てるか、しずめるか], fuda: "4-5, 4-10, 4-11, 3-6", time: [75分], types: ([長い計算],))[
  鉛直に立てた弾力のある細い棒の先に、質量 $m$ の小さな玉がついています。玉は、水平な $x y$ 平面の中だけを動くとみなします。棒がまっすぐ立つときの玉の位置を原点とし、玉の位置を $bold(r) = (x, y)$、速度を $bold(v)$ とします。棒は、玉を原点へもどす力 $-k bold(r)$（$k > 0$）をおよぼします。

  まわりの空気は、原点を通る鉛直な軸のまわりを、角速度 $Omega > 0$ で、真上から見て反時計回りに回っています（図1）。点 $(x, y)$ での風の速度は $Omega (-y, x)$ です。玉が空気から受ける水平な力は、空気に対する玉の速度に比例する $-b {bold(v) - Omega (-y, x)}$（$b > 0$）だけとします（玉は空気よりずっと重く、空気の圧力の差による力は無視できるとします）。$omega_0 = sqrt(k \/ m)$、$gamma = b \/ m$ と書きます。

  #zu([1], fig1, [真上から見た図。緑の矢印は風の速度で、軸から遠いほど速い。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$E = (1 \/ 2) m abs(bold(v))^2 + (1 \/ 2) k abs(bold(r))^2$ の変わる速さ $dif E \/ upright(d) t$ を、$x$、$y$ と速度の成分 $v_x$、$v_y$ で表しなさい。ある瞬間に、玉が、原点を中心とする半径 $R$ の円に沿って、反時計回りに角速度 $omega > 0$ で動いているとします。このとき $E$ が増えるのは、$omega$ がどんな範囲にあるときですか。また、1周して同じ位置にもどっても $E$ が変わりうる理由を、風が押す力 $b Omega (-y, x)$ の性質から説明しなさい。],
    [(2)　玉の位置を、1つの複素数 $Z = x + ii y$ で表します。$Z$ が満たす微分方程式を求めなさい。どんなふうに動き出しても玉が原点へもどっていくのは、$Omega$ がどんな範囲にあるときですか。風がその範囲をこえて速いとき、玉の運動は、どんな運動に近づいていきますか。],
    [(3)　$gamma$ は $omega_0$ よりずっと小さく、$Omega$ は $omega_0$ と同じくらいの大きさだとします。(2) の運動は、反時計回りに回る部分と、時計回りに回る部分の和になります。それぞれの半径が $upright(e)^(sigma t)$ に比例して変わるとして、$sigma$ を $gamma$ の1次までの近似で求めなさい。反時計回りの部分の $sigma$ が、(1) の $dif E \/ upright(d) t$ からも出ることを確かめなさい。また、$m = 0.10$~kg、$k = 10$~N/m、$b = 0.020$~kg/s、$Omega = 15$~rad/s のとき、反時計回りの部分の半径が $upright(e)$ 倍になる時間と、時計回りの部分の半径が $1 \/ upright(e)$ 倍になる時間を求めなさい。],
  )
]
