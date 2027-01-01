#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：振り子のおもりの位置。(a) 座標 (x, y) では、x と y は円の上に縛られ、張力もはたらく。(b) 角 θ を1つ決めれば位置が決まる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let l = 2.3
  let th = 32deg
  // (a)
  line((-1.7, 0), (1.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.9), (0, 0.7), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arc((0, 0), start: -160deg, stop: -20deg, radius: l, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let bx = l * calc.sin(th)
  let by = -l * calc.cos(th)
  line((0, 0), (bx, by), stroke: (paint: c.sub.darken(30%), thickness: 0.8pt))
  line((bx, by), (bx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((bx, by), (0, by), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line((bx, by), (bx - 0.75 * calc.sin(th), by + 0.75 * calc.cos(th)), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  line((bx, by), (bx, by - 0.8), stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  circle((bx, by), radius: 0.12, fill: c.sub.darken(40%), stroke: none)
  content((bx - 0.45, by + 0.62), anchor: "east", lab(size: 8pt, fill: c.red)[張力])
  content((bx + 0.12, by - 0.75), anchor: "west", lab(size: 8pt, fill: c.blue)[重力])
  // 「動ける円」は、点線の円にかからないよう、円の外の左下に置く
  content((-1.3, -2.2), anchor: "north-east", lab(size: 8pt, fill: c.sub)[動ける円])
  content((-0.1, by), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$])
  content((bx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  content((0.2, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[O])
  content((0, -3.25), anchor: "north", lab(size: 8pt, fill: c.sub)[(a) 座標 $(x, y)$])
  // (b)
  let ox = 5.2
  line((ox - 1.0, 0), (ox + 1.0, 0), stroke: (paint: c.sub, thickness: 1.2pt))
  line((ox, 0), (ox, -2.7), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  let cx = ox + l * calc.sin(th)
  line((ox, 0), (cx, by), stroke: (paint: c.sub.darken(30%), thickness: 0.8pt))
  circle((cx, by), radius: 0.12, fill: c.sub.darken(40%), stroke: none)
  arc((ox, 0), start: -90deg, stop: -90deg + th, radius: 0.9, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((ox + 0.3, -1.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$theta$])
  content((ox + 0.75, -0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[$ell$])
  content((ox, -3.25), anchor: "north", lab(size: 8pt, fill: c.sub)[(b) 角 $theta$])
})

// 図1.2：一定の角速度 ω で回る、まっすぐな棒に通したビーズ（上から見た図）。棒が x 軸となす角は ω t
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let al = 35deg
  line((-1.6, 0), (2.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.0), (0, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((-1.3 * calc.cos(al), -1.3 * calc.sin(al)), (3.0 * calc.cos(al), 3.0 * calc.sin(al)), stroke: (paint: c.sub.darken(20%), thickness: 1.6pt))
  let r = 1.9
  circle((r * calc.cos(al), r * calc.sin(al)), radius: 0.16, fill: c.blue, stroke: none)
  arc((0, 0), start: 0deg, stop: al, radius: 0.8, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((0.95, 0.28), anchor: "west", lab(size: 8pt, fill: c.orange)[$omega t$])
  content((0.5 * r * calc.cos(al) - 0.15, 0.5 * r * calc.sin(al) + 0.15), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$r$])
  content((r * calc.cos(al) + 0.2, r * calc.sin(al) - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.blue)[ビーズ])
  arc((0, 0), start: 55deg, stop: 95deg, radius: 1.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.35, 1.45), anchor: "east", lab(size: 8pt, fill: c.sub)[回る向き])
})

#opener(no: 1, title: [一般化座標], subtitle: [動きを決めるのに必要な数だけ、座標を選ぶ])

#goals(time: [60〜80分],
  [物体の動ける範囲を決める条件（#strong[拘束]）を書き、#strong[自由度]を数えられる],
  [#strong[一般化座標]を選び、物体の位置を、一般化座標と時刻の関数として書ける],
  [時間微分を点で書き（$dot(x) = upright(d) x \/ upright(d) t$）、運動エネルギーを、一般化座標とその時間微分で書ける],
)

#prereq[第1巻第7節（運動方程式）、第1巻第9節（運動エネルギー）、第6巻第4節（極座標の速度と加速度）、第4巻第7節（多変数の連鎖律）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

長さ $ell$ の糸の先におもりをつけた振り子を、1つの平面の中で振らせます。おもりの位置をふつうの座標 $(x, y)$ で表すと、運動方程式は $x$ と $y$ の2本です。

ところが、おもりには重力のほかに糸の張力がはたらき、張力の大きさは、おもりの動きに合わせて刻々と変わります。

張力は前もってわからないので、2本の式には、わからない量がもう1つ入っています。しかも、$x$ と $y$ は勝手な値をとれず、いつも支点から $ell$ の距離にあります。

第2巻第8節では、振れの角 $theta$ だけを使い、円に沿った向きの力だけを考えて、$theta$ の運動方程式を1本で書きました。

角 $theta$ を1つ決めれば、おもりの位置が決まるからです。問題に合った量を座標に選ぶと、式の数が減り、わからない力も式から消えます。

この巻では、この考え方を、どんな問題にも使える手順にします。第5・6節で、座標を選びさえすれば、あとは決まった計算で運動方程式が出てくる方法を作ります。

この節では、その第一歩として、位置を表すのに必要な数を数え、それにちょうど合う座標の選び方を学びます。

#recall(src: [第1巻第7・9節、第4巻第5・7・11節、第6巻第4節])[
  - 運動方程式（第1巻第7節）：質量 $m$ の物体の加速度は、はたらく力の合計 $F$ で決まり、$m (dif^2 x \/ upright(d) t^2) = F$ です。空間の運動では、$x$、$y$、$z$ の成分ごとに同じ形の式が成り立ちます（第4巻第5節）。
  - 運動エネルギー（第1巻第9節）：質量 $m$、速さ $v$ の物体の運動エネルギーは $(1 \/ 2) m v^2$ です。空間では、速さの2乗は $v^2 = (dif x \/ upright(d) t)^2 + (dif y \/ upright(d) t)^2 + (dif z \/ upright(d) t)^2$ です（第4巻第11節）。
  - 極座標の速度（第6巻第4節）：平面の点を極座標 $(r, phi)$ で表すと、速度は次の式です。$bold(e)_r$ と $bold(e)_phi$ は、たがいに垂直な単位ベクトルです。
    $ bold(v) = (dif r) / (dif t) bold(e)_r + r (dif phi) / (dif t) bold(e)_phi $
  - 多変数の連鎖律（第4巻第7節）：$f(x, y)$ の $x$ と $y$ がどちらも時刻 $t$ の関数なら、次の式が成り立ちます。変数が3つ以上でも、同じ形の項を足します。
    $ upright(d) / (upright(d) t) f(x(t), y(t)) = (partial f) / (partial x) (dif x) / (dif t) + (partial f) / (partial y) (dif y) / (dif t) $
]

#part[拘束と自由度]

#step(1, [動ける範囲を決める条件])[
  振り子のおもりの位置を $(x, y)$ で表します。$x$ は水平、$y$ は鉛直上向きで、原点 O は糸の支点です。

  糸がたるまない限り、おもりは支点からいつも $ell$ の距離にあるので、すべての時刻で
  $ x^2 + y^2 = ell^2 $
  が成り立ちます。おもりは平面の上のどこへでも行けるわけではなく、この円の上しか動けません（図1.1 (a)）。

  ほかにも、針金に通したビーズは針金の上しか動けず、長さ $d$ の軽い棒でつないだ2つのおもりは、位置ベクトル $bold(r)_1$、$bold(r)_2$ がいつも $|bold(r)_1 - bold(r)_2| = d$ を満たします。

  どれも、物体の座標のあいだに、運動のあいだずっと成り立つ式があります。
]

#definition(title: [定義　拘束と自由度])[
  糸や棒などのしくみのために、物体がどう動いても座標（と時刻）のあいだにいつも成り立つ式があるとき、その式を#strong[拘束]（constraint）の条件と呼びます。

  すべての物体の位置の組（系の配置）を決めるのに必要な、たがいに独立な量の数を、#strong[自由度]（degrees of freedom）と呼びます。

  大きさを考えない $N$ 個の物体が空間を動き、たがいに独立な拘束の条件が $c$ 本あれば、自由度は $3 N - c$ です。
]

#zu("1.1", fig11, [長さ $ell$ の振り子。(a) 座標 $(x, y)$ では、おもりは点線の円の上に縛られ、重力（青）のほかに、大きさの前もってわからない張力（赤）がはたらく。(b) 鉛直下向きからの角 $theta$ を1つ決めれば、おもりの位置が決まる。])

#step(2, [自由度を数える])[
  定義のとおりに、いくつかの系の自由度を数えます。

  - 空間を自由に動く1つの物体：座標 $x$、$y$、$z$ がどれも勝手な値をとれるので、自由度は3です。$N$ 個なら $3 N$ です。
  - 平面の中で振れる振り子：平面の点の座標は2つで、拘束の条件 $x^2 + y^2 = ell^2$ が1本あるので、自由度は $2 - 1 = 1$ です。
  - 長さ $d$ の軽い棒でつないだ、空間の2つのおもり：座標は6つで、拘束の条件 $|bold(r)_1 - bold(r)_2| = d$ が1本あるので、自由度は $6 - 1 = 5$ です。棒の中点の位置（3つ）と、棒の向き（2つの角）を決めれば、2つのおもりの位置が決まることとも合います。
]

#misread[
  「自由度は、物体の数の3倍」は誤りです。それは物体が空間を自由に動けるときだけで、拘束の条件が1本あるごとに、自由度は1つ減ります。

  また、ほかの条件から導ける式は独立でないので、数えません。$x^2 + y^2 = ell^2$ と $2 x^2 + 2 y^2 = 2 ell^2$ は1本ですし、$x = 0$、$y = 0$、$x + y = 0$ は2本です。
]

#part[一般化座標]

#step(3, [角を座標にする])[
  振り子のおもりの位置は、糸が鉛直下向きとなす角 $theta$ を1つ決めれば決まります（図1.1 (b)）。$theta$ は、支点の真下から右へ振れる向きを正とします。おもりの座標は
  $ x = ell sin theta, quad y = -ell cos theta $
  です。$theta$ がどんな値でも、$x^2 + y^2 = ell^2 (sin^2 theta + cos^2 theta) = ell^2$ なので、拘束の条件は自動的に満たされます。自由度と同じ数（1つ）の量 $theta$ で、位置がもれなく表されました。

  $x$ と $y$ を使うと、拘束の条件を別に覚えておく必要がありましたが、$theta$ を使うと、条件は座標の中にしまい込まれます。
]

#definition(title: [定義　一般化座標])[
  自由度 $n$ の系で、すべての物体の位置を決める $n$ 個の量 $q_1, dots, q_n$ を、#strong[一般化座標]（generalized coordinates）と呼びます。

  各物体の位置は $q_1, dots, q_n$ と時刻 $t$ の関数で書け、$q_1, dots, q_n$ が（決めた範囲の中で）どんな値をとっても、拘束の条件は自動的に満たされます。

  一般化座標は、長さでも角でも、そのほかの量でもかまいません。
]

#step(4, [位置が、時刻にもよる場合])[
  水平な面の上で、まっすぐな棒が、原点を通る鉛直な軸のまわりに一定の角速度 $omega$ で回っています。

  棒には小さなビーズが通してあり、ビーズは棒に沿って自由にすべります（図1.2）。棒は、時刻 $t$ に $x$ 軸と角 $omega t$ をなすとします。

  ビーズの位置は、棒に沿って原点から測った位置 $r$（原点の反対側では負）を1つ決めれば
  $ x = r cos omega t, quad y = r sin omega t $
  と決まります。面の上の点の座標は2つで、「棒の上にある」という拘束の条件 $x sin omega t - y cos omega t = 0$ が1本あるので、自由度は1で、一般化座標は $r$ です。

  振り子と違うのは、$r$ を決めても、位置が時刻 $t$ によって変わることです。拘束の条件の式が時刻 $t$ を含み、棒の向きとともに動くからです。

  一般化座標の定義で「$q_1, dots, q_n$ と時刻 $t$ の関数」と書いたのは、このような場合も含めるためです。
]

#zu("1.2", fig12, [水平な面の上で、一定の角速度 $omega$ で回る棒に通したビーズ（上から見た図）。棒が $x$ 軸となす角は $omega t$。棒に沿って原点から測った位置 $r$ を一般化座標にすると、位置は $r$ と時刻 $t$ で決まる。])

#misread[
  「一般化座標は、$x$、$y$、$z$ のように長さでなければならない」は誤りです。振り子の $theta$ のような角でもよく、単位はばらばらでかまいません。

  また、選び方は1通りではありません。振り子でも、$theta$ の代わりに $x$ を一般化座標にすることもできます（$-pi \/ 2 < theta < pi \/ 2$ の範囲なら、$x$ から $theta$ が決まります）。選び方によって、あとの計算の手間が変わるだけです。
]

#part[時間微分と運動エネルギー]

#step(5, [時刻での微分を、点で書く])[
  これまでの巻で $x'$ とも書いた時刻 $t$ での微分を、この巻からは文字の上の点で書きます。
  $ dot(x) = (dif x) / (dif t), quad dot.double(x) = (dif^2 x) / (dif t^2) $
  一般化座標 $q_j$ の時間微分は $dot(q)_j$ です。式の中に時間微分がたくさん出てくるので、短く書けるようにするためです。

  （第2〜4節では、時刻ではない変数 $x$ での微分を、$y' = upright(d) y \/ upright(d) x$ のように「′」で書きます。）

  振り子では、$x = ell sin theta$ を $t$ で微分すると、$theta$ が時刻の関数なので、合成関数の微分から $dot(x) = ell dot(theta) cos theta$ です。

  同じように $dot(y) = ell dot(theta) sin theta$ です。速さの2乗は
  $ dot(x)^2 + dot(y)^2 = ell^2 dot(theta)^2 (cos^2 theta + sin^2 theta) = ell^2 dot(theta)^2 $
  です。おもりは半径 $ell$ の円の上を角速度 $dot(theta)$ で動くので、速さは $ell |dot(theta)|$ で、これと合います。
]

