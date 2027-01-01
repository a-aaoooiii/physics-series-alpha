#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：一様な磁場（紙面の裏から表へ）をA = (0, Bx, 0)で表したときのベクトルポテンシャル（青の矢印、長さはxに比例）と、
// 原点から +yの向きに動き出した陽子の円軌道（橙、時計回り、中心x0 = p_y/(qB)）。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-2.6, 0), (2.9, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub))
  line((0, -1.8), (0, 1.9), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub))
  content((3.0, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 2.0), anchor: "south", lab(size: 8pt)[$y$])
  for xg in (-2.0, -1.0, 1.0, 2.0) {
    for yg in (-1.3, 0.35, 1.3) {
      arr((xg, yg - 0.15 * xg), (xg, yg + 0.15 * xg), color: c.blue, w: 0.8pt)
    }
  }
  circle((0.8, 0), radius: 0.8, stroke: 1.1pt + c.orange)
  arr((0.65, 0.79), (0.95, 0.79), color: c.orange, w: 1.1pt)
  circle((0.8, 0), radius: 0.05, fill: c.orange, stroke: none)
  content((0.8, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$x_0$])
  // 磁場の記号（紙面の裏から表へ）
  circle((-2.1, 1.95), radius: 0.16, stroke: 0.7pt + c.ink)
  circle((-2.1, 1.95), radius: 0.04, fill: c.ink, stroke: none)
  content((-1.85, 1.95), anchor: "west", lab(size: 8pt)[$bold(B)$])
  content((2.15, 1.55), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(A)$])
})

#opener(no: 7, title: [荷電粒子のラグランジアン], subtitle: [速度で決まるローレンツ力も、ラグランジアンから出てくる])

#goals(time: [80〜100分],
  [#strong[荷電粒子のラグランジアン] $L = m v^2 \/ 2 - q phi + q bold(v) dot bold(A)$から、ラグランジュ方程式でローレンツ力の運動方程式を導ける],
  [一般化運動量$bold(p) = m bold(v) + q bold(A)$を求め、ゲージ変換でラグランジアンが時間微分の項だけ変わることを説明できる],
  [相対論的な荷電粒子の作用を、$-m c^2 dif tau + q A_mu dif x^mu$の積分として書き、どの慣性系でも同じ値であることを説明できる],
)

#prereq[第2節（4元ポテンシャル）、第12巻第5〜7節（作用と最小作用の原理、ラグランジュ方程式、一般化運動量と循環座標）、第13巻第3節（エネルギー関数）、第21巻第6・7節（ポテンシャルで書く、ゲージ変換）、第29巻第4節（固有時）、第30巻第2・5節（4元運動量、相対論的な運動方程式）、第4巻第7節（多変数の連鎖律）]

#part[なぜこれが必要？]

第12巻では、力がポテンシャルエネルギー$U(bold(r))$から決まるとき、ラグランジアン$L = T - U$から運動方程式を導きました。

磁場による力$q bold(v) times bold(B)$は、同じ位置でも速度を反転させると逆向きになります。位置だけの関数$U(bold(r))$からは、この違いを説明できません。

そこで、速度とベクトルポテンシャルの内積をラグランジアンに加えます。微分したとき、どの項が磁場の力になるかを追いましょう。

