#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.2：振り子の張力（赤）は、円に沿ってずらす向き（緑）といつも垂直。重力（青）には、円に沿った成分がある
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.6
  let th = 35deg
  line((-1.1, 0), (1.1, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  line((0, 0), (0, -l - 0.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((0, 0), start: -150deg, stop: -30deg, radius: l, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let bx = l * calc.sin(th)
  let by = -l * calc.cos(th)
  line((0, 0), (bx, by), stroke: (paint: c.sub.darken(30%), thickness: 0.8pt))
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.8, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.25, -0.95), anchor: "north", lab(size: 8pt, fill: c.orange)[$theta$])
  // 張力（支点向き）
  line((bx, by), (bx - 0.9 * calc.sin(th), by + 0.9 * calc.cos(th)), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((bx - 0.95 * calc.sin(th) - 0.05, by + 0.95 * calc.cos(th)), anchor: "east", lab(size: 8pt, fill: c.red)[張力])
  // 円に沿ってずらす向き
  line((bx, by), (bx + 0.95 * calc.cos(th), by + 0.95 * calc.sin(th)), stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((bx + 1.0 * calc.cos(th) + 0.05, by + 1.0 * calc.sin(th)), anchor: "west", lab(size: 8pt, fill: c.green)[ずらす向き])
  // 重力
  line((bx, by), (bx, by - 1.0), stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((bx + 0.1, by - 0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[重力 $m g$])
  circle((bx, by), radius: 0.12, fill: c.sub.darken(40%), stroke: none)
  // 直角の印
  let u = (calc.cos(th), calc.sin(th))
  let v = (-calc.sin(th), calc.cos(th))
  let q = 0.22
  line((bx + q * u.at(0), by + q * u.at(1)), (bx + q * u.at(0) + q * v.at(0), by + q * u.at(1) + q * v.at(1)), (bx + q * v.at(0), by + q * v.at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.4 * bx + 0.15, 0.4 * by + 0.08), anchor: "west", lab(size: 8pt, fill: c.sub)[$ell$])
})

// 図6.1：アトウッドの器械。軽くなめらかな滑車に、質量 m1、m2 のおもりを糸でかける。m1 が x 下がると、m2 は x 上がる
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.55
  line((-1.4, 0.95), (1.4, 0.95), stroke: (paint: c.sub, thickness: 1.2pt))
  line((0, 0.95), (0, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  circle((0, 0), radius: r, stroke: (paint: c.sub.darken(30%), thickness: 0.8pt))
  circle((0, 0), radius: 0.05, fill: c.sub, stroke: none)
  line((-r, 0), (-r, -2.0), stroke: (paint: c.sub.darken(30%), thickness: 0.6pt))
  line((r, 0), (r, -1.2), stroke: (paint: c.sub.darken(30%), thickness: 0.6pt))
  rect((-r - 0.32, -2.6), (-r + 0.32, -2.0), fill: c.blue.lighten(60%), stroke: (paint: c.blue, thickness: 0.6pt))
  rect((r - 0.27, -1.7), (r + 0.27, -1.2), fill: c.orange.lighten(60%), stroke: (paint: c.orange, thickness: 0.6pt))
  content((-r, -2.3), anchor: "center", lab(size: 8pt, fill: c.blue.darken(20%))[$m_1$])
  content((r, -1.45), anchor: "center", lab(size: 8pt, fill: c.orange.darken(20%))[$m_2$])
  line((-r - 0.6, -2.0), (-r - 0.6, -2.6), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((-r - 0.65, -2.3), anchor: "east", lab(size: 8pt, fill: c.sub)[$x$ 下がる])
  line((r + 0.55, -1.7), (r + 0.55, -1.1), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((r + 0.6, -1.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$ 上がる])
})

#opener(no: 6, title: [ラグランジュ方程式を使う], subtitle: [座標を選べば、運動方程式は計算で出てくる])

#goals(time: [80〜100分],
  [作用が座標の選び方によらないことから、一般化座標でも#strong[ラグランジュ方程式]が成り立つことを説明できる],
  [一般化座標を選んでラグランジアンを書き、振り子・中心力・滑車の運動方程式を導ける],
  [糸の張力のような拘束の力を考えずに運動方程式が出る理由と、その条件を説明できる],
)

#prereq[第5節（ラグランジアン、最小作用の原理）、第1節（一般化座標、運動エネルギー）、第6巻第4節（極座標の運動方程式）、第2巻第8節（振り子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節では、ふつうの座標 $x$、$y$、$z$ でラグランジアンを書き、作用の停留から運動方程式を出しました。

けれども、それだけなら、運動方程式を別の形で書き直しただけです。最小作用の原理の本当の力は、座標をどう選んでも、同じ手順がそのまま使えることにあります。

第1節の振り子を思い出してください。$x$、$y$ で運動方程式を書くと、前もってわからない張力が入ってきました。

角 $theta$ を一般化座標にして、ラグランジアンを $theta$ と $dot(theta)$ で書けば、張力を1回も考えずに、$theta$ の運動方程式が計算だけで出てきます。

この節では、その理由と手順を学び、いくつもの問題に使ってみます。

#recall(src: [第5節、第1節、第6巻第4節、第2巻第8節])[
  - 最小作用の原理（第5節）：実際の運動は、両端の時刻の位置を決めた動き方の中で、作用 $S = integral L dif t$（$L = T - U$）を停留させる動き方です。停留の条件は、座標ごとのオイラー-ラグランジュ方程式です。
  - 一般化座標と運動エネルギー（第1節）：長さ $ell$ の振り子では $T = (1 \/ 2) m ell^2 dot(theta)^2$、平面の極座標では $T = (1 \/ 2) m (dot(r)^2 + r^2 dot(phi)^2)$ です。
  - 極座標の運動方程式（第6巻第4節）：原点を中心とする中心力 $f(r) bold(e)_r$ のもとで、平面を動く物体では、次の式が成り立ちます。2つ目の式は、$m r^2 dot(phi)$ が一定であることを表します。
    $ m (dot.double(r) - r dot(phi)^2) = f(r), quad upright(d) / (upright(d) t) (m r^2 dot(phi)) = 0 $
  - 振り子（第2巻第8節）：振れの角 $theta$ の運動方程式は $dot.double(theta) = -(g \/ ell) sin theta$ です。
]

#part[どんな座標でも、同じ形]

#step(1, [作用は、座標の選び方によらない])[
  振り子の1つの動き方は、$(x(t), y(t))$ で表しても、$theta(t)$ で表しても、同じ1つの動き方です。運動エネルギーとポテンシャルエネルギーは、各時刻の速さと高さで決まり、どちらの座標で計算しても同じです。

  したがって、$L = T - U$ の各時刻の値も、それを積分した作用 $S$ も、座標の選び方によりません。

  「作用が停留する」とは、実際の動き方を少しずらしたどんな動き方でも、作用の1次の変わり方が0になることでした。

  ただし第5節は、力がすべて $U$ から出る場合でした。振り子には $U$ に入らない張力 $bold(N)$ もはたらくので、$(x, y)$ で、実際の動き $bold(r)(t)$ を各時刻で $bold(r) + epsilon bold(xi)(t)$（両端で $bold(xi) = bold(0)$）とずらします。

  第5節の#study-ref("read-7")[解説例「真上に投げたボールの作用」]と同じく部分積分し、運動方程式 $m dot.double(bold(r)) = -nabla U + bold(N)$ を使うと、作用の1次の項は
  $ epsilon integral (m dot(bold(r)) dot dot(bold(xi)) - nabla U dot bold(xi)) dif t = -epsilon integral (m dot.double(bold(r)) + nabla U) dot bold(xi) dif t = -epsilon integral bold(N) dot bold(xi) dif t $
  です。$theta(t) + epsilon eta(t)$ のように円の上でずらすと、$bold(xi)$ はどの時刻でも円の接線の向きで、張力と垂直なので（ステップ5）、これは0です（円から外れる向きでは、一般に0になりません）。

  したがって、実際の運動は、円の上の動き方の中で作用を停留させます。停留するかどうかは動き方と作用の値で決まり、座標によらないので、$theta(t)$ の汎関数として書いた作用 $S[theta] = integral L(theta, dot(theta)) dif t$ も停留し、第3節の結果から、$theta$ についてのオイラー-ラグランジュ方程式が成り立ちます。一般化座標がいくつあっても同じです。
]

#theorem(title: [定理　ラグランジュ方程式])[
  一般化座標 $q_1, dots, q_n$ でラグランジアン $L(q_1, dots, q_n, dot(q)_1, dots, dot(q)_n, t) = T - U$ を書くと、運動は
  $ upright(d) / (upright(d) t) (partial L) / (partial dot(q)_j) - (partial L) / (partial q_j) = 0 quad (j = 1, dots, n) $
  を満たします。ただし、拘束の力は、その時刻に拘束が許すずらし方で、仕事の和が0になるとします（物体が1つなら、動ける向きと垂直。ステップ5）。
]

#definition(title: [定義　ラグランジュ方程式])[
  一般化座標で書いた、定理の $n$ 本の式を、#strong[ラグランジュ方程式]（Lagrange's equations）と呼びます。
]

#step(2, [ラグランジュ方程式を使う手順])[
  どの問題も、次の順で進めます。

  + 自由度を数え、その数だけ一般化座標 $q_j$ を選ぶ。
  + 各物体の位置を $q_j$（と時刻）で書き、時刻で微分して、運動エネルギー $T$ を $q_j$ と $dot(q)_j$ で書く。
  + ポテンシャルエネルギー $U$ を $q_j$ で書く。
  + $L = T - U$ を作る。
  + 各 $q_j$ について、$partial L \/ partial dot(q)_j$ と $partial L \/ partial q_j$ を計算し、ラグランジュ方程式に入れる。

  ベクトルを分解したり、力の向きを図で考えたりする手間は、手順の2番目で速さの2乗（運動エネルギー）を書くところだけに集まります。
]

#part[例]

#step(3, [振り子])[
  一般化座標は、振れの角 $theta$ です。運動エネルギーは、第1節で求めたとおり $T = (1 \/ 2) m ell^2 dot(theta)^2$ です。おもりの高さは $y = -ell cos theta$ なので、ポテンシャルエネルギーは $U = m g y = -m g ell cos theta$ です。ラグランジアンは
  $ L = 1 / 2 m ell^2 dot(theta)^2 + m g ell cos theta $
  です。偏微分は
  $ (partial L) / (partial dot(theta)) = m ell^2 dot(theta), quad (partial L) / (partial theta) = -m g ell sin theta $
  なので、ラグランジュ方程式は $m ell^2 dot.double(theta) + m g ell sin theta = 0$、つまり
  $ dot.double(theta) = -g / ell sin theta $
  です。第2巻の振り子の式と同じです。張力は、1回も出てきませんでした。
]

#readeq[
  - #strong[意味]：方程式を $upright(d) \/ upright(d) t (partial L \/ partial dot(theta)) = partial L \/ partial theta$ と書くと、左辺の $partial L \/ partial dot(theta) = m ell^2 dot(theta)$ は支点のまわりのおもりの角運動量、右辺の $partial L \/ partial theta = -m g ell sin theta$ は重力の支点のまわりのトルクで、「角運動量の変わる速さ = トルク」の形です。
  - #strong[符号]：$theta > 0$（右に振れた）とき、右辺は負で、$theta$ を小さくする（真下に戻す）向きです。
  - #strong[単位]：両辺とも rad/s² です。$g \/ ell$ は $("m/s"^2) \/"m" = 1 \/ "s"^2$ です。
  - #strong[確かめ]：$theta$ が小さいと $sin theta approx theta$ で $dot.double(theta) = -(g \/ ell) theta$、角振動数 $sqrt(g \/ ell)$ の単振動です。
]

