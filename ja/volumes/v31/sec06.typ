#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：点電荷の電気力線。(a)止まった電荷：16本が等しい角度で放射状に出る。
// (b) β = 0.8で右へ動く電荷：同じ16本が、いまの位置から放射状に、運動に垂直な向きへ集まる（tan θ = γ tan θ′）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(cx, g, title) = {
    for k in range(16) {
      let a = k * 22.5deg
      let ang = calc.atan2(calc.cos(a), g * calc.sin(a))
      line((cx + 0.18 * calc.cos(ang), 0.18 * calc.sin(ang)), (cx + 1.6 * calc.cos(ang), 1.6 * calc.sin(ang)), stroke: 0.8pt + c.blue)
    }
    circle((cx, 0), radius: 0.09, fill: c.orange, stroke: none)
    content((cx, -2.0), lab(size: 8pt, title))
  }
  panel(0, 1.0, [(a)止まった電荷])
  panel(4.6, 5 / 3, [(b) $beta = 0.8$で動く電荷])
  arr((6.0, -0.35), (6.7, -0.35), color: c.orange, w: 1.1pt)
  content((6.75, -0.35), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(V)$])
})

#opener(no: 6, title: [動く点電荷の場], subtitle: [クーロンの電場を変換すると、運動に垂直な向きに集まる])

#goals(time: [80〜100分],
  [止まった点電荷のクーロンの電場を変換して、一定の速度で動く点電荷の電場と磁場（#strong[等速運動する電荷の場]）を求められる],
  [電場が「いまの位置」から放射状に出て、運動に垂直な向きに強くなることを、式と図で説明できる],
  [一定の速度で動く電荷では、第28巻のリエナール-ヴィーヒェルトポテンシャルが、第2節のポテンシャルと同じになることを確かめられる],
)

#prereq[第4巻第7節（連鎖律）、第2・5節（動く点電荷のポテンシャル、電磁場のローレンツ変換）、第28巻第9節（リエナール-ヴィーヒェルトポテンシャル）、第29巻第3節（ローレンツ変換）、第17巻第2・4節（クーロンの電場、ガウスの法則）、第19巻第4節（ビオ-サバールの法則）]

#part[なぜこれが必要？]

動く点電荷の場を求めるには、第28巻第9節で学んだ遅延ポテンシャルを微分する方法があります。電荷の位置と速度をどの時刻で評価するかが計算の要点です。

等速運動なら、電荷と一緒に動く慣性系を選べます。この系では電荷が静止し、クーロンの電場だけが残ります。

この電場を第5節の式で実験室の系へ戻し、遅延ポテンシャルから得る結果と比べます。

#recall(src: [第2・5節、第4巻第7節、第28巻第9節、第29巻第3節、第17巻第2・4節、第19巻第4節])[
  - 電磁場のローレンツ変換（第5節）：$x$の向きに速さ$V$で動くS′では
    $ E'_x = E_x, quad E'_y = gamma (E_y - V B_z), quad E'_z = gamma (E_z + V B_y) $
    $ B'_x = B_x, quad B'_y = gamma (B_y + V / c^2 E_z), quad B'_z = gamma (B_z - V / c^2 E_y) $
    です。S′からSへ戻すときは、$V$を$-V$にします。
  - ローレンツ変換（第29巻第3節）：$x' = gamma (x - V t)$、$y' = y$、$z' = z$です。
  - 連鎖律（第4巻第7節）：$X=x-V t$を通して時刻に依存する関数では$partial_t f=-V partial_X f$です。
  - 動く点電荷のポテンシャル（第2節）：Sの$x$軸の上を速さ$V$で動き、$t = 0$に原点を通る点電荷$q$のポテンシャルは
    $ phi = (gamma q) / (4 pi epsilon_0 r'), quad bold(A) = bold(V) / c^2 phi, quad r' = sqrt(gamma^2 (x - V t)^2 + y^2 + z^2) $
    です。
  - リエナール-ヴィーヒェルトポテンシャル（第28巻第9節）：動く点電荷のポテンシャルは
    $ phi = q / (4 pi epsilon_0 (R - bold(R) dot bold(v) \/ c)), quad bold(A) = bold(v) / c^2 phi $
    です。$bold(R)$は、遅れた時刻$t_"r"$の電荷の位置から観測する点へのベクトル、$bold(v)$はそのときの速度で、$t_"r"$は$c (t - t_"r") = R$で決まります。
  - クーロンの電場とガウスの法則（第17巻第2・4節）：原点に止まった点電荷の電場は$bold(E) = q bold(r) \/ (4 pi epsilon_0 r^3)$です。閉じた面から出る電場の流束は、中の電荷の$1 \/ epsilon_0$倍です。
  - ビオ-サバールの法則（第19巻第4節）：電流の小さな部分$I dif bold(l)$を、動く点電荷の$q bold(v)$に置きかえた$bold(B) = mu_0 q bold(v) times hat(bold(R)) \/ (4 pi R^2)$（$bold(R)$は電荷から観測する点へのベクトル）は、$v$が光よりずっと遅いときだけの近似でした。
]

