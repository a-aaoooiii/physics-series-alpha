#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：双子の旅（地球の系の時空図。単位は年と光年）。A（地球に残る）の世界線は縦の直線、
// Bは β = 0.8で4光年先の星へ行き、すぐに戻る。点は、それぞれの時計が1年刻むごとの位置。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.40
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (5.2 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 10.8 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.25 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（光年）])
  content((0, 10.85 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$（光年）])
  for k in (2, 4, 6, 8, 10) {
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  for k in (2, 4) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
  }
  // 星の世界線
  line((4 * s, 0), (4 * s, 10.5 * s), stroke: (paint: c.line, thickness: 1pt, dash: "dashed"))
  content((4 * s + 0.08, 10.3 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[星])
  // A
  line((0, 0), (0, 10 * s), stroke: 1.6pt + c.blue)
  for k in range(1, 11) { circle((0, k * s), radius: 0.07, fill: white, stroke: 0.8pt + c.blue) }
  content((-0.55, 5 * s), anchor: "east", lab(size: 8pt, fill: c.blue)[A])
  // B
  line((0, 0), (4 * s, 5 * s), (0, 10 * s), stroke: 1.4pt + c.orange)
  for k in range(1, 7) {
    let tt = if k <= 3 { k * 5 / 3 } else { 5 + (k - 3) * 5 / 3 }
    let xx = if k <= 3 { 0.8 * tt } else { 4 - 0.8 * (tt - 5) }
    circle((xx * s, tt * s), radius: 0.07, fill: white, stroke: 0.8pt + c.orange)
  }
  content((4 * s * 0.55 + 0.15, 5 * s * 0.55), anchor: "west", lab(size: 8pt, fill: c.orange)[B])
})

#opener(no: 6, title: [不変間隔], subtitle: [どの慣性系で測っても変わらない、時空の「距離」])

#goals(time: [80〜100分],
  [ローレンツ変換で、2つのできごとの#strong[不変間隔]$Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2$が変わらないことを示せる],
  [#strong[ミンコフスキー計量]を使って不変間隔を2次形式で書き、間隔の符号で2つのできごとの関係を分けられる],
  [固有時を世界線にそって求め、双子の旅で、どちらがどれだけ年をとるかを計算できる],
)

#prereq[第3〜5節（ローレンツ変換、固有時、時空図）、第9巻第5節（2次形式）、第8巻第2節（行列の積、転置）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ふつうの平面で座標軸を回すと、点の座標は変わりますが、2点のあいだの距離$sqrt(Delta x^2 + Delta y^2)$は変わりません。

ローレンツ変換でも、できごとの座標は変わりますが、どの慣性系でも変わらない量があるはずです。

それが見つかると、慣性系を選ばずに語れる、時空そのものの性質がわかります。第4節で残した「どちらの時計が本当に遅れるか」という問いにも、ここで答えます。

#recall(src: [第3〜5節、第9巻第5節、第8巻第2節])[
  - ローレンツ変換（第3節）：$c Delta t' = gamma (c Delta t - beta Delta x)$、$Delta x' = gamma (Delta x - beta c Delta t)$、$Delta y' = Delta y$、$Delta z' = Delta z$です。
  - 固有時（第4節）：物体と一緒に動く時計が測る時間$tau$です。
  - 目盛りの双曲線（第5節）：S′の時間の目盛り1は、双曲線$(c t)^2 - x^2 = 1$の上にありました。
  - 2次形式（第9巻第5節）：たてベクトル$bold(v)$と実対称行列$A$で、$bold(v)^upright(T) A bold(v)$の形の式です。$v_i v_j$（$i != j$）の係数を$a_(i j)$と$a_(j i)$に半分ずつ分けるので、2次形式を表す対称行列は、1通りに決まります。
  - 転置（第8巻第2節）：$A^upright(T)$は$A$の行と列を入れかえた行列で、$(A B)^upright(T) = B^upright(T) A^upright(T)$です。
]

#part[不変間隔]