#step(6, [運動エネルギーを、一般化座標で書く])[
  この巻では、運動エネルギーを $T$ と書きます（第1巻の $K$ と同じものです。第9巻と同じく、解析力学の多くの本に合わせて $T$ を使います）。振り子のおもりの運動エネルギーは、ステップ5から
  $ T = 1 / 2 m (dot(x)^2 + dot(y)^2) = 1 / 2 m ell^2 dot(theta)^2 $
  です。

  一般の場合も、同じ手順で書けます。物体の座標 $x$ が、一般化座標と時刻の関数 $x(q_1, dots, q_n, t)$ なら、時刻 $t$ も変数の1つと見て、多変数の連鎖律を使います。

  $t$ の変わる速さは $dif t \/ upright(d) t = 1$ なので
  $ dot(x) = (partial x) / (partial q_1) dot(q)_1 + dots.c + (partial x) / (partial q_n) dot(q)_n + (partial x) / (partial t) $
  です。$y$、$z$ も同じです。速度の成分は、$dot(q)_1, dots, dot(q)_n$ の1次式（と、時刻による項）になります。運動エネルギーは速度の成分の2乗の和なので、$dot(q)_j$ について2次の式です。
]

#example("read-1",title: [平面の極座標と、回る棒の上のビーズ])[
  平面を自由に動く質量 $m$ の物体を、極座標 $(r, phi)$ で表します（自由度2）。$x = r cos phi$、$y = r sin phi$ を時刻で微分すると
  $ dot(x) = dot(r) cos phi - r dot(phi) sin phi, quad dot(y) = dot(r) sin phi + r dot(phi) cos phi $
  です。2乗して足すと、$dot(r) dot(phi)$ の項は打ち消し合い、$cos^2 phi + sin^2 phi = 1$ から
  $ T = 1 / 2 m (dot(r)^2 + r^2 dot(phi)^2) $
  です。第6巻第4節の速度の式で、2つの成分を2乗して足したものと同じです。

  回る棒の上のビーズ（ステップ4）は、この式で $phi = omega t$、$dot(phi) = omega$ としたものです。
  $ T = 1 / 2 m (dot(r)^2 + r^2 omega^2) $
  2つ目の項は $dot(r)$ を含みません。ビーズが棒の上で止まっていても（$dot(r) = 0$）、棒といっしょに回っているので、運動エネルギーをもつからです。

  これが、ステップ6の「時刻による項」から来る部分です。
]