#part[クーロンの電場を変換する]

#step(1, [止まった電荷の系から戻す])[
  電荷と一緒に動くS′では、電荷は原点に止まっているので
  $ bold(E)' = q / (4 pi epsilon_0 r'^3) (x', y', z'), quad bold(B)' = bold(0) $
  です。Sへ戻す変換（$V$を$-V$にする）に$bold(B)' = bold(0)$を入れると
  $ E_x = E'_x, quad E_y = gamma E'_y, quad E_z = gamma E'_z, quad B_x = 0, quad B_y = -(gamma V) / c^2 E'_z, quad B_z = (gamma V) / c^2 E'_y $
  です。$x' = gamma (x - V t)$、$y' = y$、$z' = z$を入れると、$x$成分にも$gamma$が1つ出てくるので
  $ bold(E) = (gamma q) / (4 pi epsilon_0 r'^3) (x - V t, y, z), quad bold(B) = (bold(V) times bold(E)) / c^2, quad r' = sqrt(gamma^2 (x - V t)^2 + y^2 + z^2) $
  です。$bold(B)$の形は、$bold(V) = (V, 0, 0)$のとき$bold(V) times bold(E) = (0, -V E_z, V E_y)$となることから確かめられます。
]

#readeq[
  - #strong[いまの位置から放射状]：$(x - V t, y, z)$は、時刻$t$の電荷の位置$(V t, 0, 0)$から観測する点へのベクトル$bold(R)$です（思い出そうの$bold(R)$は遅れた位置から）。電場は#emph[いまの位置]を基準に、正電荷なら外向き、負電荷なら内向きです。
  - #strong[磁場]：$bold(B) = bold(V) times bold(E) \/ c^2$は、運動の向きの直線のまわりを回ります。$V << c$では$gamma approx 1$で、$bold(E)$はクーロンの電場になり、$bold(B) approx mu_0 q bold(V) times hat(bold(R)) \/ (4 pi R^2)$（$mu_0 = 1 \/ (epsilon_0 c^2)$）です。「思い出そう」の近似の式が、遅いときの極限として出てきました。この節の式は、光速未満の任意の一定速度で成り立ちます。
]