#step(1, [変わらない組み合わせを探す])[
  2つのできごとの座標の差を$(c Delta t, Delta x, Delta y, Delta z)$とし、$-(c Delta t)^2 + Delta x^2$をローレンツ変換します。
  $ -(c Delta t')^2 + Delta x'^2 & = gamma^2 (-(c Delta t - beta Delta x)^2 + (Delta x - beta c Delta t)^2) \
  & = gamma^2 (-(c Delta t)^2 + beta^2 (c Delta t)^2 + Delta x^2 - beta^2 Delta x^2) \
  & = gamma^2 (1 - beta^2) (-(c Delta t)^2 + Delta x^2) = -(c Delta t)^2 + Delta x^2 $
  です（2行目で、$2 beta c Delta t Delta x$の項が打ち消し合いました）。$Delta y$と$Delta z$は変わらないので、それを足した量も変わりません。
]

#definition(title: [定義　不変間隔])[
  2つのできごとの座標の差から作った
  $ Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2 $
  は、どの慣性系で計算しても同じ値になります。これを2つのできごとの#strong[不変間隔]（invariant interval）と呼びます。
]

#readeq[
  - #strong[意味]：時空図の目盛りの双曲線は、原点との不変間隔が等しいできごとの集まりです。紙の上の長さではなく、不変間隔が時空の「距離」の役をします。
  - #strong[符号]：時間の部分にだけマイナスがつくので、$Delta s^2$は負にも0にも正にもなります。平面の距離の2乗と、ここが違います。
  - #strong[単位]：$(c Delta t)^2$も$Delta x^2$も長さの2乗なので、$Delta s^2$の単位はm²です。
  - #strong[確かめ]：光で結ばれる2つのできごとでは、$Delta x^2 + Delta y^2 + Delta z^2 = (c Delta t)^2$で$Delta s^2 = 0$です。どの慣性系でも0なので、光速不変の原理と合っています。
]

#step(2, [間隔の符号で分ける])[
  2つのできごとを結ぶ向きに$x$軸をとり、$Delta y = Delta z = 0$とします。

  - $Delta s^2 < 0$（時間的な間隔）：$abs(Delta x) < c abs(Delta t)$なので、光より遅い物体が2つのできごとを結べます。$beta = Delta x \/ (c Delta t)$の慣性系では$Delta x' = 0$で、2つのできごとは同じ場所で起きます。その系の時計が測る時間が固有時で、$Delta s^2 = -(c Delta tau)^2$から$Delta tau = sqrt(-Delta s^2) \/ c$です。
  - $Delta s^2 > 0$（空間的な間隔）：$beta = c Delta t \/ Delta x$の慣性系では$Delta t' = 0$で、2つのできごとは同時です。その系で測った距離が$sqrt(Delta s^2)$です。
  - $Delta s^2 = 0$（光的な間隔）：光で結ばれる2つのできごとです。

  第5節の光円錐で言えば、時間的な間隔は内側、空間的な間隔は外側、光的な間隔は円錐の面の上です。この分け方は、どの慣性系でも同じです。
]

#part[ミンコフスキー計量]

#step(3, [2次形式で書く])[
  差をたてベクトル$Delta bold(X) = (c Delta t, Delta x, Delta y, Delta z)^upright(T)$にまとめると、不変間隔は、対角に$-1, 1, 1, 1$を並べた行列$eta$の2次形式
  $ Delta s^2 = Delta bold(X)^upright(T) eta Delta bold(X), quad eta = mat(-1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1) $
  です。

  次に、ローレンツ変換の行列を$Lambda$と書きます。$Delta bold(X)' = Lambda Delta bold(X)$を代入すると、不変間隔は次の形になります。
  $ Delta s'^2 = (Lambda Delta bold(X))^upright(T) eta (Lambda Delta bold(X)) = Delta bold(X)^upright(T) (Lambda^upright(T) eta Lambda) Delta bold(X) $
  $Lambda^upright(T) eta Lambda$を転置すると元の行列に戻るので、これも対称行列です。2次形式を表す対称行列は1つに決まります。したがって、すべての$Delta bold(X)$で間隔が変わらない条件は$Lambda^upright(T) eta Lambda = eta$です。

  $c t$と$x$の部分では（$Lambda$は対称なので$Lambda^upright(T) = Lambda$）
  $ mat(gamma, -gamma beta; -gamma beta, gamma) mat(-1, 0; 0, 1) mat(gamma, -gamma beta; -gamma beta, gamma) = mat(-gamma^2 + gamma^2 beta^2, 0; 0, -gamma^2 beta^2 + gamma^2) = mat(-1, 0; 0, 1) $
  で、確かに成り立ちます。
]

