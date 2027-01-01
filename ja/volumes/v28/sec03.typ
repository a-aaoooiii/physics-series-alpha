#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：z軸の向きに振動する双極子（中心）のまわりの放射の場。xz平面の断面。
// 灰色の曲線は強さ（|E|² ∝ sin²θ）を原点からの距離で表したもの。矢印は、中央のp̈ が上向きの時刻の電場の向き（θ̂ の向き）、
// 点と×は磁場（φ̂ の向き：紙面から出る・入る）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.55
  let pts = range(0, 181).map(i => {
    let t = i * calc.pi / 180
    let rr = S * calc.pow(calc.sin(t), 2)
    (rr * calc.sin(t), rr * calc.cos(t))
  })
  line(..pts, stroke: (paint: c.line, thickness: 1.6pt))
  line(..pts.map(p => (-p.at(0), p.at(1))), stroke: (paint: c.line, thickness: 1.6pt))
  line((0, -1.9), (0, 1.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 1.85), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  arr((0, -0.3), (0, 0.3), color: c.orange, w: 1.2pt)
  content((0.45, -0.25), anchor: "west", lab(size: 8pt, fill: c.orange)[$dot.double(bold(p))$])
  // 半径2.1の円の上の電場の向き（θ̂）
  let R0 = 2.05
  for deg in (30, 60, 90, 120, 150) {
    let t = deg * calc.pi / 180
    let base = (R0 * calc.sin(t), R0 * calc.cos(t))
    let et = (calc.cos(t), -calc.sin(t))
    let L = 0.42 * calc.sin(t)
    arr((base.at(0) - et.at(0) * L / 2, base.at(1) - et.at(1) * L / 2), (base.at(0) + et.at(0) * L / 2, base.at(1) + et.at(1) * L / 2), color: c.blue, w: 1pt)
    circle((-base.at(0), base.at(1)), radius: 0.07, stroke: 0.7pt + c.green)
    circle((-base.at(0), base.at(1)), radius: 0.018, fill: c.green, stroke: none)
  }
  content((R0 + 0.15, 0.35), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(E)$])
  content((-R0 - 0.15, 0.35), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(B)$])
})

#opener(no: 3, title: [双極子放射の場], subtitle: [遠くでは、電場と磁場が$1 \/ r$で小さくなり、横向きにそろう])

#goals(time: [80〜100分],
  [遠くの領域で遅延ポテンシャルを微分し、$1 \/ r$の項だけを残して、振動双極子の#strong[放射場]を求められる],
  [#strong[双極子放射]の電場と磁場が、進む向きと互いに垂直で、$E = c B$であることと、向きによる強さの違い（$sin theta$）を説明できる],
  [放射場をベクトルの式$bold(E) = (mu_0 \/ 4 pi r)(hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p)))$で書き、ブルースター角で反射が消えるしくみを説明できる],
)

#prereq[第2節（振動双極子の遅延ポテンシャル）、第21巻第6節（ポテンシャルから場を求める式）、第16巻第5〜7節（球座標の単位ベクトルと勾配、回転の公式）、第23巻第3節（偏光）、第24巻第3節（ブルースター角）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節で、振動双極子のポテンシャルには、遠くで$1 \/ r$でしか小さくならない項があることを見ました。

遠くの場が$1 \/ r$で小さくなるなら、半径$r$の球面を通るエネルギーの流れ（場の2乗と面積$4 pi r^2$の積）は、$r$によりません。

つまり、エネルギーが限りなく遠くまで運ばれていきます。これが放射です。

この節では、遠くの領域の電場と磁場を求め、その向きと強さを調べます。

