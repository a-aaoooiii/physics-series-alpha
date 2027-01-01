#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：中心力の有効ポテンシャル Ueff = U + pφ²/(2mr²)（青）。U（橙の破線）と pφ²/(2mr²)（緑の破線）の和。
// 底の点が円軌道、エネルギー E の水平線との交点が折り返し点
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.35
  let sy = 1.15
  let U(r) = -2.0 / r
  let C(r) = 0.8 / (r * r)
  line((0, 0), (5.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.4 * sy), (0, 2.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.35 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 2.35 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  curve(R => (R * sx, U(R) * sy), 0.86, 5.2, n: 120, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  curve(R => (R * sx, C(R) * sy), 0.62, 5.2, n: 120, stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  curve(R => (R * sx, (U(R) + C(R)) * sy), 0.37, 5.2, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  // 円軌道（底）r0 = 0.8、Ueff = −1.25
  circle((0.8 * sx, -1.25 * sy), radius: 0.07, fill: c.red, stroke: none)
  content((0.8 * sx, -1.25 * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.red)[円軌道])
  // エネルギー E = −0.8 の線と折り返し点
  let E = -0.8
  let r1 = (2.0 - calc.sqrt(4.0 + 4 * E * 0.8)) / (-2 * E)
  let r2 = (2.0 + calc.sqrt(4.0 + 4 * E * 0.8)) / (-2 * E)
  line((r1 * sx, E * sy), (r2 * sx, E * sy), stroke: (paint: c.purple, thickness: 0.8pt))
  for rr in (r1, r2) {
    line((rr * sx, E * sy), (rr * sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((rr * sx, E * sy), radius: 0.06, fill: c.purple, stroke: none)
  }
  content((r1 * sx - 0.08, E * sy - 0.06), anchor: "north-east", lab(size: 8pt, fill: c.purple)[$E$])
  content((2.8 * sx, U(2.8) * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$U(r)$])
  content((1.25 * sx, C(1.25) * sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.green)[$p_phi^2 \/ (2 m r^2)$])
  content((3.6 * sx, (U(3.6) + C(3.6)) * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$U_"eff"$])
})

#opener(no: 7, title: [一般化運動量], subtitle: [ラグランジアンに入っていない座標は、保存量を生む])

#goals(time: [70〜90分],
  [#strong[一般化運動量] $p_j = partial L \/ partial dot(q)_j$ を計算し、長さの座標では運動量、角では角運動量になることを確かめられる],
  [ラグランジアンに含まれない座標（#strong[循環座標]）があると、対応する一般化運動量が保存されることを示せる],
  [保存される一般化運動量を使って変数を1つ減らし、残りの座標の運動を有効ポテンシャルで調べられる],
)

#prereq[第6節（ラグランジュ方程式）、第5巻第1・5節（運動量保存則、角運動量保存則）、第6巻第4・5節（極座標の運動方程式、有効ポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節で、中心力のもとで動く物体を極座標で書くと、ラグランジアンは $phi$ を含まず、$phi$ のラグランジュ方程式から $m r^2 dot(phi)$（角運動量）が一定であることが出てきました。

力を受けない物体では、ラグランジアンは $x$ を含まず、$m dot(x)$（運動量）が一定です。

第5巻では、運動量の保存と角運動量の保存を、別々の議論で導きました。運動量は作用反作用の法則から、角運動量は中心力のトルクが0であることからでした。

ラグランジアンを使うと、この2つが、同じ1つの仕組みから出てきます。「ラグランジアンに入っていない座標があれば、それに対応する量が保存される」という仕組みです。

この節では、それを一般の形で書き、保存量を使って問題を簡単にする方法を学びます。

#recall(src: [第6節、第5巻第1・5節、第6巻第4・5節])[
  - ラグランジュ方程式（第6節）：一般化座標 $q_j$ で $L = T - U$ を書くと、運動は $upright(d) \/ upright(d) t (partial L \/ partial dot(q)_j) - partial L \/ partial q_j = 0$ を満たします。
  - 運動量と角運動量（第5巻第1・5節、第6巻第4節）：運動量は $m bold(v)$ です。平面を動く物体の原点のまわりの角運動量（の $z$ 成分）は、極座標で $m r^2 dot(phi)$ です。外から力やトルクを受けなければ、それぞれ一定です。
  - 有効ポテンシャル（第6巻第5節）：中心力のもとでは、角運動量が一定なので、$r$ の運動は、$U(r)$ に角運動量の2乗を $2 m r^2$ で割った項を足したポテンシャルエネルギー（有効ポテンシャル $U_"eff"$）の中の、1次元の運動と同じになります。第6巻では角運動量を $L$ と書きましたが、この巻では $L$ はラグランジアンなので、角運動量を $p_phi$ と書きます。
]

#part[一般化運動量]

#step(1, [$partial L \/ partial dot(q)_j$ に名前をつける])[
  ラグランジュ方程式に出てくる $partial L \/ partial dot(q)_j$ を、いくつかの座標で計算してみます。

  - 直交座標：$L = (1 \/ 2) m (dot(x)^2 + dot(y)^2 + dot(z)^2) - U$ では、$partial L \/ partial dot(x) = m dot(x)$ で、運動量の $x$ 成分です。
  - 平面の極座標：$L = (1 \/ 2) m (dot(r)^2 + r^2 dot(phi)^2) - U$ では、$partial L \/ partial dot(r) = m dot(r)$ は中心から遠ざかる向きの運動量、$partial L \/ partial dot(phi) = m r^2 dot(phi)$ は原点のまわりの角運動量です。
  - 振り子：$L = (1 \/ 2) m ell^2 dot(theta)^2 + m g ell cos theta$ では、$partial L \/ partial dot(theta) = m ell^2 dot(theta)$ で、支点のまわりの角運動量です。

  1つの物体の位置を表す座標なら、長さでは運動量、角では角運動量が出てきます。どちらも、ラグランジアンの速度の項から、同じ計算で出てきます（2重振り子の $theta_1$ のように、いくつもの物体を一度に動かす座標では、こう簡単には読めません）。
]

#definition(title: [定義　一般化運動量])[
  ラグランジアンを一般化座標の時間微分 $dot(q)_j$ で偏微分した
  $ p_j = (partial L) / (partial dot(q)_j) $
  を、座標 $q_j$ に対応する#strong[一般化運動量]（generalized momentum）と呼びます。

  ラグランジュ方程式は、$dot(p)_j = partial L \/ partial q_j$ と書けます。
]

#readeq[
  - #strong[意味]：$p_j$ の変わる速さは、ラグランジアンを $q_j$ で偏微分したもの（$T$ が $q_j$ を含まないとき、直交座標では力の成分、角ではトルク）で決まります。
  - #strong[符号]：$p_j$ の符号は、$dot(q)_j$ の符号と同じです（運動エネルギーが $dot(q)_j^2$ に正の係数をかけた形のとき）。
  - #strong[単位]：$p_j$ の単位は、エネルギーを $dot(q)_j$ の単位で割ったものです。$q_j$ が長さなら $"kg" dot "m/s"$、角なら $"kg" dot "m"^2"/s"$ です。
  - #strong[確かめ]：直交座標では、$p_x = m dot(x)$ で、$dot(p)_x = -partial U \/ partial x$ は運動方程式そのものです。
]

#misread[
  「一般化運動量は、いつも質量×速度」は誤りです。座標が角なら、一般化運動量は角運動量で、単位も違います。

  また、磁場の中の荷電粒子のように、ラグランジアンが速度を含む別の項をもつときは、一般化運動量は $m bold(v)$ と一致しません（深追い注意）。
]

#part[循環座標と保存量]

#step(2, [ラグランジアンに入っていない座標])[
  ラグランジアンが、ある座標 $q_k$ そのものを含まない（$dot(q)_k$ は含んでもよい）とします。すると $partial L \/ partial q_k = 0$ なので、ラグランジュ方程式は $dot(p)_k = 0$ で
  $ p_k = (partial L) / (partial dot(q)_k) = "一定" $
  です。運動を解かなくても、運動のあいだずっと一定の量が1つ見つかります。
]

