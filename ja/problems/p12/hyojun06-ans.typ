#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：棒にはたらく3つの力。壁の力 λ₂（上の端、水平）、床の力 λ₁（下の端、上向き）、重力（重心）
#let fig-forces = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 4.0
  let t = 35deg
  let A = (0, l * calc.cos(t))
  let B = (l * calc.sin(t), 0)
  let G = (B.at(0) / 2, A.at(1) / 2)
  rect((-0.25, -0.25), (0, 3.9), fill: c.gray-l, stroke: none)
  rect((-0.25, -0.25), (4.4, 0), fill: c.gray-l, stroke: none)
  line((0, 3.9), (0, 0), (4.4, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  line(A, B, stroke: (paint: c.blue, thickness: 3pt, cap: "round"))
  circle(G, radius: 0.1, fill: c.orange, stroke: none)
  content((G.at(0) - 0.16, G.at(1) - 0.06), anchor: "east", lab(size: 8pt, fill: c.orange)[G])
  arr(A, (A.at(0) + 1.15, A.at(1)), color: c.red, w: 1.4pt)
  content((A.at(0) + 1.22, A.at(1)), anchor: "west", lab(fill: c.red)[$lambda_2$（壁の力）])
  arr(B, (B.at(0), B.at(1) + 1.5), color: c.red, w: 1.4pt)
  content((B.at(0) + 0.18, B.at(1) + 1.2), anchor: "west", lab(fill: c.red)[$lambda_1$（床の力）])
  arr(G, (G.at(0), G.at(1) - 1.35), color: c.green, w: 1.4pt)
  content((G.at(0) - 0.16, G.at(1) - 0.95), anchor: "east", lab(fill: c.green)[$m g$])
  // θ が増える向き
  arc((G.at(0) + 0.0, G.at(1)), start: 5deg, stop: 80deg, radius: 0.75, anchor: "origin", stroke: (paint: c.purple, thickness: 0.9pt), mark: (end: "stealth", fill: c.purple, scale: 0.45))
  content((G.at(0) + 0.72, G.at(1) + 0.5), anchor: "west", lab(size: 8pt, fill: c.purple)[$theta$ が増える向き])
})