#definition(title: [定義　ミンコフスキー計量])[
  不変間隔を2次形式$Delta bold(X)^upright(T) eta Delta bold(X)$で表す行列$eta = op("diag")(-1, 1, 1, 1)$を、#strong[ミンコフスキー計量]（Minkowski metric）と呼びます。

  このシリーズでは、時間の成分にマイナスをつける約束を使います。
]

#readeq[
  - #strong[意味]：平面の回転の行列$R$が$R^upright(T) R = I$（距離を保つ）を満たすように、ローレンツ変換は$Lambda^upright(T) eta Lambda = eta$（不変間隔を保つ）を満たします。ローレンツ変換は、点を円ではなく双曲線にそって動かす、時空の「回転」です。
  - #strong[約束]：本によっては、符号を逆にした$op("diag")(1, -1, -1, -1)$を使います。どちらを使っても物理は同じですが、式の符号が変わるので、本を読むときは確かめてください。
]

#part[固有時と双子の旅]

#step(4, [世界線にそった固有時])[
  物体がSで速度$u(t)$で動くとします。短い時間$dif t$のあいだに物体は$u dif t$進むので、そのあいだの不変間隔は$dif s^2 = -(c dif t)^2 + (u dif t)^2$です。

  物体と一緒に動く時計の刻み$dif tau$は、$-(c dif tau)^2 = upright(d) s^2$から
  $ dif tau = upright(d) t sqrt(1 - u^2 / c^2), quad tau = integral sqrt(1 - (u(t))^2 / c^2) dif t $
  です。$u$が一定なら、第4節の時間の遅れ$Delta tau = Delta t \/ gamma$に戻ります。2つのできごとを結ぶ世界線のうち、固有時がいちばん長いのは、2つのできごとが同じ場所で起きる慣性系に止まった時計の世界線（まっすぐな世界線）です。

  その系で見ると、ほかの世界線では、$sqrt(1 - u^2 \/ c^2) < 1$の分だけ短くなります。
]

#example("read-11",split:false,title: [双子の旅])[
  双子のAは地球に残り、Bは$beta = 0.80$で4光年先の星へ行って、すぐに同じ速さで戻ります（図6.1）。

  地球の系では、行きと帰りに5年ずつ、合わせて10年かかり、Aの時計は10年進みます。Bの固有時は、ステップ4の積分で
  $ tau_"B" = 10 med "年" times sqrt(1 - 0.80^2) = 10 med "年" times 0.60 = 6 med "年" $
  です。戻ったとき、Aは10歳、Bは6歳だけ年をとっています。
]

#zu("6.1", fig61, [双子の旅の時空図（地球の系。単位は年と光年）。A（青）は地球に残り、B（橙）は$beta = 0.8$で4光年先の星（灰色の破線）まで行って戻る。点は、それぞれの時計が1年刻むごとの位置で、Aは10個、Bは6個。])

#step(5, [なぜ対等ではないのか])[
  Bから見ればAが動いているので、Aの時計が遅れるのでは、と考えたくなります。この見かけの矛盾を、双子のパラドックス（twin paradox）と呼びます。

  けれども、Bは星で向きを変えるので、行きと帰りで別の慣性系に乗りかえています。Aはずっと1つの慣性系にいます。

  2人の立場は対等ではありません。固有時は世界線そのものの性質で、どの慣性系で計算しても同じなので、地球の系で計算した6年と10年が答えです。

  まっすぐな世界線のAのほうが、固有時が長くなります。
]

