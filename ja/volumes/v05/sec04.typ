#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：点 O のまわりの角運動量 L = r × p。r と p がつくる平面に垂直で、右ねじの向き
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P3(x, y, z) = (x + 0.5 * y, z + 0.38 * y)
  let O = P3(0, 0, 0)
  // 平面の目安（r と p のつくる平面）
  line(P3(-0.4, -0.4, 0), P3(4.2, -0.4, 0), P3(4.2, 2.6, 0), P3(-0.4, 2.6, 0), close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.5pt))
  let Pt = P3(2.4, 0.6, 0)
  line(O, Pt, stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  line(Pt, P3(2.4, 0.6 + 1.8, 0), stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  line(O, P3(0, 0, 2.2), stroke: (paint: c.red, thickness: 1.5pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  circle(O, radius: 0.05, fill: c.ink, stroke: none)
  circle(Pt, radius: 0.07, fill: c.ink, stroke: none)
  content((O.at(0) - 0.1, O.at(1) - 0.05), anchor: "north-east", lab(size: 8.5pt)[O])
  content(((O.at(0) + Pt.at(0)) / 2, (O.at(1) + Pt.at(1)) / 2 - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$bold(r)$])
  content((P3(2.4, 0.6 + 1.8, 0).at(0) + 0.08, P3(2.4, 0.6 + 1.8, 0).at(1)), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$bold(p) = m bold(v)$])
  content((P3(0, 0, 2.2).at(0) + 0.1, P3(0, 0, 2.2).at(1)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$bold(L) = bold(r) times bold(p)$])
})

// 図4.2：トルクの大きさ。O から力の作用線までの距離（うでの長さ）d と力の大きさ F の積 F d
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let P = (2.6, 0.0)
  let th = 60deg
  let F = (1.3 * calc.cos(th), 1.3 * calc.sin(th))
  // 棒（ドア）
  rect((-0.1, -0.12), (3.2, 0.12), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  circle(O, radius: 0.09, fill: c.ink, stroke: none)
  content((-0.15, 0), anchor: "east", lab(size: 8.5pt)[O（ちょうつがい）])
  line(P, (P.at(0) + F.at(0), P.at(1) + F.at(1)), stroke: (paint: c.red, thickness: 1.4pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((P.at(0) + F.at(0) + 0.08, P.at(1) + F.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$bold(F)$])
  // 作用線（破線）
  line((P.at(0) - 1.9 * calc.cos(th), P.at(1) - 1.9 * calc.sin(th)), (P.at(0) + 1.9 * calc.cos(th), P.at(1) + 1.9 * calc.sin(th)), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  // O から作用線への垂線
  let dlen = 2.6 * calc.sin(th)
  let foot = (P.at(0) - 2.6 * calc.cos(th) * calc.cos(th), -2.6 * calc.cos(th) * calc.sin(th))
  line(O, foot, stroke: (paint: c.blue, thickness: 1.1pt))
  // 垂線の足の直角の印
  let q = 0.16
  line((foot.at(0) + q * calc.cos(th), foot.at(1) + q * calc.sin(th)), (foot.at(0) + q * calc.cos(th) - q * calc.sin(th), foot.at(1) + q * calc.sin(th) + q * calc.cos(th)), (foot.at(0) - q * calc.sin(th), foot.at(1) + q * calc.cos(th)), stroke: (paint: c.ink, thickness: 0.5pt))
  content(((O.at(0) + foot.at(0)) / 2 - 0.05, (O.at(1) + foot.at(1)) / 2 - 0.05), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[$d = r sin theta$])
  arc(P, start: 0deg, stop: 60deg, radius: 0.45, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((P.at(0) + 0.55, P.at(1) + 0.2), anchor: "west", lab(size: 8.5pt)[$theta$])
  content((1.3, 0.15), anchor: "south", lab(size: 8.5pt)[$r$])
})

#opener(no: 4, title: [角運動量とトルク], subtitle: [回る勢いと、回そうとするはたらきを、外積で表す])

#goals(time: [70〜90分],
  [ある点のまわりの#strong[角運動量] $bold(L) = bold(r) times bold(p)$ を計算し、その大きさと向きを説明できる],
  [#strong[トルク] $bold(N) = bold(r) times bold(F)$ を計算し、$dif bold(L) \/ upright(d) t = bold(N)$ を運動方程式から導ける],
  [質点系の角運動量の変わり方が、外力のトルクで決まることを説明し、つり合いの問題に使える],
)

#prereq[第1節（運動量）、第3節（質点系、内力と外力）、第1巻第3節（積の微分）、第1巻第7節（作用反作用の法則）、第4巻第2節（内積）、第4巻第3節（外積、右手系）、第4巻第4節（速度ベクトル、等速円運動と角速度）、第4巻第5節（放物運動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ドアを開けるとき、ちょうつがいの近くを押すより、遠くを押すほうが楽に開きます。氷の上で回るスケートの選手は、広げていた腕を縮めると速く回ります。

同じ大きさの力でも、どこにどの向きに加えるかで、物体の回り方は変わります。

第1節では、運動方程式から運動量と力積を作り、運動量を変えるのが力であることを示しました。この節では、位置ベクトルと運動方程式の外積をとって、回る運動の勢い（角運動量）と、それを変えるはたらき（トルク）を作ります。

#recall(src: [第1・3節、第1巻第3・7節、第4巻第3・4節])[
  - 外積（第4巻第3節）：2つのベクトルの外積 $bold(A) times bold(B)$ は、$bold(A)$ にも $bold(B)$ にも垂直です。向きは $bold(A)$ から $bold(B)$ へ回す右ねじの進む向きで、大きさは $|bold(A)| |bold(B)| sin theta$（$theta$ は $bold(A)$ と $bold(B)$ のなす角）です。また、$bold(B) times bold(A) = -bold(A) times bold(B)$、$bold(A) times bold(A) = bold(0)$ です。成分では $bold(A) times bold(B) = (A_y B_z - A_z B_y, A_z B_x - A_x B_z, A_x B_y - A_y B_x)$ です。
  - 等速円運動（第4巻第4節）：半径 $R$ の円を角速度 $omega$ で回るとき、速さは $v = R omega$ で、速度は円の接線の向きです。
  - 運動量（第1節）：$bold(p) = m bold(v)$、$dif bold(p) \/ upright(d) t = bold(F)$ です。質点系の内力は、作用反作用の法則（第1巻第7節）から $bold(F)_(j i) = -bold(F)_(i j)$ です（第3節）。
  - 積の微分（第1巻第3節）：$(f g)' = f' g + f g'$ です。
]

#part[角運動量]

#step(1, [位置と運動量の外積を作る])[
  止まっている点 O を決め、O から質点への位置ベクトルを $bold(r)$、質点の運動量を $bold(p) = m bold(v)$ とします。

  この2つのベクトルの外積 $bold(r) times bold(p)$ を考えます（図4.1）。たとえば、質点が O を中心とする半径 $R$ の円の上を、角速度 $omega$ で回るとき、$bold(r)$ と $bold(v)$ はいつも直交するので、外積の大きさは
  $ |bold(r) times bold(p)| = |bold(r)| |bold(p)| = R (m v) = m R^2 omega $
  です。向きは円の面に垂直で、回る向きに右ねじを回したときに進む向きです。速く回るほど、また中心から遠いほど大きく、「O のまわりを回る勢い」を表しています。
]

#zu("4.1", fig41, [点 O のまわりの角運動量。位置ベクトル $bold(r)$（青）と運動量 $bold(p)$（橙）の外積で、2つがつくる平面（灰色）に垂直、右ねじの進む向き（赤）。])

#definition(title: [定義　角運動量])[
  点 O のまわりの、質点の#strong[角運動量]（angular momentum）を
  $ bold(L) = bold(r) times bold(p) = m bold(r) times bold(v) $
  と定義します（$bold(r)$ は O からの位置ベクトル）。単位は kg·m²/s です。角運動量は、どの点のまわりで考えるかによって値が変わります。
]

#part[トルク]

#step(2, [角運動量を時刻で微分する])[
  ベクトルの微分は、成分ごとの微分です（第4巻第4節）。そこで、外積の $x$ 成分 $r_y p_z - r_z p_y$ を時刻で微分します（$'$ は時刻での微分を表します）。

  積の微分を使い、$bold(r)$ の成分を微分した項と $bold(p)$ の成分を微分した項に分けると
  $ (r_y p_z - r_z p_y)' = (r'_y p_z + r_y p'_z) - (r'_z p_y + r_z p'_y) = (r'_y p_z - r'_z p_y) + (r_y p'_z - r_z p'_y) $
  です。最後の式の2つのかっこを、思い出そうの外積の成分の式と見比べます。1つ目は $(dif bold(r) \/ upright(d) t) times bold(p)$ の $x$ 成分、2つ目は $bold(r) times (dif bold(p) \/ upright(d) t)$ の $x$ 成分です。

  $y$ 成分と $z$ 成分も、$x$、$y$、$z$ の文字を順にまわせば同じです。3つの成分をまとめると、次の式になります。
  $ upright(d) / (upright(d) t) (bold(r) times bold(p)) = (dif bold(r)) / (dif t) times bold(p) + bold(r) times (dif bold(p)) / (dif t) $
  積の微分と同じ形です。ただし、外積は順番を入れかえると符号が変わるので、$bold(r)$ の側を左、$bold(p)$ の側を右に置いたままにします。

  O は止まっているので、$dif bold(r) \/ upright(d) t$ は質点の速度 $bold(v)$ で、右辺の1つ目は $bold(v) times m bold(v) = bold(0)$（同じ向きのベクトルの外積）です。

  2つ目は、運動方程式 $dif bold(p) \/ upright(d) t = bold(F)$ から $bold(r) times bold(F)$ です。
]

#definition(title: [定義　トルク])[
  点 O のまわりの、力 $bold(F)$ の#strong[トルク]（torque）を
  $ bold(N) = bold(r) times bold(F) $
  と定義します（$bold(r)$ は O から力がはたらく点への位置ベクトル）。単位は N·m です。大きさは、$bold(r)$ と $bold(F)$ のなす角を $theta$ として $|bold(N)| = r F sin theta$ です。

  高校の物理で学んだ「力のモーメント」は、トルクの大きさに、回そうとする向きの符号をつけたものです。
]