#solution([6], level: "hyojun", title: [壁に立てかけた棒は、いつ壁を離れるか], aim: [拘束が2本あるとき、乗数を1つずつ使って2つの拘束力を求めること。拘束が外れると、座標が1つ増え、保存する量も変わること。], fuda: "12-7, 12-8, 5-9", back: [第8節の未定乗数と拘束力、第7節の循環座標、第5巻第9節の慣性モーメント])[
  #plan[
    壁や床の力を知りたいので、拘束をしまい込まずに $x$、$y$、$theta$ の3つを座標に残し、拘束ごとに乗数を1つずつ使います。動きそのものは、拘束の式で $x$ と $y$ を $theta$ に直し、$theta$ だけの式から求めます。その結果を乗数の式に戻すと、2つの力が $theta$ の関数になります。

    壁は棒を押すことはできても、引くことはできません。壁の力が0まで減ったところで、棒は壁を離れます。そのあとは、壁の拘束を外した式を使います。
  ]
  #solve[
    #strong[(1)]　重心は棒のまん中なので、上の端からも下の端からも $ell \/ 2$ の距離にあります。棒は鉛直から $theta$ 傾いているので、下の端は重心より $(ell \/ 2) cos theta$ だけ低く、上の端は重心より $(ell \/ 2) sin theta$ だけ壁の側にあります。下の端の高さが0、上の端の壁からの距離が0という条件は、次の2本です。
    $ h_1 = y - ell / 2 cos theta = 0, quad h_2 = x - ell / 2 sin theta = 0 $
    ポテンシャルエネルギーは $U = m g y$ です。乗数をかけて足したラグランジアンは
    $ L' = 1 / 2 m (dot(x)^2 + dot(y)^2) + 1 / 2 I dot(theta)^2 - m g y + lambda_1 (y - ell / 2 cos theta) + lambda_2 (x - ell / 2 sin theta) $
    で、$x$、$y$、$theta$ のラグランジュ方程式は次の3本です。
    $ m dot.double(x) &= lambda_2 \
      m dot.double(y) &= -m g + lambda_1 \
      I dot.double(theta) &= lambda_1 ell / 2 sin theta - lambda_2 ell / 2 cos theta $

    1本目から、$lambda_2$ は棒にはたらく水平の力で、壁の垂直抗力です（壁から離れる向きが正）。2本目から、$lambda_1$ は重力のほかの鉛直の力で、床の垂直抗力です（上向きが正）。

    3本目の右辺は、2つの力の、重心のまわりのトルクです（図2）。床の力 $lambda_1$ は、重心から水平に $(ell \/ 2) sin theta$ だけ離れた下の端に上向きにはたらき、棒を倒す（$theta$ を増やす）向きに回します。壁の力 $lambda_2$ は、重心から鉛直に $(ell \/ 2) cos theta$ だけ離れた上の端に水平にはたらき、逆の向きに回します。重力は重心にはたらくので、トルクは0です。
    #kotae[$m dot.double(x) = lambda_2$、$m dot.double(y) = -m g + lambda_1$、$I dot.double(theta) = (ell \/ 2)(lambda_1 sin theta - lambda_2 cos theta)$。\ $lambda_1$ は床、$lambda_2$ は壁の垂直抗力。$theta$ の式の右辺は、重心のまわりのトルク。]

    #zu([2], fig-forces, [棒にはたらく力。床の力 $lambda_1$ は $theta$ を増やす向きに、壁の力 $lambda_2$ は $theta$ を減らす向きに、重心 G のまわりに棒を回す。])

    #strong[(2)]　両方に触れているあいだは、$x = (ell \/ 2) sin theta$、$y = (ell \/ 2) cos theta$ なので、自由度は1で、$theta$ だけで書けます。微分すると $dot(x) = (ell \/ 2) dot(theta) cos theta$、$dot(y) = -(ell \/ 2) dot(theta) sin theta$ なので、運動エネルギーは
    $ T = 1 / 2 m ell^2 / 4 dot(theta)^2 + 1 / 2 dot (m ell^2) / 12 dot(theta)^2 = 1 / 6 m ell^2 dot(theta)^2 $
    です。$L = (1 \/ 6) m ell^2 dot(theta)^2 - (1 \/ 2) m g ell cos theta$ から、ラグランジュ方程式は次のとおりです。
    $ 1 / 3 m ell^2 dot.double(theta) = 1 / 2 m g ell sin theta, quad "つまり" quad dot.double(theta) = (3 g) / (2 ell) sin theta $

    壁と床は止まっていて、なめらかです。上の端は壁に沿って、下の端は床に沿って動くので、垂直抗力は動く向きと垂直で仕事をせず、$T + U$ は一定です。はじめは $theta = theta_0$ で止まっているので
    $ 1 / 6 m ell^2 dot(theta)^2 + 1 / 2 m g ell cos theta = 1 / 2 m g ell cos theta_0 $
    です。$dot(theta)^2$ について解くと、問題文の式になります。
    #kotae[$L = (1 \/ 6) m ell^2 dot(theta)^2 - (1 \/ 2) m g ell cos theta$ の方程式と、$T + U$ が一定であることから出る。]

    #strong[(3)]　壁の力は $lambda_2 = m dot.double(x)$ です。$dot(x) = (ell \/ 2) dot(theta) cos theta$ をもう1回微分すると、$dot(theta)$ の微分と $cos theta$ の微分の2つの項が出ます。
    $ lambda_2 = (m ell) / 2 (dot.double(theta) cos theta - dot(theta)^2 sin theta) $
    (2) の2つの式を入れます。
    $ lambda_2 = (m ell) / 2 ((3 g) / (2 ell) sin theta cos theta - (3 g) / ell (cos theta_0 - cos theta) sin theta) = 3 / 4 m g sin theta (3 cos theta - 2 cos theta_0) $
    はじめ（$theta = theta_0$）は正で、棒が倒れて $cos theta$ が減ると、かっこの中が小さくなります。0になるのは
    $ cos theta = 2 / 3 cos theta_0 $
    のときです。棒の上の端の高さは $ell cos theta$ なので、上の端が、はじめの高さの3分の2まで下がったところで壁を離れます。

    床の力は $lambda_1 = m g + m dot.double(y)$ です。$dot(y) = -(ell \/ 2) dot(theta) sin theta$ を微分して (2) の式を入れると
    $ dot.double(y) = - ell / 2 (dot.double(theta) sin theta + dot(theta)^2 cos theta) = - (3 g) / 4 (sin^2 theta + 2 cos theta_0 cos theta - 2 cos^2 theta) $
    です。壁を離れるときは $cos theta_0 = (3 \/ 2) cos theta$ なので、かっこの中の $2 cos theta_0 cos theta$ は $3 cos^2 theta$ です。すると、かっこの中は $sin^2 theta + 3 cos^2 theta - 2 cos^2 theta = 1$ となり、$theta$ も $theta_0$ も残りません。したがって
    $ lambda_1 = m g - 3 / 4 m g = 1 / 4 m g $
    で、はじめの角 $theta_0$ によりません。
    #kotae[壁の力は $(3 \/ 4) m g sin theta (3 cos theta - 2 cos theta_0)$。$cos theta = (2 \/ 3) cos theta_0$ で離れ、そのとき床の力は $m g \/ 4$。]

    #strong[(4)]　離れたあとは $h_2 = 0$ の拘束がなくなり、残るのは $y = (ell \/ 2) cos theta$ だけです。自由度は2で、$x$ と $theta$ を一般化座標にとると
    $ L = 1 / 2 m dot(x)^2 + 1 / 2 m ell^2 / 4 dot(theta)^2 sin^2 theta + 1 / 2 I dot(theta)^2 - 1 / 2 m g ell cos theta $
    です。$L$ に $x$ が入っていないので、$x$ は循環座標で、$p_x = partial L \/ partial dot(x) = m dot(x)$ が一定です。重心の水平の速さは、離れた瞬間の値のまま変わりません。

    離れた瞬間は、(2) から
    $ dot(theta)^2 = (3 g) / ell (cos theta_0 - 2 / 3 cos theta_0) = g / ell cos theta_0 $
    です。水平の速さは $dot(x) = (ell \/ 2) dot(theta) cos theta$ に、これと $cos theta = (2 \/ 3) cos theta_0$ を入れた値です。
    $ dot(x) = ell / 2 dot 2 / 3 cos theta_0 sqrt((g cos theta_0) / ell) = (cos theta_0) / 3 sqrt(g ell cos theta_0) $

    ほぼ真っすぐに立てたときは $cos theta approx 2 \/ 3 approx 0.67$ なので、離れる角は約 48° です。水平の速さは $sqrt(g ell) \/ 3 = sqrt(19.6) \/ 3 approx 1.5$~m/s です。

    力学的エネルギーは、離れる前も後も一定です。壁や床の力は、触れている端が動く向きと垂直で、仕事をしないからです。水平の運動量 $m dot(x)$ は、離れる前は、壁の力 $lambda_2$ に押されて増えていきます。離れたあとは、水平の力が1つもなくなるので一定です。
    #kotae[$L$ に $x$ が入っていない。水平の速さは $(cos theta_0 \/ 3) sqrt(g ell cos theta_0)$。\ ほぼ真っすぐなら約 48° で離れ、約 1.5 m/s。\ 力学的エネルギーは前も後も一定。水平の運動量は、離れる前は増え、離れたあとは一定。]
  ]
  #verify(
    unit: [$g \/ ell$ は 1/s² なので、$dot.double(theta)$ と $dot(theta)^2$ の単位と合います。$sqrt(g ell)$ は（m/s² × m）の平方根で m/s です。],
    limit: [ほぼ真っすぐに立てた直後（$theta = theta_0 -> 0$）は、壁の力は0、床の力は $m g$ に近づきます。床だけに立っている棒と同じです。$theta = theta_0 -> 90°$ の寝かせた棒では、はなした直後の床の力が $m g \/ 4$ になります。一端を軸にして水平からはなした棒を、軸が支える力と同じ値です。],
    number: [(3) の式で床の力を整理すると $lambda_1 = (m g \/ 4) ((3 cos theta - cos theta_0)^2 + sin^2 theta_0)$ で、いつも正です。壁に触れているあいだ、棒が床から浮かないことが確かめられます。離れるとき $3 cos theta = 2 cos theta_0$ を入れると、かっこの中は $cos^2 theta_0 + sin^2 theta_0 = 1$ で、$m g \/ 4$ に戻ります。],
  )
  #pitfall[
    #slip([運動エネルギーを $(1 \/ 2) m (dot(x)^2 + dot(y)^2)$ だけにして、回転の分を落とす。], [棒は、重心が動くほかに、重心のまわりに回っています。落とすと、$dot(theta)^2$ の係数 $3 g \/ ell$ が $4 g \/ ell$ になります。], [問題文の (2) の式の $3 g \/ ell$ と合わないことで、まず気づけます。(3) の壁を離れる角は、正しい答えと同じ $cos theta = (2 \/ 3) cos theta_0$ になるので、そこでは気づけません。離れるときの床の力は、$m g \/ 4$ でなく0になり、床からも同時に浮いてしまいます。])
    #slip([棒は床に倒れきるまで壁に触れていると考える。], [壁は押すだけで、引けません。], [壁の力の式で $theta = 90°$ とすると、$-(3 \/ 2) m g cos theta_0$ です。負の値は、壁が棒を引くことを表します。])
    #slip([離れたあとも $x = (ell \/ 2) sin theta$ を使い、重心の水平の速さを求める。], [この式は、壁に触れているという条件そのものです。離れたら使えません。], [$dot(x) = (ell \/ 2) dot(theta) cos theta$ は、床に倒れるとき（$theta = 90°$）に0になります。水平の力がないのに、水平の運動量がなくなってしまいます。])
  ]
  #further[
    「拘束力が0になったら、拘束を外した式に取りかえる」という手順は、球面の上をすべる物体が面を離れるときも同じです。離れたあとに $p_x$ が一定になるのは、棒を横に平行にずらしても、床も重力も変わらないからです。この見方は、第13巻第1節「対称性と保存則」で一般の形になります。
  ]
]