#readeq[
  - #strong[意味]：$dot(r)^2$ は中心から遠ざかる動き、$r^2 dot(phi)^2$ は中心のまわりを回る動きの分です。2つの動きの向きは垂直なので、2乗の和になります。
  - #strong[符号]：どちらの項も2乗なので、$T$ は0以上です。遠ざかっても近づいても（$dot(r)$ の符号によらず）、同じ運動エネルギーです。
  - #strong[単位]：$r^2 dot(phi)^2$ は $"m"^2 times ("rad/s")^2$ で、rad は単位のない数なので $"m"^2"/s"^2$ です。$dot(r)^2$ と同じ単位です。
  - #strong[確かめ]：$r$ を一定の $ell$ にすると、$T = (1 \/ 2) m ell^2 dot(phi)^2$ で、振り子の式（ステップ6）と同じ形に戻ります。
]

#stuck[
  #qa(
    [$theta$ と $dot(theta)$ は、どちらも時刻の関数なのに、なぜ別々の文字のように扱うのですか。],
    [ある時刻の振り子のようすは、位置（$theta$）だけでは決まらず、そのときの動く速さ（$dot(theta)$）も決めて初めて決まります。同じ $theta$ でも、$dot(theta)$ は自由に選べます。運動エネルギーは、ある時刻の $theta$ と $dot(theta)$ の値から計算できる量なので、$T$ を「$theta$ と $dot(theta)$ の関数」と見ます。第5節からは、この見方が大切になります。],
  )
]