#theorem(title: [角運動量とトルク])[
  質点の、止まっている点 O のまわりの角運動量の変わる速さは、O のまわりの合力のトルクに等しくなります。
  $ (dif bold(L)) / (dif t) = bold(N) $
]

#readeq[
  - #strong[意味]：トルクは、O のまわりに回そうとするはたらきです。運動量を変えるのが力であるように、角運動量を変えるのはトルクです。
  - #strong[符号]：向きは外積で決まります。平面の上の運動では、$bold(N)$ は面に垂直で、反時計回りに回そうとするとき（面の上から見て）手前向きです。
  - #strong[単位]：kg·m²/s を s で割ると kg·m²/s² で、N = kg·m/s² なので N·m です。両辺がそろいます（トルクの N·m は、エネルギーの J と同じ組み立てですが、別の量です）。
  - #strong[確かめ]：$bold(r)$ と $bold(F)$ が平行（$theta = 0$ か $pi$）なら $sin theta = 0$ で、$bold(N) = bold(0)$ です。ちょうつがいに向けてドアを押しても（$theta = pi$）、ドアは回りません。
]

力がはたらく点を通り、力の向きに引いた直線を、力の作用線と呼びます。$r sin theta$ は、O から作用線までの距離 $d$ です（図4.2 の直角三角形で、斜辺が $r$ です）。