#step(4, [中心力を、極座標で])[
  平面を動く物体に、ポテンシャルエネルギー $U(r)$ の中心力がはたらくとします。一般化座標は $r$ と $phi$ で、第1節から
  $ L = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) - U(r) $
  です。$r$ については、$partial L \/ partial dot(r) = m dot(r)$、$partial L \/ partial r = m r dot(phi)^2 - upright(d) U \/ upright(d) r$ なので
  $ m dot.double(r) - m r dot(phi)^2 + (dif U) / (dif r) = 0 $
  です。$phi$ については、$partial L \/ partial dot(phi) = m r^2 dot(phi)$ で、$L$ は $phi$ を含まないので $partial L \/ partial phi = 0$ です。したがって
  $ upright(d) / (upright(d) t) (m r^2 dot(phi)) = 0 $
  です。中心力 $f(r) = -upright(d) U \/ upright(d) r$ と書けば、第6巻第4節の2つの式と同じです。第6巻では単位ベクトル $bold(e)_r$、$bold(e)_phi$ の時間変化から加速度を求めましたが、ここでは $T$ を偏微分しただけで、$m r dot(phi)^2$ の項も、$T$ の $r^2 dot(phi)^2$ から出てきます。
]

#example("read-8",title: [アトウッドの器械])[
  軽くなめらかな滑車に糸をかけ、両端に質量 $m_1$、$m_2$ のおもりをつるします（図6.1）。糸の長さは変わらないので、おもり1が $x$ だけ下がると、おもり2は $x$ だけ上がります。

  自由度は1で、一般化座標は $x$ です。2つのおもりの速さはどちらも $|dot(x)|$ なので
  $ T = 1 / 2 (m_1 + m_2) dot(x)^2, quad U = -m_1 g x + m_2 g x $
  です。$L = (1 \/ 2)(m_1 + m_2) dot(x)^2 + (m_1 - m_2) g x$ から、ラグランジュ方程式は
  $ (m_1 + m_2) dot.double(x) = (m_1 - m_2) g $
  です。$m_1 = 3.0$~kg、$m_2 = 2.0$~kg なら、加速度は $g \/ 5 approx 1.96 space "m/s"^2$ です。張力は両方のおもりに上向きで、$x$ をずらすと、おもり1には負、おもり2には同じ大きさの正の仕事をし、和は0なので、ここでも考えずにすみました（ステップ5）。
]