#recall(src: [第2節、第21巻第6節、第16巻第5〜7節、第23巻第3節、第24巻第3節])[
  - 振動双極子（第2節）：$t_"r" = t - r \/ c$として、ポテンシャルは次の式です。
    $ phi = (cos theta) / (4 pi epsilon_0) ((p(t_"r")) / r^2 + (dot(p)(t_"r")) / (r c)), quad bold(A) = mu_0 / (4 pi r) dot(p)(t_"r") bold(e)_z $
  - 場の求め方（第21巻第6節）：$bold(E) = -nabla phi - partial bold(A) \/ partial t$、$bold(B) = op("rot") bold(A)$です。
  - 球座標（第16巻第5〜7節）：$hat(bold(r)) times hat(bold(theta)) = hat(bold(phi))$、$bold(e)_z = cos theta thin hat(bold(r)) - sin theta thin hat(bold(theta))$です。勾配の$hat(bold(r))$、$hat(bold(theta))$成分は$partial f \/ partial r$、$(1 \/ r) partial f \/ partial theta$、一定の$bold(u)$では$op("rot")(f bold(u)) = nabla f times bold(u)$です。
  - 偏光（第23巻第3節）：電場の先端が、円を描けば円偏光、直線の上を往復すれば直線偏光です。
  - ブルースター角（第24巻第3節）：p偏光の光が、反射波と屈折波が垂直になる角$theta_"B"$（$tan theta_"B" = n_2 \/ n_1$）で入ると、反射波が出ません。
]

#part[遠くの場を求める]

#step(1, [どの項を残すか])[
  $phi$と$bold(A)$を微分すると、$1 \/ r$を微分した項は$1 \/ r^2$になり、遅れた時刻$t_"r" = t - r \/ c$を通した微分は$1 \/ c$がかかるだけで$r$のべきを変えません。

  遠くの領域（$k r >> 1$）では、$1 \/ r$の項だけを残します。$phi$の$p \/ r^2$の項も、微分すると$1 \/ r^2$以下になるので落とします。

  $phi approx (cos theta \/ 4 pi epsilon_0) dot(p)(t_"r") \/ (r c)$の勾配では、$r$での微分が$dot(p)(t_"r")$にかかる部分だけが残ります。$partial dot(p)(t_"r") \/ partial r = -dot.double(p) \/ c$と$1 \/ (epsilon_0 c^2) = mu_0$から
  $ nabla phi approx -(mu_0 cos theta thin dot.double(p)) / (4 pi r) hat(bold(r)) $
  です。$theta$での微分（$hat(bold(theta))$の向き）は$1 \/ r^2$の項なので落とします。
]

#step(2, [電場])[
  $partial bold(A) \/ partial t = (mu_0 dot.double(p) \/ 4 pi r) bold(e)_z$で、$bold(e)_z = cos theta thin hat(bold(r)) - sin theta thin hat(bold(theta))$です。
  $ bold(E) = -nabla phi - (partial bold(A)) / (partial t) = (mu_0 dot.double(p)) / (4 pi r) (cos theta thin hat(bold(r)) - cos theta thin hat(bold(r)) + sin theta thin hat(bold(theta))) = (mu_0 dot.double(p)(t_"r") sin theta) / (4 pi r) hat(bold(theta)) $
  です。$hat(bold(r))$の成分は打ち消し合い、電場は進む向き$hat(bold(r))$に垂直です。
]

#block(breakable:false)[
#step(3, [磁場])[
  $bold(A) = A_z bold(e)_z$で、$A_z$が$r$と$t$だけによるとき、$bold(e)_z$は一定なので、$op("rot") bold(A) = nabla A_z times bold(e)_z$です。$nabla A_z = (partial A_z \/ partial r) hat(bold(r)) approx -(mu_0 dot.double(p) \/ (4 pi r c)) hat(bold(r))$、$hat(bold(r)) times bold(e)_z = -sin theta thin hat(bold(phi))$なので
  $ bold(B) = (mu_0 dot.double(p)(t_"r") sin theta) / (4 pi r c) hat(bold(phi)) $
  です。
]
]

#definition(title: [定義　放射場、双極子放射])[
  源から遠くで、$1 \/ r$で小さくなる電場と磁場を、#strong[放射場]（radiation field）と呼びます。

  振動双極子が出す放射を#strong[双極子放射]（dipole radiation）と呼び、その放射場は
  $ bold(E) = (mu_0 dot.double(p) sin theta) / (4 pi r) hat(bold(theta)), quad bold(B) = (mu_0 dot.double(p) sin theta) / (4 pi r c) hat(bold(phi)) $
  です（$dot.double(p)$は遅れた時刻$t - r \/ c$の値）。
]