つまり、トルクの大きさは「力の大きさ $times$ O から作用線までの距離」で、この距離をうでの長さとも呼びます。同じ力でも、うでが長いほどトルクは大きくなります。

#zu("4.2", fig42, [ちょうつがい O から $r$ の点に、角 $theta$ で力 $bold(F)$ を加える。トルクの大きさは $r F sin theta = F d$ で、$d$ は O から力の作用線（赤の破線）までの距離（うでの長さ）。])

#example("read-8",title: [ドアを押す])[
  ちょうつがいから 0.80 m の点を、ドアの面に垂直に 20 N の力で押すと、トルクの大きさは $0.80 times 20 = 16$~N·m です。

  同じ点を、ドアの面と $30 degree$ の角をなす向きに 20 N で押すと、$0.80 times 20 times sin 30 degree = 8.0$~N·m で、半分になります。

  ちょうつがいから 0.20 m の点を垂直に押すときに同じ 16 N·m を出すには、$16 \/ 0.20 = 80$~N の力が要ります。
]

#example("read-9",title: [まっすぐ進む質点の角運動量])[
  力を受けずに、直線 $y = d$ の上を速度 $(v_0, 0, 0)$ で等速に進む質量 $m$ の質点の、原点のまわりの角運動量を求めます。

  位置は $bold(r) = (v_0 t, d, 0)$ なので
  $ bold(L) = m bold(r) times bold(v) = m (d times 0 - 0 times 0, quad 0 times v_0 - v_0 t times 0, quad v_0 t times 0 - d times v_0) = (0, 0, -m v_0 d) $
  で、時刻によらず一定です。力がないのでトルクも0で、定理と合っています。大きさ $m v_0 d$ は「運動量 $times$ 原点から進む直線までの距離」です。
]