#zu("6.1", fig61, [アトウッドの器械。軽くなめらかな滑車にかけた糸の両端に、質量 $m_1$、$m_2$ のおもり。おもり1が $x$ 下がると、おもり2は $x$ 上がる。])

#part[拘束の力が出てこない理由]

#step(5, [拘束の力は、動ける向きに垂直])[
  振り子の張力が式に出てこなかったのは、偶然ではありません。おもりを円に沿って $theta$ から少しずらす向きは、$(x, y) = (ell sin theta, -ell cos theta)$ を $theta$ で微分した $ell (cos theta, sin theta)$ の向きです。

  張力は支点を向き、その向きは $(-sin theta, cos theta)$ です。2つの内積は $-cos theta sin theta + sin theta cos theta = 0$ で、張力は、いつもずらす向きと垂直です（図6.2）。

  一般化座標では、拘束を満たす向きにしかずらしません。その向きに垂直な拘束の力は、ずらしたときに仕事をしないので、停留の条件に入りません。

  物体がいくつもあるときは、各物体への仕事の和が0なら十分です（アトウッドの器械）。なめらかな面の垂直抗力、たるまない糸の張力、軽い棒の力がその例です。

  拘束そのものが時刻とともに動く場合（第1節の、回る棒の上のビーズ）も、ずらすのは同じ時刻の動き方どうしなので、条件は「その時刻に、拘束が許す向き」と垂直であることです。

  回る棒の垂直抗力は、その時刻の棒の向きと垂直なので、条件を満たします（確認問題6.1）。ただし、実際の動きでは棒が回り、ビーズは棒と垂直な向きにも進むので、垂直抗力は実際に仕事をし、力学的エネルギーは保存されません。
]