#step(2, [向きによる強さのちがいを調べる])[
  $bold(R)$の大きさを$R$とし、$bold(R)$と運動の向きのなす角を$theta$とすると、$x - V t = R cos theta$、$sqrt(y^2 + z^2) = R sin theta$です。
  $ r'^2 &= gamma^2 R^2 cos^2 theta + R^2 sin^2 theta = gamma^2 R^2 (cos^2 theta + (1 - beta^2) sin^2 theta) \
  &= gamma^2 R^2 (1 - beta^2 sin^2 theta) $
  です。ステップ1の電場の大きさ$gamma abs(q) R \/ (4 pi epsilon_0 r'^3)$に入れると、$gamma \/ gamma^3 = 1 - beta^2$から
  $ E = (gamma abs(q) R) / (4 pi epsilon_0 gamma^3 R^3 (1 - beta^2 sin^2 theta)^(3\/2)) = abs(q) / (4 pi epsilon_0) (1 - beta^2) / (R^2 (1 - beta^2 sin^2 theta)^(3\/2)) $
  です。
]

#definition(title: [定義　等速運動する電荷の場])[
  一定の速度$bold(V)$で動く点電荷$q$の、いまの位置からのベクトル$bold(R)$（$bold(V)$となす角$theta$）の点の電場と磁場
  $ bold(E) = q / (4 pi epsilon_0) (1 - beta^2) / (R^2 (1 - beta^2 sin^2 theta)^(3\/2)) hat(bold(R)), quad bold(B) = (bold(V) times bold(E)) / c^2 $
  を、#strong[等速運動する電荷の場]（field of a uniformly moving charge）と呼びます。
]

#readeq[
  - #strong[前と後ろ]：$theta = 0$と$180 degree$では$sin theta = 0$で、$E = abs(q) \/ (4 pi epsilon_0 gamma^2 R^2)$です。クーロンの電場の$1 \/ gamma^2$倍に弱くなります。
  - #strong[真横]：$theta = 90 degree$では$E = gamma abs(q) \/ (4 pi epsilon_0 R^2)$で、$gamma$倍に強くなります。電場は、運動に垂直な向きに集まります（図6.1）。
  - #strong[確かめ]：$beta = 0$なら、クーロンの電場に戻ります。
  - #strong[単位]：$beta$を含む分数は単位のない数なので、$bold(E)$はV/m、$bold(V) times bold(E) \/ c^2$はTです。
]

#zu("6.1", fig61, [点電荷から出る電気力線（16本）。(a)止まった電荷では、等しい角度で出る。(b) $beta = 0.8$で動く電荷では、同じ16本が、いまの位置から放射状に、運動に垂直な向きへ集まる。S′で運動の向きから角度$theta'$の力線の上の点$(x', y')$は、Sでは$x - V t = x' \/ gamma$、$y = y'$なので、$tan theta = gamma tan theta'$の向きになる。])

#example("read-9",split:false,title: [速い電子が通り過ぎるときの電場])[
  電子（電荷の大きさ$e = 1.6 times 10^(-19)$~C）が、$beta = 0.99$で直線の上を通り過ぎます。直線から$b = 1.0$~mm離れた点Pで、電場を測ります。

  $e \/ (4 pi epsilon_0) = 1.44 times 10^(-9)$~V·mです。

  $gamma = 1 \/ sqrt(1 - 0.99^2) approx 7.09$です。最も近づいた瞬間（$theta = 90 degree$）の電場は
  $ E_"max" = (gamma e) / (4 pi epsilon_0 b^2) = 7.09 times (1.44 times 10^(-9)) / (1.0 times 10^(-3))^2 "V/m" approx 1.0 times 10^(-2) "V/m" $
  です。最も近づく時刻を$t = 0$とすると、Pでは$x - V t = -V t$、$y = b$なので、運動に垂直な成分は
  $ E_perp = (gamma e b) / (4 pi epsilon_0 (gamma^2 V^2 t^2 + b^2)^(3\/2)) = E_"max" / (1 + (gamma V t \/ b)^2)^(3\/2) $
  です。これが$E_"max"$の半分以上になるのは
  $ 1 + ((gamma V t) / b)^2 <= 2^(2\/3), quad "つまり" quad abs(t) <= (0.766 b) / (gamma V) $
  のあいだで、その長さは
  $ Delta t = (1.53 b) / (gamma V) = (1.53 times 1.0 times 10^(-3)) / (7.09 times 0.99 times 3.0 times 10^8) "s" approx 7.3 times 10^(-13) "s" $
  です。電子が速いほど電場の最大値が大きくなり、電場が最大値の半分を超える時間は短くなります。
]