#definition(title: [定義　循環座標])[
  ラグランジアンに含まれない一般化座標を、#strong[循環座標]（cyclic coordinate）と呼びます。循環座標に対応する一般化運動量は、運動のあいだ一定です。
]

#step(3, [保存則が、同じ仕組みで出てくる])[
  - 力を受けない物体：$L = (1 \/ 2) m (dot(x)^2 + dot(y)^2 + dot(z)^2)$ は $x$、$y$、$z$ のどれも含まないので、3つとも循環座標で、運動量の3成分がすべて一定です。
  - 一様な重力の中の物体：$L = (1 \/ 2) m (dot(x)^2 + dot(y)^2 + dot(z)^2) - m g z$ は $x$、$y$ を含まないので、水平な運動量 $m dot(x)$、$m dot(y)$ が一定です。鉛直な $z$ は循環座標ではなく、$m dot(z)$ は変わります。
  - 中心力：極座標の $L$ は $phi$ を含まないので、角運動量 $m r^2 dot(phi)$ が一定です。

  ラグランジアンが $q_k$ を含まないとは、$q_k$ を一定の量だけずらしても（物体全体を平行に動かしても、原点のまわりに回しても）、ラグランジアンが変わらないことです。

  座標を「ずらしても変わらない」なら、その座標に対応する一般化運動量が保存されるのです。
]