#readeq[
  - #strong[意味]：放射場は、双極子モーメントの2階微分（電荷の加速度に当たる量）に比例します。一定の速さで変わる双極子は、放射しません。
  - #strong[符号]：$bold(E) times bold(B)$は、$dot.double(p)$の符号によらず$hat(bold(theta)) times hat(bold(phi)) = hat(bold(r))$の向き（外向き）です。
  - #strong[確かめ]：$bold(E)$、$bold(B)$、$hat(bold(r))$は互いに垂直で、$abs(bold(E)) = c abs(bold(B))$です。第23巻の平面電磁波と同じ関係で、遠くでは局所的に平面波に見えます。
  - #strong[単位]：$mu_0 dot.double(p) \/ r$は#box[(H/m)·(C·m/s²)/m] = H·A/(m·s) = V/mです（H·A/s = V）。
]

#zu("3.1", fig31, [$z$の向きに振動する双極子の放射場（$x z$平面の断面）。灰色の曲線は、場の強さの2乗（$sin^2 theta$）を原点からの距離で表したもの。中央の矢印はある時刻の$dot.double(bold(p))$、右の矢印はそのときの電場の向き（$hat(bold(theta))$）、左の記号は磁場が紙面から出る向き（$hat(bold(phi))$）。軸の向き（$theta = 0, pi$）には放射が出ない。])

#part[向きと強さ]

#step(4, [ベクトルの形で書く])[
  $z$軸を使わない形にすれば、どの向きの$bold(p)$にも、成分ごとに足して向きの変わる$bold(p)$にも使えます。

  $dot.double(bold(p)) = dot.double(p) bold(e)_z$なら$hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p)) = dot.double(p) (cos theta thin hat(bold(r)) - bold(e)_z) = dot.double(p) sin theta thin hat(bold(theta))$なので
  $ bold(E) = mu_0 / (4 pi r) (hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))), quad bold(B) = 1 / c hat(bold(r)) times bold(E) $
  です。$dot.double(bold(p))$から、進む向きの成分を除いて符号を変えたものが、電場の向きです。遠くから見て、双極子の動きの、視線に垂直な部分だけが見えるのです。
]

#example("read-5",split:false,title: [アンテナから1 kmの電場])[
  第2節の確認問題2.3のアンテナ（$p_0 = 1.6 times 10^(-8)$~C·m、10~MHz）を考えます。$p = p_0 cos omega t$なら、$dot.double(p)$の振れ幅は$omega^2 p_0$です。

  $mu_0 \/ 4 pi = 1.0 times 10^(-7)$~H/mを使うと、$theta = 90 degree$、$r = 1.0$~kmでの電場の振れ幅は
  $ E_0 = (mu_0 omega^2 p_0) / (4 pi r) = (1.0 times 10^(-7) times (2 pi times 10^7)^2 times 1.6 times 10^(-8)) / (1.0 times 10^3) "V/m" approx 6.3 times 10^(-3) "V/m" $
  です。$theta = 30 degree$の向きでは、$sin 30 degree = 1 \/ 2$なので、その半分です。
]

#step(5, [ブルースター角で反射が消えるわけ])[
  ガラスに入った光は、ガラスの中の電子を、屈折波の電場の向きに振動させます。反射波は、その振動する電子が出す双極子放射です。

  p偏光では、屈折波の電場は入射面の中で屈折波の進む向きに垂直なので、電子もその向きに振動します。

  屈折波と反射の向きが垂直になる角（ブルースター角）では、電子の振動の向きが、ちょうど反射の向きにそろいます。

  図3.1のとおり、双極子は振動の向きには放射しないので、反射波が出ません。s偏光では、電子は入射面に垂直に振動するので、反射の向きにも放射し、反射波が出ます。
]

#stuck[
  #qa(
    [なぜ$1 \/ r$の項だけを残すのですか。$1 \/ r^2$の項は捨ててよいのですか。],
    [放射場を求めるときは省けます。遠くの領域では、$1 \/ r^2$の項は$1 \/ r$の項の$1 \/ (k r)$倍くらいで、とても小さいからです。また、半径$r$の球面を通るエネルギーの流れは場の2乗と$4 pi r^2$の積なので、$r -> infinity$で残るのは$1 \/ r$の項どうしの積だけです。遠くまで運ばれるエネルギーを決めるのは、$1 \/ r$の項だけです。],
  )
  #qa(
    [ステップ1で、$theta$での微分を落としてよいのはなぜですか。],
    [$phi$の$theta$による部分は$cos theta$だけで、$theta$で微分しても$r$のべきは変わりません。勾配の$hat(bold(theta))$成分は$(1 \/ r) partial phi \/ partial theta$で、$phi$が$1 \/ r$なので、全体は$1 \/ r^2$です。],
  )
]

