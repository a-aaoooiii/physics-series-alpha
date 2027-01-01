#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：動く点電荷の軌道（灰色の曲線）と、点Pのポテンシャルを決める遅れた位置。
// 遅れた位置w(t_r)からPまでの距離Rを光が進むあいだに、電荷は今の位置w(t)まで進む。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let traj(u) = (u, 0.18 * u * u - 0.2)
  curve(traj, -2.6, 2.4, n: 80, stroke: (paint: c.line, thickness: 2pt))
  let ur = -1.3
  let un = 1.6
  let pr = traj(ur)
  let pn = traj(un)
  let P = (0.9, 2.6)
  // 遅れた位置からPへ
  arr(pr, P, color: c.blue, w: 1.1pt)
  content(((pr.at(0) + P.at(0)) / 2 - 0.12, (pr.at(1) + P.at(1)) / 2 + 0.05), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(R)$])
  // 今の位置からPへ（点線）
  line(pn, P, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 遅れた位置での速度
  let dv = (1.0, 2 * 0.18 * ur)
  let nv = calc.sqrt(dv.at(0) * dv.at(0) + dv.at(1) * dv.at(1))
  arr(pr, (pr.at(0) + 0.8 * dv.at(0) / nv, pr.at(1) + 0.8 * dv.at(1) / nv), color: c.orange, w: 1pt)
  content((pr.at(0) + 0.8 * dv.at(0) / nv + 0.05, pr.at(1) + 0.8 * dv.at(1) / nv - 0.18), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$bold(v)(t_"r")$])
  circle(pr, radius: 0.08, fill: c.ink, stroke: none)
  circle(pn, radius: 0.08, fill: white, stroke: 1pt + c.ink)
  circle(P, radius: 0.06, fill: c.blue, stroke: none)
  content((P.at(0) + 0.12, P.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[P（時刻$t$）])
  content((pr.at(0) - 0.12, pr.at(1) - 0.12), anchor: "north-east", lab(size: 8pt)[遅れた位置$bold(w)(t_"r")$])
  content((pn.at(0) + 0.14, pn.at(1) - 0.24), anchor: "west", lab(size: 8pt)[今の位置$bold(w)(t)$])
})

#opener(no: 9, title: [動く点電荷のポテンシャル], subtitle: [遅れた位置と、近づく電荷の「伸び」])

#goals(time: [80〜100分],
  [点電荷の遅延ポテンシャルを時間のデルタ関数で書き、デルタ関数の変数変換で積分できる],
  [#strong[リエナール-ヴィーヒェルトポテンシャル]を導き、係数$1 \/ (1 - hat(bold(R)) dot bold(v) \/ c)$が出るわけを説明できる],
  [一定の速度で動く電荷のポテンシャルを求め、運動の向きの直線上では今の位置からの距離で決まることを示せる],
)

#prereq[第1節（遅延ポテンシャル）、第5節（ゆっくり動く点電荷）、第10巻第8節（デルタ関数の変数変換）、第15巻第7節（3次元のデルタ関数）、第17巻第6節（点電荷の電荷密度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5〜8節では、電荷の速さが光よりずっと遅いとしてきました。加速器の電子や宇宙の高エネルギーの粒子は、光に近い速さで動きます。

この節では、速さによらず使える、動く1つの点電荷のポテンシャルを、遅延ポテンシャルから正確に求めます。

カギになるのは、第10巻のデルタ関数の変数変換です。