#part[質点系の角運動量]

#step(3, [内力のトルクは打ち消し合う])[
  質点系の、点 O のまわりの角運動量の和 $bold(L) = sum_i bold(r)_i times bold(p)_i$ を考えます。質点 $i$ ごとに定理を使って足すと、外力のトルクの和と、内力のトルクの和 $sum_i sum_(j != i) bold(r)_i times bold(F)_(i j)$ が現れます。

  内力のトルクを、質点 $i$ と $j$ の組ごとにまとめると、作用反作用の法則 $bold(F)_(j i) = -bold(F)_(i j)$ から
  $ bold(r)_i times bold(F)_(i j) + bold(r)_j times bold(F)_(j i) = (bold(r)_i - bold(r)_j) times bold(F)_(i j) $
  です。2つの質点がおよぼし合う力が、2つを結ぶ直線に沿っている（引き合うか、押し合う）なら、$bold(F)_(i j)$ は $bold(r)_i - bold(r)_j$ と平行なので、この外積は $bold(0)$ です。
]

#theorem(title: [質点系の角運動量])[
  質点どうしがおよぼし合う力が、どれも2つの質点を結ぶ直線に沿っているなら、質点系の角運動量の和の変わる速さは、外力のトルクの和に等しくなります。
  $ (dif bold(L)) / (dif t) = bold(N)^"外" quad (bold(N)^"外" = sum_i bold(r)_i times bold(F)_i^"外") $
  外力のトルクの和が $bold(0)$ なら、$bold(L)$ は変わりません。止まっている物体では、運動量も角運動量も変わらないので、外力の和もトルクの和も $bold(0)$ です。
]

#misread[
  「角運動量は、回っている物体だけがもつ」は誤りです。#study-ref("read-9")[解説例「まっすぐ進む質点の角運動量」]のように、まっすぐ進む質点も、その直線の上にない点のまわりでは角運動量をもちます。

  角運動量は「どの点のまわりで考えるか」を決めて初めて決まる量で、点を取りかえると値が変わります。
]

#stuck[
  #qa(
    [角運動量やトルクを考える点 O は、どう選べばよいのですか。],
    [止まっている点なら、どの点を選んでも、定理 $dif bold(L) \/ upright(d) t = bold(N)$ は、同じ点のまわりの $bold(L)$ と $bold(N)$ について成り立ちます。計算が楽になるように選びます。たとえば、ちょうつがいのまわりで考えれば、ちょうつがいが押す力（大きさも向きもわからないことが多い力）は、ちょうつがいにはたらくので、トルクが0になり、考えずに済みます。止まった物体のつり合いでは、どの点のまわりでもトルクの和は0です。],
  )
]

#summary[角運動量 $bold(L) = bold(r) times bold(p)$ はトルク $bold(N) = bold(r) times bold(F)$ で変わります：$dif bold(L) \/ upright(d) t = bold(N)$。\ 質点系の角運動量の和は、外力のトルクだけで変わります。]

#exercise("E4-0", [力を加える場所を変える],kind:[例題])[
原点を通る$z$軸のまわりに回れる板があります。板の上の点$(2,1,0)$~mに力$(3,0,0)$~Nを加えます。トルクの$z$成分を求めましょう。