#part[リエナール-ヴィーヒェルトポテンシャルと比べる]

#step(3, [遅れた時刻を求める])[
  このステップと次のステップだけは、$bold(R)$を、思い出そうのリエナール-ヴィーヒェルトポテンシャルと同じく、遅れた位置からのベクトルとします。

  電荷は時刻$t'$に$(V t', 0, 0)$にあります。点$(x, y, z)$、時刻$t$について、$X = x - V t$、$s^2 = y^2 + z^2$とおきます。光が遅れた位置から$R$だけ進むあいだに、電荷は$beta R$だけ進むので、遅れた位置からのベクトル$bold(R)$の$x$成分は$x - V t_"r" = X + beta R$です。$R^2$を成分で書くと
  $ R^2 = (X + beta R)^2 + s^2, quad "つまり" quad (1 - beta^2) R^2 - 2 beta X R - (X^2 + s^2) = 0 $
  です。解の公式の根号の中は$beta^2 X^2 + (1 - beta^2)(X^2 + s^2) = X^2 + (1 - beta^2) s^2$なので、$R > 0$の解は
  $ R = (beta X + sqrt(X^2 + (1 - beta^2) s^2)) / (1 - beta^2) $
  です。
]

#step(4, [分母を計算する])[
  $bold(R) dot bold(V) \/ c = beta (X + beta R)$なので、ステップ3の$R$を入れると
  $ R - (bold(R) dot bold(V)) / c = (1 - beta^2) R - beta X = sqrt(X^2 + (1 - beta^2) s^2) $
  です。$gamma^2 X^2 + s^2 = gamma^2 (X^2 + (1 - beta^2) s^2)$から、これは$r' \/ gamma$に等しいので
  $ phi = q / (4 pi epsilon_0 (R - bold(R) dot bold(V) \/ c)) = (gamma q) / (4 pi epsilon_0 r') $
  です。スカラーポテンシャルも$bold(A)=frac(bold(V) phi,c^2)$も第2節の結果と一致します。したがって、微分して得る電場と磁場も一致します。

  これで、第28巻第9節の深追い注意の予告（加速度を含まない$1 \/ R^2$の部分が、一定の速度で動く電荷の場になること）と、同じ節の確認問題9.3の結果を、ローレンツ変換から確かめたことになります。
]

#stuck[
  #qa(
    [前と後ろで電場が弱くなるのに、ガウスの法則は成り立ちますか。],
    [成り立ちます。いまの位置を中心とする球面で流束を計算すると、横の強い部分と前後の弱い部分が合わさって、ちょうど$q \/ epsilon_0$になります（確認問題6.2）。],
  )
  #qa(
    [Sへ戻すとき、$E_x = E'_x$なのに、$x$成分にも$gamma$がつくのはなぜですか。],
    [場の成分としては$E_x = E'_x$です。$gamma$は、$E'_x$に入っている座標$x' = gamma (x - V t)$から出てきます。同じ点を、Sの座標で書き直したためです。],
  )
]

#misread[
  「電場がいまの位置から出ているのは、電荷の位置が一瞬で伝わるから」は誤りです。点Pの場を決めるのは、遅れた時刻の位置と速度（加速していれば加速度も）です（ステップ3・4）。

  速度が一定なら、遅れた時刻の位置から、その速度のまま進んだ先がいまの位置なので、場がいまの位置を向きます。

  途中で電荷の速度が変わると、その知らせが光の速さで届くまで、遠くの場は「そのまま進んでいたら、いるはずの位置」を向いたままです。
]