#stuck[
  #qa(
    [ステップ4で、加速している時計にも$dif tau = upright(d) t sqrt(1 - u^2 \/ c^2)$を使ってよいのですか。],
    [理想的な時計なら使えます。各瞬間に、その時計と同じ速度で動く慣性系を考えると、短い時間のあいだは、時計はその慣性系に止まっているとみなせます。時計の進み方が、その瞬間の速さだけで決まり、加速度によらないことは、第4節の#study-ref("read-6")[解説例「加速器の中のミューオン」]で扱った円を回るミューオンなどで確かめられています。],
  )
  #qa(
    [「まっすぐな世界線がいちばん長い」は、ふつうの幾何と逆ではありませんか。],
    [逆です。平面ではまっすぐな線が2点を結ぶいちばん短い線ですが、時空の時間的な世界線では、まっすぐな線の固有時がいちばん長くなります。時間の成分にマイナスがついているためです。],
  )
]

#misread[
  「双子のパラドックスは、加速度が時計を遅らせるから起こる」は誤りです。#study-ref("read-11")[解説例「双子の旅」]で、向きを変えるのにかかる時間を限りなく短くしても、6年と10年の差は残ります。

  差を決めるのは、Bの世界線が折れ曲がっていることで、加速のあいだの時間の進み方ではありません。
]

#summary[不変間隔$Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2$は、どの慣性系でも同じです。\ 世界線にそった固有時は、まっすぐな世界線で最も長くなります。]

#exercise("E6-0", [横に離れた2つの発光],kind:[例題])[
慣性系$S$で、発光$A$から発光$B$までの差は$(c Delta t,Delta x,Delta y,Delta z)=(3,5,4,0)$~mです。各成分は$B$の値から$A$の値を引いた差です。$S$に対して$+x$向きに速さ$V$で動く慣性系$S'$で両者が同時になるとき、$V \/ c$と$S'$での発光点間の距離を求めてください。

不変間隔は$Delta s^2=-(c Delta t)^2+Delta x^2+Delta y^2+Delta z^2$とします。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  原点Oと、Sで$(c t, x) = (5.0 "m", 3.0 "m")$のできごとPがあります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　OとPの不変間隔を求め、時間的・空間的・光的のどれかを答えなさい。],
    [(2)　$beta = 0.60$のS′でPの座標を求め、不変間隔$Delta bold(X)^upright(T) eta Delta bold(X)$が同じであることを確かめなさい。S′ではPはどこで起きていますか。],
    [(3)　OからPまで一定の速度で動く時計の固有時を求めなさい（$c = 3.0 times 10^8$~m/s）。],
  )
]

#exercise("s6.2", [6.2])[
  2つのできごとの差が$(c Delta t, Delta x) = (2.0 "m", 5.0 "m")$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つのできごとが同時になる慣性系の$beta$を求めなさい。],
    [(2)　その系で測った2つのできごとの距離を、不変間隔から求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  Aは地球に残り、Bは地球に対して静止した星まで往復します。距離は地球で測り、行きと帰りの速さは同じとします。加速と減速にかかる時間は無視します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　Bが$beta = 0.60$で3光年先の星へ行き、すぐに戻るとき、AとBがそれぞれ年をとる年数を求めなさい。],
    [(2)　Bが$beta=0.80$で4光年先の星へ行き、そこで1年過ごしてから戻ります。AとBはそれぞれ何年ずつ年をとりますか。],
  )
]

#deepdive[
  Bの立場で考えると、向きを変える瞬間に、Bの「同時の線」（第5節）が大きく傾きを変えます。

  そのためBは、向きを変えるあいだに地球の時計が一気に進んだと判断し、Bの立場からも10年と6年の差を説明できます。

  固有時を世界線の「長さ」とみる考えは、重力のある時空にも広がり、自由に落ちる物体の世界線は、短い部分ごとに見れば固有時がいちばん長くなる道（測地線）として表されます（第48巻）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([不変間隔が変わらないことを示せる], [ステップ1、定義（不変間隔）、式を読む、確認問題6.1]),
  ([ミンコフスキー計量の2次形式で書き、間隔の符号で関係を分けられる], [ステップ2・3、定義（ミンコフスキー計量）、式を読む、確認問題6.1・6.2]),
  ([固有時を世界線にそって求め、双子の旅を計算できる], [ステップ4・5、#study-ref("read-11")[解説例「双子の旅」]、図6.1、手が止まりやすいところ、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　速度の合成とドップラー効果])[
  速度は、ガリレイ変換のように足し算では合成できません。光のドップラー効果にも、時間の遅れが加わります。
]
]