#recall(src: [第2節、第12巻第5〜7節、第13巻第3節、第21巻第6・7節、第29巻第4節、第30巻第2・5節、第4巻第7節])[
  - 最小作用の原理とラグランジュ方程式（第12巻第5・6節）：両端の時刻と位置を決めたとき、実際の運動は、作用$S = integral L dif t$を停留させます（両端を止めた小さな変化で、$S$の1次の変化が0）。そこから$(upright(d) \/ upright(d) t)(partial L \/ partial dot(q)_j) = partial L \/ partial q_j$が出ます。
  - 一般化運動量と循環座標（第12巻第6・7節）：平面の極座標では$v^2=dot(r)^2+r^2 dot(theta)^2$です。$p_j = partial L \/ partial dot(q)_j$です。$L$が座標$q_j$を含まないとき（循環座標）、$p_j$は一定です。
  - エネルギー関数（第13巻第3節）：$h = sum_j dot(q)_j partial L \/ partial dot(q)_j - L$は、$L$が時刻をじかに含まなければ一定です。
  - ポテンシャルとゲージ変換（第21巻第6・7節）：$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$です。関数$chi(bold(r), t)$で$bold(A) -> bold(A) + nabla chi$、$phi -> phi - partial chi \/ partial t$と変えても、$bold(E)$と$bold(B)$は変わりません。
  - 固有時と相対論的な運動方程式（第29巻第4節、第30巻第2・5節）：粒子の速度を$bold(v)$、ローレンツ因子を$gamma$と書きます（第3節の$bold(u)$、$gamma_u$）。$dif tau = sqrt(1 - v^2 \/ c^2) dif t = upright(d) t \/ gamma$で、運動量は$gamma m bold(v)$、運動方程式は$upright(d)(gamma m bold(v)) \/ upright(d) t = bold(F)$です。
  - 4元ポテンシャル（第2節）：$A^mu = (phi \/ c, bold(A))$、$A_mu = (-phi \/ c, bold(A))$です。
  - 多変数の連鎖律（第4巻第7節）：粒子の位置$bold(r)(t)$での値$A_x (bold(r)(t), t)$の時間微分は、$upright(d) A_x \/ upright(d) t = partial A_x \/ partial t + dot(x) partial A_x \/ partial x + dot(y) partial A_x \/ partial y + dot(z) partial A_x \/ partial z$です。
]

#part[遅い粒子のラグランジアン]

#step(1, [速度に比例する項を加える])[
  電荷$q$、質量$m$の粒子について、ラグランジアンの候補を
  $ L = 1 / 2 m v^2 - q phi + q bold(v) dot bold(A) $
  とします。$phi$と$bold(A)$は、時刻$t$の粒子の位置での値で、$bold(v) dot bold(A) = dot(x) A_x + dot(y) A_y + dot(z) A_z$です。$q phi$は静電場での電荷のポテンシャルエネルギーで、新しいのは$q bold(v) dot bold(A)$の項です。
]

#step(2, [ラグランジュ方程式を計算する])[
  $x$成分を計算します。$dot(x)$を含むのは$m dot(x)^2 \/ 2$と$q dot(x) A_x$なので
  $ (partial L) / (partial dot(x)) = m dot(x) + q A_x, quad upright(d) / (upright(d) t) (partial L) / (partial dot(x)) = m dot.double(x) + q ((partial A_x) / (partial t) + dot(x) (partial A_x) / (partial x) + dot(y) (partial A_x) / (partial y) + dot(z) (partial A_x) / (partial z)) $
  です（連鎖律）。一方、$x$での微分は
  $ (partial L) / (partial x) = -q (partial phi) / (partial x) + q (dot(x) (partial A_x) / (partial x) + dot(y) (partial A_y) / (partial x) + dot(z) (partial A_z) / (partial x)) $
  です。2つを等しいとおくと、$dot(x) partial A_x \/ partial x$の項は打ち消しあい
  $ m dot.double(x) = q (-(partial phi) / (partial x) - (partial A_x) / (partial t)) + q dot(y) ((partial A_y) / (partial x) - (partial A_x) / (partial y)) - q dot(z) ((partial A_x) / (partial z) - (partial A_z) / (partial x)) $
  です。かっこの中は、順に$E_x$、$B_z$、$B_y$なので
  $ m dot.double(x) = q (E_x + dot(y) B_z - dot(z) B_y) = q (bold(E) + bold(v) times bold(B))_x $
  です。$y$、$z$成分も同じで、ローレンツ力の運動方程式になります。
]

#definition(title: [定義　荷電粒子のラグランジアン])[
  電磁場の中を動く、電荷$q$、質量$m$の粒子（$v << c$）のラグランジアン
  $ L = 1 / 2 m v^2 - q phi + q bold(v) dot bold(A) $
  を、#strong[荷電粒子のラグランジアン]と呼びます。一般化運動量は$bold(p) = partial L \/ partial bold(v) = m bold(v) + q bold(A)$です（$partial L \/ partial bold(v)$は、$partial L \/ partial dot(x)$などを成分に並べたベクトル）。
]