#misread[
  「双極子は、振動する向き（軸の向き）に、いちばん強く電磁波を出す」は誤りです。放射場は$sin theta$に比例し、軸の向き（$theta = 0, pi$）では0、軸に垂直な向き（$theta = 90 degree$）でいちばん強くなります。

  遠くから見ると、軸の向きから見た双極子は、視線にそって動くだけで、横に動いて見えないからです（ステップ4）。
]

#summary[双極子放射の場は$bold(E) = (mu_0 dot.double(p) sin theta \/ 4 pi r) hat(bold(theta))$、$bold(B) = hat(bold(r)) times bold(E) \/ c$です。\ 進む向きに垂直な横波で、軸の向きには出ず、軸に垂直な向きで最も強くなります。]

#exercise("E3-0", [斜めに見る電気双極子],kind:[例題])[
真空中の原点で、大きさ$d$の電気双極子が$z$軸に沿って振動します。波長を$lambda$とし、$d << lambda << r$とします。右手系の直交座標で原点から単位ベクトル$bold(n)=(3,0,4) \/ 5$の向きに距離$r$だけ離れた点を考えます。

遅れた時刻に$dot.double(bold(p))=D bold(e)_z$、$D>0$です。放射場$bold(E)$と$bold(B)$の各成分を求めてください。真空の透磁率を$mu_0$とし、$F=mu_0 D \/ (4 pi r)$と光の速さ$c$で表してください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  ステップ4のベクトルの形の放射場について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(E) dot hat(bold(r)) = 0$と、$abs(bold(B)) = abs(bold(E)) \/ c$を示しなさい。],
    [(2)　$dot.double(bold(p)) = dot.double(p) bold(e)_x$（$x$の向きの双極子）のとき、$z$軸の上の点と、$x$軸の上の点の電場を求めなさい。この結果から、ブルースター角で反射波が出ないわけを説明しなさい。],
  )
]

#exercise("s3.2", [3.2])[
  $x y$平面の中で、双極子モーメントが$bold(p) = p_0 (cos omega t, sin omega t, 0)$と回っています（回る双極子）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dot.double(bold(p))$を求めなさい。],
    [(2)　$z$軸の上の遠くの点での電場を求め、偏光が円偏光であることを示しなさい。],
    [(3)　$x$軸の上の遠くの点での電場を求め、偏光が直線偏光であることを示しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  ステップ3で$1 \/ r^2$の項も落とさずに計算し、$B_phi = (mu_0 sin theta \/ 4 pi)(dot(p) \/ r^2 + dot.double(p) \/ (r c))$を示しなさい。$p = p_0 cos omega t$のとき、2つの項の振れ幅の比を$k r$で表しなさい。
]

#deepdive[
  遠くの領域の近似をせずに、すべての項を残すと、振動双極子の電場には$1 \/ r^3$（静的な双極子の場を遅らせたもの）、$1 \/ r^2$、$1 \/ r$の3種類の項が現れます。

  $1 \/ r^3$と$1 \/ r^2$の項は、源のまわりでエネルギーを行き来させるだけで、平均すると外へは運びません（第4節の深追い注意）。

  原子が光を出すときには、出せる場合と出せない場合を分ける規則（選択則）があり、出る光の向きと偏光は、まっすぐ振動する双極子か、回る双極子（確認問題3.2）の放射と同じになります（第44巻第3節「光の吸収と放出」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([遠くの領域で$1 \/ r$の項だけを残して、双極子放射の電場と磁場を求められる], [ステップ1〜3、定義、手が止まりやすいところ、確認問題3.3]),
  ([放射場が横波で$E = c B$であることと、向きによる強さ$sin theta$を説明できる], [式を読む、図3.1、#study-ref("read-5")[解説例「アンテナから1 kmの電場」]、よくある誤解、確認問題3.1]),
  ([ベクトルの形の放射場を使い、偏光の向きやブルースター角のしくみを説明できる], [ステップ4・5、確認問題3.1・3.2]),
)

#nextsec([第4節　放射電力])[
  放射場から、ポインティングベクトルを使って、双極子が出すエネルギーの流れと、全体の仕事率を求めます。
]
]