#part[保存量で、変数を1つ減らす]

#step(4, [中心力の問題を、1次元に直す])[
  中心力のもとで、$p_phi = m r^2 dot(phi)$ は一定です。これを使って、$r$ の方程式から $dot(phi)$ を消します。第6節ステップ4の $r$ の方程式 $m dot.double(r) = m r dot(phi)^2 - upright(d) U \/ upright(d) r$ に、$dot(phi) = p_phi \/ (m r^2)$ を入れると
  $ m dot.double(r) = p_phi^2 / (m r^3) - (dif U) / (dif r) = -upright(d) / (upright(d) r) (U(r) + p_phi^2 / (2 m r^2)) $
  です（$p_phi^2 \/ (2 m r^2)$ を $r$ で微分すると $-p_phi^2 \/ (m r^3)$ です）。$r$ の運動は、ポテンシャルエネルギー
  $ U_"eff" (r) = U(r) + p_phi^2 / (2 m r^2) $
  の中の、1次元の運動と同じです。第6巻第5節の有効ポテンシャルです（図7.1）。$U_"eff"$ の最も小さい点に $r$ があり、$dot(r) = 0$ なら、$r$ は変わらず、円軌道です。
]

#zu("7.1", fig71, [中心力の有効ポテンシャル $U_"eff"$（青）は、$U(r)$（橙の破線、ここでは引力）と、$p_phi^2 \/ (2 m r^2)$（緑の破線）の和。底の点（赤）が円軌道。エネルギー $E$ の線（紫）との交点で、$r$ が折り返す。])

#misread[
  「$dot(phi) = p_phi \/ (m r^2)$ を、先にラグランジアンに入れてから $r$ のラグランジュ方程式を出せばよい」は誤りです。

  $L = (1 \/ 2) m dot(r)^2 + p_phi^2 \/ (2 m r^2) - U(r)$ から方程式を出すと、$m dot.double(r) = -p_phi^2 \/ (m r^3) - upright(d) U \/ upright(d) r$ となり、$p_phi^2$ の項の符号が逆になります。ラグランジュ方程式は、$r$ と $phi$ を別々にずらして導いた式で、$partial L \/ partial r$ は $dot(phi)$ を止めたまま $r$ で微分したものです。

  先に $dot(phi) = p_phi \/ (m r^2)$ を入れると、$r$ で微分するときに $dot(phi)$ まで動かすことになり、$m r dot(phi)^2$ の項の符号が入れかわります。

  $dot(phi)$ を消すのは、方程式を出した#strong[あと]にします（エネルギー $T + U$ に入れるのは正しく、第6巻第5節はそうしました）。
]

#example("read-10",title: [球面振り子の円錐振り子])[
  球面振り子（第6節確認問題6.3）のラグランジアンは、次の式で、$phi$ を含みません。
  $ L = 1 / 2 m ell^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + m g ell cos theta $$phi$ は循環座標で、鉛直な軸のまわりの角運動量
  $ p_phi = m ell^2 dot(phi) sin^2 theta $
  が一定です。$theta$ の方程式 $m ell^2 dot.double(theta) = m ell^2 dot(phi)^2 sin theta cos theta - m g ell sin theta$ に $dot(phi) = p_phi \/ (m ell^2 sin^2 theta)$ を入れると
  $ m ell^2 dot.double(theta) = (p_phi^2 cos theta) / (m ell^2 sin^3 theta) - m g ell sin theta $
  です。右辺は、$U_"eff" (theta) = -m g ell cos theta + p_phi^2 \/ (2 m ell^2 sin^2 theta)$ を $theta$ で微分して $-1$ をかけたものです。$theta$ が一定の円錐振り子は、$U_"eff"$ の最も小さい点にあたります。
]