#readeq[
  - #strong[速度で決まる項]：$q phi - q bold(v) dot bold(A)$が、速度を含む「ポテンシャルエネルギー」の役をしています。
  - #strong[一般化運動量]：$bold(p) = m bold(v) + q bold(A)$は、ふつうの運動量$m bold(v)$とはちがいます。
  - #strong[エネルギー]：エネルギー関数は$h = bold(v) dot (m bold(v) + q bold(A)) - L = m v^2 \/ 2 + q phi$で、$bold(A)$の項は消えます。磁場の力は速度に垂直で、仕事をしないことと合っています。
]

#example("read-11",split:false,title: [一様な磁場の中の陽子])[
  $z$の向きの一様な磁場$B = 0.50$~Tを、$bold(A) = (0, B x, 0)$で表します。回転の$z$成分は$partial (B x) \/ partial x = B$で、ほかの成分は0です。

  $phi = 0$で、$x y$平面の中の運動では
  $ L = 1 / 2 m (dot(x)^2 + dot(y)^2) + q B x dot(y) $
  です。$L$は$y$を含まないので、$y$は循環座標で
  $ p_y = (partial L) / (partial dot(y)) = m dot(y) + q B x $
  が一定です。陽子（$q = 1.6 times 10^(-19)$~C、$m = 1.67 times 10^(-27)$~kg）が、原点から$+y$の向きに速さ$v = 1.0 times 10^6$~m/sで動き出すとすると、$p_y = m v$です。

  $x$のラグランジュ方程式は$m dot.double(x) = q B dot(y)$で、$dot(y) = (p_y - q B x) \/ m$を入れると
  $ dot.double(x) = -omega^2 (x - x_0), quad omega = (q B) / m, quad x_0 = p_y / (q B) $
  で、$x$は$x_0$を中心に単振動します。はじめ$x = 0$、$dot(x) = 0$なので$x = x_0 (1 - cos omega t)$、$dot(y) = v cos omega t$で、中心$(x_0, 0)$、半径$x_0$の円を時計回りに回ります（図7.1。原点で$q bold(v) times bold(B)$が$+x$を向くことと合います）。
  $ omega = (1.6 times 10^(-19) times 0.50) / (1.67 times 10^(-27)) "rad/s" approx 4.8 times 10^7 "rad/s", quad x_0 = v / omega approx 2.1 times 10^(-2) "m" $
  です。
]

#zu("7.1", fig71, [一様な磁場（紙面の裏から表へ）を$bold(A) = (0, B x, 0)$で表したときのベクトルポテンシャル（青、$y$成分が$x$に比例）と、原点から$+y$の向きに動き出した陽子の軌道（橙）。$bold(A)$は$y$によらないので$p_y = m dot(y) + q B x$が一定で、円の中心は$x_0 = p_y \/ (q B)$になる。])

#step(3, [ゲージ変換でどう変わるかを調べる])[
  $bold(A)' = bold(A) + nabla chi$、$phi' = phi - partial chi \/ partial t$で作ったラグランジアンは
  $ L' = L + q ((partial chi) / (partial t) + bold(v) dot nabla chi) = L + q (upright(d) chi) / (upright(d) t) $
  です（連鎖律）。作用は$S' = S + q (chi(bold(r)(t_2), t_2) - chi(bold(r)(t_1), t_1))$で、両端の位置と時刻を決めて比べる道すじどうしでは、差はいつも同じです。

  そのため、作用を停留させる運動は変わりません。一般化運動量は$bold(p)' = bold(p) + q nabla chi$と変わりますが、$m bold(v)$は変わりません。
]

#part[相対論的な荷電粒子]