#recall(src: [第1・5節、第10巻第8節、第15巻第7節、第17巻第6節])[
  - 遅延ポテンシャル（第1節）：$R = abs(bold(r) - bold(r)')$、$t_"r" = t - R \/ c$として
    $ phi(bold(r), t) = 1 / (4 pi epsilon_0) integral (rho(bold(r)', t_"r")) / R dif V', quad bold(A)(bold(r), t) = mu_0 / (4 pi) integral (bold(J)(bold(r)', t_"r")) / R dif V' $
  - 3次元のデルタ関数（第15巻第7節）：$integral f(bold(r)') delta^3 (bold(r)' - bold(r)_0) dif V' = f(bold(r)_0)$です。点電荷$q$の電荷密度は$q delta^3 (bold(r)' - bold(r)_0)$と書けます（第17巻第6節）。
  - デルタ関数の変数変換（第10巻第8節）：$g(x)$が0になる点$x_i$で$g'(x_i) != 0$なら、$delta(g(x)) = sum_i delta(x - x_i) \/ abs(g'(x_i))$です。
  - ゆっくり動く点電荷（第5節）：遠くでは$bold(A) approx mu_0 q bold(v) \/ (4 pi r)$でした。
]

#part[遅れた時刻]

#step(1, [点電荷の電荷密度と電流密度])[
  電荷$q$が、軌道$bold(w)(t')$にそって、速度$bold(v)(t') = dot(bold(w))(t')$で動くとします（速さは光より遅いとします）。電荷密度と電流密度は、次のとおりです。
  $ rho(bold(r)', t') = q delta^3 (bold(r)' - bold(w)(t')), quad bold(J)(bold(r)', t') = q bold(v)(t') delta^3 (bold(r)' - bold(w)(t')) $
]

#step(2, [遅れを時間のデルタ関数で書く])[
  遅延ポテンシャルの$rho(bold(r)', t_"r")$では、$t_"r"$も$bold(r)'$によるので、$delta^3$で$bold(r)' = bold(w)(t_"r")$とおくだけでは済みません。

  そこで、時刻$t'$についての積分で書き直します。
  $ rho(bold(r)', t - R / c) = integral rho(bold(r)', t') delta(t' - t + R / c) dif t' $
  です。これを$phi$に入れ、先に空間の積分をすると、$delta^3$で$bold(r)' = bold(w)(t')$になり
  $ phi(bold(r), t) = q / (4 pi epsilon_0) integral (delta(t' - t + abs(bold(r) - bold(w)(t')) \/ c)) / abs(bold(r) - bold(w)(t')) dif t' $
  です。空間の積分が先に片づくところが、この書き方の利点です。
]

#step(3, [遅れた時刻は1つだけ])[
  デルタ関数の中を$g(t') = t' - t + abs(bold(r) - bold(w)(t')) \/ c$とおきます。$g(t_"r") = 0$、つまり
  $ c (t - t_"r") = abs(bold(r) - bold(w)(t_"r")) $
  となる時刻$t_"r"$を、遅れた時刻と呼びます（図9.1）。遅れた位置$bold(w)(t_"r")$から光が出ると、ちょうど時刻$t$に点$bold(r)$に届きます。

  $g$を微分すると、次のステップのとおり$g' = 1 - hat(bold(R)) dot bold(v) \/ c$（$hat(bold(R))$は遅れた位置から点$bold(r)$へ向かう単位ベクトル）で、$v < c$なので$g' > 0$です。

  $g$は増えるだけの関数です。$t' = t$では$g > 0$で、$t'$を過去へ戻すと、光の進む距離$c(t - t')$が$bold(r)$から電荷までの距離より速くのびて$g < 0$になるので（速さがいつも光より一定の分以上遅いとき）、0になる時刻はただ1つです。
]

#zu("9.1", fig91, [電荷の軌道（灰色）。Pのポテンシャルは、遅れた位置$bold(w)(t_"r")$（黒い点）の電荷と速度で決まる。そこからPまでの距離$R$を光が進むあいだに、電荷は今の位置$bold(w)(t)$（白い点）まで進む。])

#part[リエナール-ヴィーヒェルトポテンシャル]

#step(4, [デルタ関数の変数変換])[
  $bold(R)(t') = bold(r) - bold(w)(t')$とおくと（$dot(bold(R)) = -bold(v)$）、$abs(bold(R)) = sqrt(bold(R) dot bold(R))$の微分は
  $ (upright(d)) / (upright(d) t') abs(bold(R)) = (bold(R) dot dot(bold(R))) / abs(bold(R)) = (bold(R) dot (-bold(v))) / abs(bold(R)) = hat(bold(R)) dot (-bold(v)) $
  なので、$g'(t') = 1 - hat(bold(R)) dot bold(v) \/ c$です。変数変換の定理から$delta(g(t')) = delta(t' - t_"r") \/ g'(t_"r")$（$g' > 0$なので絶対値はいりません）で、ステップ2の積分は
  $ phi(bold(r), t) = q / (4 pi epsilon_0) 1 / (R (1 - hat(bold(R)) dot bold(v) \/ c)) $
  になります。ここで$bold(R)$、$R$、$bold(v)$は、すべて遅れた時刻$t_"r"$の値です。$bold(A)$も、$bold(J)$に$bold(v)(t')$がかかるだけで、同じ計算です。
]

#definition(title: [定義　リエナール-ヴィーヒェルトポテンシャル])[
  軌道$bold(w)(t')$を動く点電荷$q$のポテンシャル
  $ phi(bold(r), t) = 1 / (4 pi epsilon_0) q / (R - bold(R) dot bold(v) \/ c), quad bold(A)(bold(r), t) = mu_0 / (4 pi) (q bold(v)) / (R - bold(R) dot bold(v) \/ c) = bold(v) / c^2 phi $
  を、#strong[リエナール-ヴィーヒェルトポテンシャル]（Liénard-Wiechert potentials）と呼びます。

  $bold(R) = bold(r) - bold(w)(t_"r")$、$bold(v) = bold(v)(t_"r")$で、$t_"r"$は遅れた時刻です。
]

#readeq[
  - #strong[意味]：遅れた位置からのクーロンのポテンシャルに、係数$1 \/ (1 - hat(bold(R)) dot bold(v) \/ c)$がかかった形です。観測する点に近づく電荷では、係数は1より大きくなります。
  - #strong[符号]：$v < c$なので$R - bold(R) dot bold(v) \/ c >= R(1 - v \/ c) > 0$で、分母は0になりません。$phi$は$q$と同じ符号で、$bold(A)$は$q bold(v)$の向きです。
  - #strong[確かめ]：$bold(v) = bold(0)$なら、クーロンのポテンシャルです。速さが光よりずっと遅いときは$R - bold(R) dot bold(v) \/ c approx R$なので
    $ bold(A) approx mu_0 / (4 pi) (q bold(v)) / R $
    で、遠くでは$R approx r$、$t_"r" approx t - r \/ c$として、第5節のステップ1と同じです。
  - #strong[単位]：$R - bold(R) dot bold(v) \/ c$は長さなので、$phi$はクーロンのポテンシャルと同じVです。$bold(v) \/ c^2$はs/mなので、$bold(A)$はV·s/m = T·mで、ベクトルポテンシャルの単位です。
]

#part[一定の速度で動く電荷]

#example("read-15",split:false,title: [運動の向きの直線上のポテンシャル])[
  電荷が$x$軸の上を、一定の速さ$v$で$+x$の向きに動いているとします（時刻$t$の位置は$x = v t$）。

  $x$軸上の、電荷より前の点$X$（$X > v t$）での時刻$t$のポテンシャルを求めます。

  遅れた時刻の条件は$c(t - t_"r") = X - v t_"r"$です。両辺から$v(t - t_"r")$を引くと
  $ (c - v)(t - t_"r") = X - v t, quad R = c (t - t_"r") = (c (X - v t)) / (c - v) $
  です。$hat(bold(R))$は$+x$の向きなので$hat(bold(R)) dot bold(v) = v$で
  $ R (1 - v / c) = (c (X - v t)) / (c - v) (c - v) / c = X - v t $
  です。したがって
  $ phi = 1 / (4 pi epsilon_0) q / (X - v t) $
  で、#emph[今の位置]からの距離のクーロンのポテンシャルになります。遅れた位置は今の位置より遠いのに、係数$1 \/ (1 - v \/ c)$がちょうど打ち消します。

  電荷より後ろの点でも、$hat(bold(R)) dot bold(v) = -v$で、同じように今の位置からの距離になります（確認問題9.1）。
]

#stuck[
  #qa(
    [係数$1 \/ (1 - hat(bold(R)) dot bold(v) \/ c)$は、電荷が増えたということですか。],
    [いいえ、電荷はいつも$q$です。点電荷を、長さ$L$の小さな帯電した棒の極限と考えるとわかります。棒が、棒の向きにそって、観測する点へ速さ$v$で近づくとします。同じ時刻に届く光は、棒の後ろの端からはより早く出ています。2~つの光が出た位置の間を$L'$とすると、後ろの端の光はその分だけ余分に進むので、$L' \/ c$だけ早く出ています。その間に棒は$v (L' \/ c)$進むので、$L' = L + v (L' \/ c)$、つまり$L' = L \/ (1 - v \/ c)$に伸びて見えます。遅延ポテンシャルの積分は、この伸びた分だけ多く電荷を拾うので、係数がつきます。棒を小さくした極限でも、この比は残ります。斜めに近づくときは、$v$の代わりに$hat(bold(R)) dot bold(v)$が入ります。],
  )
  #qa(
    [遅れた時刻が2つ以上あることはないのですか。],
    [速さが光より遅いかぎり、ありません。ステップ3のとおり$g$は増えるだけの関数だからです。もし電荷が光より速く動けたら、同じ点に、違う時刻に出た光が同時に届くことがあり得ます。],
  )
]

#misread[
  「動く電荷のポテンシャルは、今の位置からの距離で決まる」は、一般には誤りです。決めるのは遅れた位置と、そこでの速度です。

  一定の速度で動く電荷の、運動の向きの直線上では、#study-ref("read-15")[解説例「運動の向きの直線上のポテンシャル」]のとおり今の位置からの距離で書けますが、それは遅れと係数が打ち消し合った結果です。

  真横では、今の位置からの距離のクーロンのポテンシャルより大きくなります（確認問題9.3）。
]

#summary[動く点電荷のポテンシャルは$phi = q \/ (4 pi epsilon_0 (R - bold(R) dot bold(v) \/ c))$、$bold(A) = bold(v) phi \/ c^2$です。\ 量はすべて遅れた時刻の値で、$bold(R) dot bold(v) \/ c$は積分が拾う電荷の「伸び」から出ます。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  電荷が$x$軸の上を速さ$v = 0.60 c$で$+x$の向きに動き、時刻$t = 0$に原点を通ります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点$X = 3.0$~mで、時刻$t = 0$のポテンシャルを決める遅れた時刻$t_"r"$と、距離$R$を求めなさい（$c = 3.0 times 10^8$~m/s）。],
    [(2)　$R(1 - hat(bold(R)) dot bold(v) \/ c)$が、今の位置からの距離3.0~mに等しいことを確かめなさい。],
    [(3)　点$X = -3.0$~m（電荷の後ろ）で、同じことを確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  リエナール-ヴィーヒェルトポテンシャルの$bold(A)$を、ステップ2・4と同じ手順で導き、$bold(A) = (bold(v) \/ c^2) phi$を示しなさい。

  係数$1 \/ (1 - hat(bold(R)) dot bold(v) \/ c)$がどこから出たかも、1文で説明しなさい。
]

#exercise("s9.3", [9.3])[
  電荷が$x$軸の上を一定の速さ$v$で動き、時刻$t$に$x = v t$にあります。点$(x, y, 0)$の時刻$t$のポテンシャルを求めます。

  $D = x - v t$、$u = t - t_"r"$とおきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　遅れた時刻の条件が$c^2 u^2 = (D + v u)^2 + y^2$になることを示し、$u > 0$の解を求めなさい。正の解が1つしかないことも確かめなさい。],
    [(2)　$R - bold(R) dot bold(v) \/ c = sqrt(D^2 + (1 - v^2 \/ c^2) y^2)$を示しなさい。],
    [(3)　電荷の今の位置の真横（$D = 0$）でのポテンシャルを、静止した電荷の場合と比べなさい。],
  )
]