#zu("6.2", fig62, [振り子のおもりにはたらく張力（赤）は、円に沿ってずらす向き（緑）といつも垂直。重力（青）には円に沿った成分があり、それが $theta$ の方程式の右辺になる。])

#misread[
  「ラグランジュ方程式は力を使わないので、摩擦のある運動にも同じように使える」は誤りです。$L = T - U$ に入るのは、$U$ で書ける力（保存力）だけです。

  摩擦力は $U$ で書けず、動ける向きと垂直でもないので、この節の方法だけでは扱えません。
]

#stuck[
  #qa(
    [張力を求めたいときは、どうすればよいのですか。],
    [ラグランジュ方程式で $theta(t)$ を求めたあと、糸の向きの運動方程式（第6巻の中心向きの加速度の式）に入れれば求まります。振り子なら、張力は $m g cos theta + m ell dot(theta)^2$ です。拘束の力を、ラグランジュ方程式の中で直接求める方法は、第8節で学びます。],
  )
]

#summary[一般化座標で $L = T - U$ を書けば、ラグランジュ方程式が運動方程式です。\ 動ける向きに垂直な拘束の力は、式に出てきません。]

#exercise("E6-0", [動く滑車の重さを変える],kind:[例題])[
軽く伸びない糸の一端を天井に留め、上下に動ける滑車（動滑車）の下を回して、天井に固定した滑車を経て他端に質量 $m$ をつるします。