#stuck[
  #qa(
    [循環座標の $q_k$ そのものは、どう変わるのですか。],
    [$p_k$ が一定でも、$dot(q)_k$ は一定とは限りません。中心力では、$dot(phi) = p_phi \/ (m r^2)$ で、中心に近づくほど速く回ります（ケプラーの面積速度一定）。$r(t)$ を有効ポテンシャルで求めてから、$dot(phi)$ を時刻で積分すると、$phi(t)$ が求まります。],
  )
]

#summary[一般化運動量 $p_j = partial L \/ partial dot(q)_j$ は、物体が1つなら、長さの座標では運動量、角では角運動量です。\ ラグランジアンに含まれない循環座標があると、対応する $p_j$ は一定です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  一様な重力の中で、鉛直な平面の中を動く質量 $m$ の物体を考えます（$z$ は鉛直上向き）。ラグランジアンは次の式です。
  $ L = 1 / 2 m (dot(x)^2 + dot(z)^2) - m g z $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$p_x$ と $p_z$ を求め、循環座標を答えなさい。],
    [(2)　$p_x$ と $p_z$ のそれぞれについて、時刻とともにどう変わるかを、ラグランジュ方程式から答えなさい。],
  )
]

#exercise("s7.2", [7.2])[
  平面を動く質量 $m$ の物体に、原点からの距離に比例する引力がはたらき、ポテンシャルエネルギーは $U(r) = (1 \/ 2) k r^2$ です（平面のばね）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極座標 $(r, phi)$ でラグランジアンを書き、$p_r$ と $p_phi$ を求めなさい。循環座標はどれで、$p_phi$ は何を表しますか。],
    [(2)　有効ポテンシャル $U_"eff" (r)$ を書きなさい。],
    [(3)　角運動量が $p_phi != 0$ のときの円軌道の半径 $r_0$ と、そのときの角速度 $dot(phi)$ を符号も含めて求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  中心力のラグランジアン $L = (1 \/ 2) m (dot(r)^2 + r^2 dot(phi)^2) - U(r)$ について、よくある誤解の計算を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dot(phi) = p_phi \/ (m r^2)$ を先に $L$ に入れた式から $r$ の方程式を出し、$p_phi^2 \/ (m r^3)$ の項の符号を答えなさい。],
    [(2)　もとの $L$ から $r$ の方程式を出してから $dot(phi)$ を消し、(1) と比べなさい。$p_phi != 0$ として、半径が正で一定の円軌道の条件がどう違ってしまうかを、$U = -alpha \/ r$（$alpha > 0$、引力）で答えなさい。],
  )
]

#deepdive[
  ラグランジアンが時刻 $t$ を含まないときは、第4節の第一積分と同じ形をした量 $sum_j dot(q)_j (partial L \/ partial dot(q)_j) - L$ が一定になり、多くの場合、それは力学的エネルギーです。

  ずらしても変わらない性質（対称性）と保存量の結びつきは、第13巻第1節「対称性と保存則」と第13巻第2節「ネーターの定理」で一般の形にまとめ、エネルギーの保存は第13巻第3節「エネルギーの保存」で扱います。

  磁場の中の荷電粒子の一般化運動量は、第31巻第7節「荷電粒子のラグランジアン」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([一般化運動量を計算し、運動量や角運動量になることを確かめられる], [ステップ1、一般化運動量の定義、式を読む、よくある誤解（質量×速度）、確認問題7.1・7.2(1)]),
  ([循環座標があると、対応する一般化運動量が保存されることを示せる], [ステップ2・3、循環座標の定義、確認問題7.1]),
  ([保存量で変数を減らし、有効ポテンシャルで運動を調べられる], [ステップ4、図7.1、よくある誤解（先に入れる）、#study-ref("read-10")[解説例「球面振り子の円錐振り子」]、手が止まりやすいところ、確認問題7.2・7.3]),
)

#nextsec([第8節　拘束と未定乗数])[
  ここまでは、拘束の条件を一般化座標の中にしまい込み、拘束の力を式から消してきました。けれども、張力や垂直抗力そのものを知りたいこともありますし、拘束をしまい込む座標がうまく選べないこともあります。

  次の節では、拘束の条件を、未定乗数という数をかけてラグランジアンに足す方法を学びます。乗数からは、拘束の力も求まります。
]
]