#deepdive[
  リエナール-ヴィーヒェルトポテンシャルから電場と磁場を求めると、電場は2つの部分に分かれます。

  $1 \/ R^2$で小さくなる部分は加速度を含まず、遅れた時刻の速度のまま動き続けたとした電荷の場になります（第31巻第6節「動く点電荷の場」で、ローレンツ変換から確かめます）。

  $1 \/ R$で小さくなる部分は加速度に比例し、遠くまで届く放射場です。$v << c$ではラーモアの公式に戻り、速さが光に近いときには、放射が進む向きに強く集まる形になります。

  微分の計算は長くなりますが、使う道具はこの節と第3節と同じです。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([点電荷の遅延ポテンシャルを時間のデルタ関数で書き、遅れた時刻が1つに決まることを説明できる], [ステップ1〜3、図9.1、手が止まりやすいところ、確認問題9.2・9.3(1)]),
  ([リエナール-ヴィーヒェルトポテンシャルを導き、係数のわけを説明できる], [ステップ4、定義、式を読む、手が止まりやすいところ、確認問題9.2]),
  ([一定の速度で動く電荷のポテンシャルを求められる], [#study-ref("read-15")[解説例「運動の向きの直線上のポテンシャル」]、よくある誤解、確認問題9.1・9.3]),
)

#nextsec([第29巻　特殊相対論Ⅰ])[
  電磁波の速さ$c$が、どの慣性系から見ても同じだとすると、時間と空間の見方そのものを作り直すことになります。
]
]