動滑車と一緒に動く質量は $M$。糸のまっすぐな部分はどれも鉛直で、滑車の回転のエネルギーと摩擦を無視します。

下向きの位置をそれぞれ $q$（動滑車）、$z$（質量 $m$）として、動滑車の加速度を求めてください。重力加速度は $g$ です。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  水平な面の上で一定の角速度 $omega$ で回る棒に、質量 $m$ のビーズが通してあります（第1節図1.2）。

  ビーズは棒に沿ってなめらかに動き、棒に沿って原点から測った位置を $r$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ラグランジアンを書き、$r$ のラグランジュ方程式を導きなさい。],
    [(2)　時刻0に $r = r_0$、$dot(r) = 0$ のとき、$r(t) = r_0 cosh omega t$ であることを確かめなさい。],
    [(3)　棒の垂直抗力が、$r$ の方程式に出てこない理由を説明しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  鉛直な平面内で、支点が $x_upright(s) = A cos omega t$ と水平に振動する振り子（長さ $ell$、質量 $m$）を考えます。支点の高さを0とし、張った糸の角 $theta$ を鉛直下向きから右向きに測ります。右向きが $x$ の正です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ポテンシャルエネルギーを $theta$ で書き、ラグランジアンを作りなさい。],
    [(2)　$theta$ のラグランジュ方程式が $ell dot.double(theta) = A omega^2 cos omega t cos theta - g sin theta$ になることを示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  支点が固定された球面振り子（長さ $ell$、質量 $m$）で、張った糸と鉛直下向きのなす角を $theta$、鉛直軸のまわりの角を $phi$ とします。速さの2乗は $ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta)$ でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ラグランジアンを書き、$theta$ と $phi$ のラグランジュ方程式を導きなさい。],
    [(2)　円錐振り子では、おもりは、角 $theta_0$（$0<theta_0<pi \/ 2$）を一定に保ったまま水平な円の上を回ります。このとき $dot(phi)^2 = g \/ (ell cos theta_0)$ であることを示しなさい。],
  )
]

#deepdive[
  磁場からの力（ローレンツ力）は、物体の速度によって決まる力で、ポテンシャルエネルギー $U(bold(r))$ だけでは書けません。

  それでも、ラグランジアンに速度を含む項を足すと、この節と同じ手順で扱えます（第31巻第7節「荷電粒子のラグランジアン」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([作用が座標によらないことから、ラグランジュ方程式が成り立つことを説明できる], [ステップ1、定理と定義（ラグランジュ方程式）、確認問題6.1]),
  ([一般化座標でラグランジアンを書き、運動方程式を導ける], [ステップ2・3・4、式を読む、#study-ref("read-8")[解説例「アトウッドの器械」]、図6.1、確認問題6.1・6.2・6.3]),
  ([拘束の力が式に出てこない理由と、その条件を説明できる], [ステップ5、図6.2、よくある誤解、手が止まりやすいところ、確認問題6.1]),
)

#nextsec([第7節　一般化運動量])[
  中心力の例では、$L$ が $phi$ を含まなかったので、$m r^2 dot(phi)$ が一定になりました。次の節では、$partial L \/ partial dot(q)_j$ を一般化運動量と名づけ、ラグランジアンがある座標を含まないとき、それに対応する一般化運動量が保存されることを示します。

  運動量や角運動量の保存則が、同じ1つの仕組みで出てきます。
]
]