押す点を$(5,1,0)$~mに変えるとどうなりますか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  質量 2.0 kg の質点が、位置 $bold(r) = (3.0, 4.0, 0)$~m を、速度 $bold(v) = (-4.0, 3.0, 0)$~m/s で通過します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点のまわりの角運動量を成分で求めなさい。],
    [(2)　$bold(r)$ と $bold(v)$ が直交することを確かめ、(1) の大きさが $m |bold(r)| |bold(v)|$ に等しいことを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  $x y$平面上に、原点を通る$z$軸のまわりに回れる板が静止しています。板の上の点$bold(r) = (0.20, 0.10, 0)$~mに、力$bold(F) = (5.0, 10, 0)$~Nを加えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点のまわりのトルクを成分で求めなさい。],
    [(2)　板は、$z$ 軸の正の向きから見て、時計回りと反時計回りのどちらに回り始めますか。],
  )
]

#exercise("s4.3", [4.3])[
  重力加速度を $9.8 space "m/s"^2$ とします。シーソーの支点から左に 1.5 m の位置に、質量 30 kg の子どもが座っています。支点の右に質量 45 kg の子どもを座らせて、シーソーを水平に止めます。

  シーソーの板の重さは、支点のまわりにトルクを生まないとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2人の子どもと板を、1つの質点系と考えます。支点のまわりのトルクの和を考えるとき、子どもと板がおよぼし合う力と、支点が板を押す力を入れなくてよい理由を説明しなさい。],
    [(2)　質量 45 kg の子どもは、支点から右にどれだけ離れた位置に座ればよいですか。],
  )
]

#exercise("s4.4", [4.4])[
  一様な重力 $(0, 0, -m g)$ のもとで、原点から速度 $(v_0, 0, 0)$ で水平に投げた質量 $m$ の質点を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻 $t$ での位置と速度を書き、原点のまわりの角運動量 $bold(L)(t)$ を求めなさい。],
    [(2)　原点のまわりの重力のトルク $bold(N)(t)$ を求め、$dif bold(L) \/ upright(d) t = bold(N)$ が成り立つことを確かめなさい。],
    [(3)　$bold(L) = m bold(r) times bold(v)$ を、ステップ2の外積の微分の規則で微分し、運動方程式を使って、(2) の結果が出てくることを示しなさい。],
  )
]

#deepdive[
  この節の点 O は、止まっている点でした。O が動くと、$dif bold(r) \/ upright(d) t$ が質点の速度と違うので、$dif bold(L) \/ upright(d) t = bold(N)$ はふつう成り立ちません（重心のまわりだけは、重心が加速していても成り立ちます。第10節「重心運動と相対運動」）。

  ステップ3の結論には、内力が2つの質点を結ぶ直線に沿うという条件もありました。重力や、電荷の間にはたらく力はこの条件を満たします。

  いっぽう、動く電荷どうしの磁気の力のように、この条件を満たさない力もあり、そのときは電磁場そのものがもつ運動量や角運動量まで考えに入れます（第21巻第5節「電磁場の運動量」）。

  また、角運動量は、量子力学では飛び飛びの値しかとらない量として現れます（第41巻第3節「角運動量の固有値」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([角運動量を計算し、その大きさと向きを説明できる], [ステップ1、図4.1、角運動量の定義、#study-ref("read-9")[解説例「まっすぐ進む質点の角運動量」]、よくある誤解、確認問題4.1]),
  ([トルクを計算し、$dif bold(L) \/ upright(d) t = bold(N)$ を導ける], [ステップ2、トルクの定義、定理「角運動量とトルク」、式を読む、図4.2、#study-ref("read-8")[解説例「ドアを押す」]、確認問題4.2・4.4]),
  ([質点系の角運動量が外力のトルクで変わることを説明し、つり合いに使える], [ステップ3、定理「質点系の角運動量」、確認問題4.3]),
)

#nextsec([第5節　中心力と角運動量保存])[
  トルクが0なら、角運動量は変わりません。次の節では、いつも決まった1点に向かう（またはその点から遠ざかる）力を受ける質点を考えます。

  このとき、その点のまわりのトルクは0で、角運動量が保存されます。そこから、質点が1つの平面の上を動くことや、一定の時間に掃く面積が等しいことを導きます。
]
]