#summary[自由度だけの数の一般化座標 $q_j$ を選ぶと、拘束の条件は自動的に満たされます。\ 運動エネルギーは、$q_j$ と $dot(q)_j$（と時刻）の式になります。]

#exercise("E1-0", [棒の上で止まっているのに動く点],kind:[例題])[
水平な向きを $x$、鉛直上向きを $y$ とします。まっすぐな棒が $y=x+V t$（$V>0$）を保って上がり、その上をビーズが動きます。

一般化座標を $q=x$ としたとき、$dot(q)=0$ ならビーズは地面から見て止まっていますか。地面から見た速さがいちばん小さくなる $dot(q)$ も求めましょう。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  次の系の拘束の条件を式で書き、自由度を求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1つの平面の中だけを動く2つのおもりを、長さ $d$ の軽い棒でつないだもの（一般化座標も1組選びなさい）],
    [(2)　半径 $R$ の球面の上だけを動く点],
    [(3)　空間で、3つのおもりを、長さの決まった3本の軽い棒で三角形につないだもの],
  )
]

#exercise("s1.2", [1.2])[
  長さ $ell$ の振り子の支点が、水平に $x_upright(s) = A cos omega t$ と振動しています（$A$、$omega$ は定数）。おもり（質量 $m$）は鉛直な平面の中で振れ、糸の角 $theta$ は鉛直下向きから $x$ の正の向きに測り、糸は張っているとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　おもりの座標 $(x, y)$ を、$theta$ と $t$ で書きなさい（$y$ は鉛直上向き、支点の高さを $y = 0$ とします）。],
    [(2)　おもりの運動エネルギーを、$theta$、$dot(theta)$、$t$ で書きなさい。],
  )
]