#summary[電場は電荷の現在位置と観測点を結ぶ直線に沿い、同じ距離なら真横で最も強くなります。\ 磁場は$bold(B) = bold(V) times bold(E) \/ c^2$です。]

#exercise("E6-0", [2つの検出器で速さを測る],kind:[例題])[
正の点電荷が$x$軸上を$+x$向きに等速で進んでいます。原点を通る瞬間に、$(0,d,0)$で測った電場の大きさは$(d,0,0)$での値の$125/64$倍でした。

$d>0$です。速さを求め、各点の磁場の向きか、磁場が0であることを答えてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  電荷$q$（$q \/ (4 pi epsilon_0) = 9.0$~V·m）が、$beta = 0.60$で$+x$の向きに動き、時刻$t = 0$に原点を通ります。$t = 0$のときを考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点$(1.0 "m", 0, 0)$と点$(0, 1.0 "m", 0)$の電場の大きさを求めなさい。],
    [(2)　点$(0, 1.0 "m", 0)$の磁場の大きさと向きを求めなさい（$c = 3.0 times 10^8$~m/s）。],
  )
]

#exercise("s6.2", [6.2])[
  いまの位置を中心とする半径$R$の球面から出る電場の流束が$q \/ epsilon_0$であることを確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$u = cos theta$とおくと、流束が$(q \/ (2 epsilon_0)) integral_(-1)^1 (1 - beta^2) \/ (1 - beta^2 + beta^2 u^2)^(3\/2) dif u$と書けることを示しなさい。],
    [(2)　$u \/ sqrt(1 - beta^2 + beta^2 u^2)$を$u$で微分し、(1)の積分が2であることを示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  第2節のポテンシャル$phi = gamma q \/ (4 pi epsilon_0 r')$、$bold(A) = bold(V) phi \/ c^2$から、$bold(E) = -nabla phi - partial bold(A) \/ partial t$の$E_x$と$E_y$を計算し、ステップ1の結果と同じになることを確かめなさい。
]

#exercise("s6.4", [6.4])[
  点電荷が$+x$向きに$0.60c$で等速運動し、時刻0に原点を通ります。時刻$t = 0$の点$(0.60 "m", 1.0 "m", 0)$を考えます。遅れた位置からこの点までの距離$R$を求め、$R - bold(R) dot bold(V) \/ c$が、第2節の$r' \/ gamma$と同じになることを確かめなさい。
]

#deepdive[
  速さが光に近いと、場は運動に垂直な薄い円盤に集まって、$E approx c B$になります（$bold(E) perp bold(B)$は、どの速さでも成り立ちます）。

  通り過ぎるのを横から見ると、短い電磁波のパルスとほとんど区別がつきません。高エネルギーの粒子の衝突では、このパルスを光子の集まりとみなして計算する方法（ワイツゼッカー-ウィリアムズの方法）が使われます。

  また、「よくある誤解」の欄の、途中で速度が変わる場合には、遠くの場と近くの場をつなぐ部分の力線が折れ曲がり、その折れ曲がりが外へ広がっていくのが、第28巻で見た放射です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([クーロンの電場を変換して、一定の速度で動く点電荷の電場と磁場を求められる], [ステップ1、式を読む、手が止まりやすいところ、確認問題6.1・6.3、第4巻第7節]),
  ([電場が現在位置を基準に放射状に分布し、真横で最も強くなる理由を説明できる], [ステップ2、定義、式を読む、図6.1、#study-ref("read-9")[解説例「速い電子が通り過ぎるときの電場」]、よくある誤解、確認問題6.2、第17巻第4節]),
  ([リエナール-ヴィーヒェルトポテンシャルが第2節のポテンシャルと同じになることを確かめられる], [ステップ3・4、確認問題6.4]),
)

#nextsec([第7節　荷電粒子のラグランジアン])[
  電磁場の中の荷電粒子の運動を、ラグランジアンと最小作用の原理で書きます。
]
]