#step(4, [自由な粒子の作用を作る])[
  運動を決める作用は、どの慣性系で計算しても同じ値になるのが自然です。粒子の道すじにそって、どの慣性系でも同じ値になる量として、固有時$tau$があります。

  そこで、自由な粒子の作用を$S = -m c^2 integral dif tau$とします。$dif tau = sqrt(1 - v^2 \/ c^2) dif t$なので
  $ L_0 = -m c^2 sqrt(1 - v^2 / c^2), quad (partial L_0) / (partial bold(v)) = (m bold(v)) / sqrt(1 - v^2 \/ c^2) = gamma m bold(v) $
  で、一般化運動量は相対論的な運動量です。$v << c$では$L_0 approx -m c^2 + m v^2 \/ 2$で、定数$-m c^2$は運動方程式に影響しないので、ふつうの運動エネルギーに戻ります。

  係数$-m c^2$は、この極限が合うように選びました。
]

#step(5, [電磁場の項を足す])[
  4元ポテンシャルと道すじの小さな変化$dif x^mu = (c dif t, dif bold(r))$を組んだ$A_mu dif x^mu$も、どの慣性系でも同じ値です。$A_mu = (-phi \/ c, bold(A))$から
  $ q A_mu dif x^mu = q (-phi / c c dif t + bold(A) dot dif bold(r)) = (-q phi + q bold(v) dot bold(A)) dif t $
  です。これを足した作用から、ラグランジアンは
  $ L = -m c^2 sqrt(1 - v^2 / c^2) - q phi + q bold(v) dot bold(A) $
  です。ステップ2の計算で、$m bold(v)$を$gamma m bold(v)$に置きかえるだけで
  $ upright(d) / (upright(d) t) (gamma m bold(v)) = q (bold(E) + bold(v) times bold(B)) $
  が出ます。相対論的な運動方程式に、ローレンツ力を入れた形です。
]

#definition(title: [定義　相対論的な荷電粒子の作用])[
  $ S = integral (-m c^2 dif tau + q A_mu dif x^mu) = integral (-m c^2 sqrt(1 - v^2 / c^2) - q phi + q bold(v) dot bold(A)) dif t $
  一般化運動量は$bold(p) = gamma m bold(v) + q bold(A)$です。
]

#readeq[
  - #strong[どの慣性系でも同じ]：$dif tau$と$A_mu dif x^mu$がどちらも慣性系によらないので、作用も、それを停留させる運動も、慣性系によりません。
  - #strong[遅いとき]：$v << c$では、定数$-m c^2$を除いて、ステップ1のラグランジアンに戻ります。
  - #strong[$phi$と$bold(A)$のかかり方]：$-q phi + q bold(v) dot bold(A)$は、$q A_mu dif x^mu$を$upright(d) t$で割った$q A_mu (upright(d) x^mu \/ upright(d) t)$です。$phi$に速度がつかず、$bold(A)$に$bold(v)$がつくのは、$upright(d) x^mu \/ upright(d) t = (c, bold(v))$だからです。慣性系によらないのは$L$ではなく$L dif t$です（$(c, bold(v))$は、4元速度$gamma (c, bold(v))$とちがって#box[4元ベクトル]ではありません）。
]

#stuck[
  #qa(
    [一般化運動量$bold(p)$はゲージで変わります。$bold(p)$と$m bold(v)$のどちらが測れる量ですか。],
    [速度や、軌道の曲がり方から測れるのは$m bold(v)$（相対論では$gamma m bold(v)$）です。$bold(p)$はゲージの選び方で変わりますが、#study-ref("read-11")[解説例「一様な磁場の中の陽子」]のように、選んだゲージで循環座標があれば、その$bold(p)$の成分が一定になり、運動を解くのに役立ちます。],
  )
  #qa(
    [なぜ$q A_mu dif x^mu$という形を足すのですか。],
    [道すじと4元ポテンシャルから作れる、慣性系によらない量のうち、最も簡単で、ポテンシャルについて1次のものだからです。この形で正しいローレンツ力が出ることが、選んだ理由の確かめになっています。],
  )
]

#misread[
  「ラグランジアンは、いつでも運動エネルギーからポテンシャルエネルギーを引いたもの」は誤りです。

  $q bold(v) dot bold(A)$は運動エネルギーでもポテンシャルエネルギーでもなく、相対論的な$-m c^2 sqrt(1 - v^2 \/ c^2)$は運動エネルギーではありません。

  ラグランジアンは、作用を停留させる運動が実際の運動になるように選ぶものです。
]