#exercise("s1.3", [1.3])[
  長さ $ell$ の伸びない糸が張ったまま、おもりが支点のまわりの球面の上を動きます（球面振り子）。糸が鉛直下向きとなす角を $theta$、糸を水平な面に映した向きが $x$ 軸となす角を $phi$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　自由度を求め、おもりの座標を $theta$ と $phi$ で書きなさい（$z$ 軸は鉛直上向き、支点を原点とします）。],
    [(2)　速さの2乗が $ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta)$ であることを示しなさい。],
  )
]

#deepdive[
  拘束の条件が、座標の式ではなく、速度を含む式でしか書けない場合もあります（床の上を、すべらずに転がる円板など）。

  そのような系では、一般化座標の数と、動ける向きの数が一致しません。この巻では、座標のあいだの式で書ける拘束だけを扱います。

  剛体の向きを決める3つの角（オイラー角）は、第13巻第6節「オイラー角」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([拘束の条件を式で書き、系の自由度を数えられる], [ステップ1・2、拘束と自由度の定義、よくある誤解（自由度）、確認問題1.1・1.3]),
  ([一般化座標を選び、物体の位置を一般化座標と時刻の関数として書ける], [ステップ3・4、一般化座標の定義、図1.1・1.2、よくある誤解（一般化座標）、確認問題1.1(1)・1.2・1.3]),
  ([時間微分を点で書き、運動エネルギーを一般化座標とその時間微分で書ける], [ステップ5・6、#study-ref("read-1")[解説例「平面の極座標と、回る棒の上のビーズ」]、式を読む、手が止まりやすいところ、確認問題1.2・1.3]),
)

#nextsec([第2節　汎関数と変分])[
  一般化座標を選べば、位置は少ない数で表せます。では、その座標がどう時間変化するかを、力のベクトルを使わずに決めるには、どうすればよいでしょうか。

  答えの鍵は、「動き方全体」に1つの数を対応させ、動き方を少しずらしても、その数が（ずらし方の1次の近似で）変わらない動き方を探す、という考え方です。

  次の節では、その準備として、関数全体に1つの数を対応させる汎関数と、その変わり方である変分を学びます。
]
]