#summary[荷電粒子のラグランジアン$m v^2 \/ 2 - q phi + q bold(v) dot bold(A)$から、ローレンツ力が出ます。\ 相対論的な作用は$integral (-m c^2 dif tau + q A_mu dif x^mu)$です。]

#exercise("E7-0", [電場があるのに一定の運動量],kind:[例題])[
$phi=0$、$bold(A)=(-a t,0,0)$とします。$a>0$です。質量$m$、電荷$q>0$の粒子が時刻0に静止していました。非相対論の範囲で、ラグランジアンから保存量と速度を求め、運動エネルギーの変化率を確かめてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　相対論的なラグランジアン$L = -m c^2 sqrt(1 - v^2 \/ c^2) - q phi + q bold(v) dot bold(A)$のエネルギー関数が$h = gamma m c^2 + q phi$であることを示しなさい。],
    [(2)　電場がなく（$phi = 0$）、$bold(A)$が時刻によらないとき、(1)から、磁場は粒子の速さを変えないことを説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  非相対論の範囲で、質量$m$、電荷$q$の粒子を考えます。$phi=0$とし、一様な磁場$bold(B)=(0,0,B)$を$bold(A)' = (-B y \/ 2, B x \/ 2, 0)$で表します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A)' = bold(A) + nabla chi$となる$chi$を求めなさい（$bold(A) = (0, B x, 0)$）。],
    [(2)　$x y$平面の極座標$(r, theta)$（$phi$は静電ポテンシャルなので、方位角を$theta$と書きます）で$L' = m (dot(r)^2 + r^2 dot(theta)^2) \/ 2 + q B r^2 dot(theta) \/ 2$となることを示し、一定になる量を求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  一様な磁場$B$（$z$の向き）の中を、電荷$q > 0$の粒子が$x y$平面で動きます。相対論的なラグランジアンで、$bold(A) = (0, B x, 0)$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$p_y = gamma m dot(y) + q B x$が一定であることと、確認問題7.1から$gamma$が一定であることを使い、角振動数が$q B \/ (gamma m)$の円運動になることを示しなさい。],
    [(2)　$gamma = 2.0$の電子（電荷の大きさ$1.6 times 10^(-19)$~C、質量$9.1 times 10^(-31)$~kg）が$B = 0.10$~Tで回る角振動数の大きさを求めなさい。],
    [(3)　作用$integral (-m c^2 dif tau + q A_mu dif x^mu)$が、どの慣性系で計算しても同じ値になる理由を、2~つの項に分けて説明しなさい。],
  )
]

#deepdive[
  一般化運動量$bold(p) = m bold(v) + q bold(A)$を使ってルジャンドル変換（第14巻第1節「ルジャンドル変換」）をすると、ハミルトニアンは$H = (bold(p) - q bold(A))^2 \/ (2 m) + q phi$になります。

  量子力学では、この$bold(p)$を演算子に置きかえて、磁場の中の粒子を扱います（第41巻第9節「磁場中の荷電粒子」）。

  そこでは、ゲージ変換で$bold(p)$が変わることが、波動関数の位相の変化として現れます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([荷電粒子のラグランジアンから、ローレンツ力の運動方程式を導ける], [ステップ1・2、定義、式を読む、よくある誤解、#study-ref("read-11")[解説例「一様な磁場の中の陽子」]、確認問題7.3]),
  ([一般化運動量を求め、ゲージ変換でラグランジアンが時間微分の項だけ変わることを説明できる], [ステップ3、#study-ref("read-11")[解説例「一様な磁場の中の陽子」]、図7.1、手が止まりやすいところ、確認問題7.2、第12巻第6・7節]),
  ([相対論的な荷電粒子の作用を書き、慣性系によらないことを説明できる], [ステップ4・5、定義、式を読む、確認問題7.1・7.3、第13巻第3節]),
)

#nextsec([第8節　場のラグランジアン密度])[
  弦を例に、粒子ではなく「場」の運動を、ラグランジアンと作用で書く方法を作ります。
]
]
