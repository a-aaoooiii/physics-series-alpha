#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：止まった軸（鉛直）のまわりに回る物体の点 P。ω は軸の上向き（上から見て反時計回り）。
// P は半径 s の円（斜めから見た楕円）を回り、速度 v は円の接線の向き。r は軸の上の点 O から P へ
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let zc = 1.3
  let s = 1.5
  let k = 0.32
  // 軸
  line((0, -0.6), (0, 2.6), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 1.9), (0, 2.75), color: c.red, w: 1.4pt)
  content((0.1, 2.6), anchor: "west", lab(size: 8.5pt, fill: c.red)[$bold(omega)$])
  // P の回る円（楕円）
  let ell = range(0, 73).map(i => { let a = 360deg * i / 72; (s * calc.cos(a), zc + k * s * calc.sin(a)) })
  line(..ell, stroke: (paint: c.blue, thickness: 0.8pt))
  // 回る向き（手前を右から左へ = 上から見て反時計回り）
  let a0 = -100deg
  let a1 = -60deg
  arr((s * calc.cos(a0), zc + k * s * calc.sin(a0)), (s * calc.cos(a1), zc + k * s * calc.sin(a1)), color: c.blue, w: 0.9pt)
  // P と r、s
  let P = (s * calc.cos(-20deg), zc + k * s * calc.sin(-20deg))
  line(O, P, stroke: (paint: c.ink, thickness: 0.9pt))
  content((0.5 * P.at(0) + 0.08, 0.5 * P.at(1) - 0.05), anchor: "north-west", lab(size: 8.5pt)[$bold(r)$])
  line((0, zc), P, stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.5 * P.at(0), zc - 0.05), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$s$])
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1) - 0.06), anchor: "north-west", lab(size: 8pt)[P])
  // 速度（接線の向き：上から見て反時計回り）
  let tx = -s * calc.sin(-20deg)
  let ty = k * s * calc.cos(-20deg)
  let tn = calc.sqrt(tx * tx + ty * ty)
  arr(P, (P.at(0) + 0.9 * tx / tn, P.at(1) + 0.9 * ty / tn), color: c.orange, w: 1.1pt)
  content((P.at(0) + 0.95 * tx / tn + 0.05, P.at(1) + 0.95 * ty / tn), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$bold(v) = bold(omega) times bold(r)$])
  circle(O, radius: 0.055, fill: c.ink, stroke: none)
  content((-0.1, 0), anchor: "east", lab(size: 8pt)[O])
})

// 図3.2：地球の自転。北緯 λ の点 P は、半径 R cos λ の円を回る
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.5
  let lam = 35deg
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line((-R - 0.2, 0), (R + 0.2, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, -R - 0.3), (0, R + 0.3), stroke: (paint: c.sub, thickness: 0.6pt))
  arr((0, R + 0.3), (0, R + 0.95), color: c.red, w: 1.4pt)
  content((0.1, R + 0.8), anchor: "west", lab(size: 8.5pt, fill: c.red)[$bold(omega)$（南極から北極へ）])
  let P = (R * calc.cos(lam), R * calc.sin(lam))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  line((0, P.at(1)), P, stroke: (paint: c.orange, thickness: 1pt))
  content((0.5 * P.at(0), P.at(1) + 0.05), anchor: "south", lab(size: 8pt, fill: c.orange)[$R cos lambda$])
  arc((0, 0), start: 0deg, stop: lam, radius: 0.45, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.55 * calc.cos(lam / 2), 0.55 * calc.sin(lam / 2)), anchor: "west", lab(size: 8pt)[$lambda$])
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1)), anchor: "west", lab(size: 8pt)[P])
  content((R + 0.25, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[赤道])
})

#opener(no: 3, title: [角速度ベクトル], subtitle: [回る軸の向きと回る速さを、1つのベクトルで表す])

#goals(time: [60〜80分],
  [#strong[角速度ベクトル] $bold(omega)$ を定義し、回る物体の各点の速度が $bold(v) = bold(omega) times bold(r)$ と書けることを示せる],
  [回る物体に固定されたベクトルの変わり方が $bold(omega) times bold(A)$ になることを導いて使える],
  [回る台の上でさらに回る物体の角速度を、角速度ベクトルの和で求められる],
)

#prereq[第4巻第3節（外積）、第4巻第4節（角速度、等速円運動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

これまでは、回る軸の向きが決まっている運動だけを扱い、回る速さを数 $omega$ で表してきました。けれども、こまの軸は向きを変えながら回り、カーブを曲がる自動車の車輪は、車軸のまわりに回りながら、車といっしょに向きを変えます。

軸の向きが変わる回転を扱うには、回る速さだけでなく、軸の向きもいっしょに表す必要があります。

この節では、軸の向きと回る速さを、1つのベクトルで表します。これを使うと、回る物体の各点の速度や、回る物体に描いた矢印の変わり方が、外積で簡単に書けます。

第7節で、回る立場から見た運動を調べるときにも、この節の式を土台にします。

#recall(src: [第4巻第3・4節])[
  - 外積（第4巻第3節）：$bold(A) times bold(B)$ は、$bold(A)$ と $bold(B)$ の両方に垂直で、大きさは $|bold(A)| |bold(B)| sin theta$（$theta$ はなす角）、向きは $bold(A)$ から $bold(B)$ へ回す右ねじの進む向きのベクトルです。成分では $(A_y B_z - A_z B_y, A_z B_x - A_x B_z, A_x B_y - A_y B_x)$ です。
  - 等速円運動と角速度（第4巻第4節）：半径 $s$ の円を角速度 $omega$ で回る点の速さは $s omega$ で、速度は円の接線の向きです。
]

#part[角速度ベクトル]

#step(1, [軸の向きと回る速さをまとめる])[
  物体が、止まった1本の軸のまわりに、角速度 $omega$（1秒あたりに回る角）で回っているとします。右手の4本の指を、物体の回る向きに曲げたとき、親指の向く向きを考えます。

  この向きをもち、大きさが $|omega|$ のベクトルを $bold(omega)$ と書きます。軸の向きも、回る向きも、回る速さも、このベクトル1つで表せます。

  たとえば、$x y$ 平面の中で、$z$ 軸の正の向きから見て反時計回りに $omega$ で回るなら、$bold(omega) = (0, 0, omega)$ です。
]

#definition(title: [定義　角速度ベクトル])[
  回転の軸の向きをもち、大きさが角速度の大きさに等しく、向きが回る向きに右ねじを回したときにねじの進む向きであるベクトルを、#strong[角速度ベクトル]（angular velocity vector）と呼び、$bold(omega)$ と書きます。単位は rad/s です。
]

#step(2, [各点の速度は外積で書ける])[
  軸の上に点 O をとり、O から物体の点 P への位置ベクトルを $bold(r)$ とします（図3.1）。

  $bold(r)$ と $bold(omega)$ のなす角を $beta$ とすると、P の軸からの距離は $s = |bold(r)| sin beta$ です。P は、軸に垂直な平面の中で、半径 $s$ の円を回るので、速さは $s |bold(omega)| = |bold(omega)| |bold(r)| sin beta$ で、これは $|bold(omega) times bold(r)|$ に等しくなります。

  速度の向きは円の接線の向きで、軸（$bold(omega)$）にも、軸から P へ向かう向きにも垂直なので、$bold(omega)$ と $bold(r)$ の両方に垂直です。回る向きも右ねじの決まりと合うので
  $ bold(v) = bold(omega) times bold(r) $
  です。O を軸の上の別の点 O′ に取りかえると、位置ベクトルは $bold(omega)$ に平行なベクトル $bold(c)$ だけ変わりますが、$bold(omega) times bold(c) = bold(0)$ なので、速度は変わりません。
]

#zu("3.1", fig31, [止まった軸のまわりに回る物体の点 P。角速度ベクトル $bold(omega)$（赤）は軸の向きで、P は半径 $s$ の円（青）を回る。P の速度 $bold(v)$（橙）は $bold(omega) times bold(r)$ に等しい。])

#readeq[
  - #strong[意味]：回る物体の点の速度は、角速度ベクトルと、軸の上の点からの位置ベクトルの外積です。軸から遠い点ほど速く動きます。
  - #strong[符号]：$bold(omega) = (0, 0, omega)$、$bold(r) = (x, y, z)$ なら $bold(omega) times bold(r) = (-omega y, omega x, 0)$ です。$omega > 0$ のとき、$x$ 軸の上の点 $(x, 0, 0)$（$x > 0$）は $y$ の正の向きに動き、$z$ 軸の正の向きから見て反時計回りです。
  - #strong[単位]：$"rad/s" times "m"$ で、rad は単位のない数なので m/s です。
  - #strong[確かめ]：軸の上の点（$bold(r)$ が $bold(omega)$ に平行）では $bold(v) = bold(0)$ で、動きません。$z = 0$ の平面の点の速さは $omega sqrt(x^2 + y^2)$ で、半径 $sqrt(x^2 + y^2)$ の等速円運動の速さです。
]

#example("read-9",title: [地球の自転])[
  地球は、南極から北極へ向かう軸のまわりに、1回転を 23 時間 56 分（$8.62 times 10^4$~s）で回っています（太陽に対して1回転する1日 24 時間より少し短いのは、そのあいだに地球が公転で少し進むからです）。

  角速度ベクトルは、南極から北極へ向かう向きで、大きさは
  $ omega = (2 pi) / (8.62 times 10^4 "s") approx 7.29 times 10^(-5) "rad/s" $
  です。北緯 $lambda$ の地表の点は、軸からの距離が $R cos lambda$ の円を回るので（図3.2）、速さは $omega R cos lambda$ です。

  地球の半径 $R = 6.37 times 10^6$~m を使うと、赤道では $464$~m/s、北緯 $35 degree$ では $380$~m/s で、東向きに動いています。
]

#zu("3.2", fig32, [地球の自転の角速度ベクトル $bold(omega)$ は、南極から北極へ向かう。北緯 $lambda$ の点 P は、半径 $R cos lambda$（橙）の円を東向きに回る。])

#part[回る物体に固定されたベクトル]

#step(3, [固定されたベクトルの変わり方])[
  回る物体に、2つの点 P と Q を結ぶ矢印 $bold(A) = bold(r)_upright(P) - bold(r)_upright(Q)$ を描いたとします。矢印は物体といっしょに回るので、向きが変わります。時刻で微分すると、ステップ2から
  $ (dif bold(A)) / (dif t) = bold(v)_upright(P) - bold(v)_upright(Q) = bold(omega) times bold(r)_upright(P) - bold(omega) times bold(r)_upright(Q) = bold(omega) times bold(A) $
  です。物体に固定されたベクトルは、どれも、角速度ベクトルとの外積の割合で変わります。特に、物体といっしょに回る座標軸の単位ベクトル $bold(e)'_x$、$bold(e)'_y$、$bold(e)'_z$ は
  $ (dif bold(e)'_x) / (dif t) = bold(omega) times bold(e)'_x, quad (dif bold(e)'_y) / (dif t) = bold(omega) times bold(e)'_y, quad (dif bold(e)'_z) / (dif t) = bold(omega) times bold(e)'_z $
  と変わります。この式は、第7節で、回る立場から見た運動を調べるときの土台になります。
]

#step(4, [回る台の上で回る物体])[
  回転台が、止まった軸のまわりに角速度 $bold(omega)_1$ で回り、その上で、物体が回転台に対して角速度 $bold(omega)_2$ で回っているとします（$bold(omega)_2$ は、回転台に固定された向きの軸のまわりの回転を表すベクトルです）。

  物体に固定されたベクトル $bold(A)$ を、回転台に固定された単位ベクトルで $bold(A) = A_x bold(e)'_x + A_y bold(e)'_y + A_z bold(e)'_z$ と書きます。積の微分から
  $ (dif bold(A)) / (dif t) = ((dif A_x) / (dif t) bold(e)'_x + (dif A_y) / (dif t) bold(e)'_y + (dif A_z) / (dif t) bold(e)'_z) + (A_x (dif bold(e)'_x) / (dif t) + A_y (dif bold(e)'_y) / (dif t) + A_z (dif bold(e)'_z) / (dif t)) $
  です。1つ目のかっこは、回転台に乗った人から見た $bold(A)$ の変わり方で、ステップ3を回転台の上で使うと $bold(omega)_2 times bold(A)$ です。

  2つ目のかっこは、単位ベクトルが回転台といっしょに回ることによる変わり方で、ステップ3から $bold(omega)_1 times bold(A)$ です。したがって
  $ (dif bold(A)) / (dif t) = (bold(omega)_1 + bold(omega)_2) times bold(A) $
  で、物体は、地面に対して角速度ベクトル $bold(omega)_1 + bold(omega)_2$ で回っています。角速度ベクトルは、ベクトルとして足し合わせられます。
]

#example("read-10",title: [カーブを曲がる車輪])[
  自動車が、水平な道を、鉛直な軸のまわりに角速度 $Omega$ で曲がりながら進んでいます。車輪は、車軸（水平で、車といっしょに向きを変える）のまわりに、車に対して角速度 $omega_s$ で回っています。

  鉛直上向きを $z$ 軸、ある瞬間の車軸の向き（車の左向き）を $y$ 軸にとると、車輪の角速度ベクトルは、ステップ4から
  $ bold(omega) = (0, omega_s, Omega) $
  です。$omega_s = 30$~rad/s、$Omega = 0.20$~rad/s なら、大きさは $sqrt(30^2 + 0.20^2) approx 30.0007$~rad/s で、向きは車軸から $arctan (0.20 \/ 30) approx 0.38 degree$ だけ上に傾いています。

  車輪が回る軸は、車軸とはわずかに違う向きを向いています。
]

#misread[
  「角速度ベクトルは、物体の点が動く向きを指している」は誤りです。$bold(omega)$ は回転の軸の向きで、どの点の速度 $bold(omega) times bold(r)$ も、$bold(omega)$ に垂直です。

  回る向きは、$bold(omega)$ の向きと右ねじの決まりで表されています。
]

#stuck[
  #qa(
    [回る軸の向きを、なぜ右ねじの決まりで決めるのですか。左ねじではいけないのですか。],
    [どちらに決めても物理は変わりませんが、外積の向き（第4巻第3節）と同じ右ねじの決まりにしておくと、$bold(v) = bold(omega) times bold(r)$ が符号なしで成り立ちます。角運動量 $bold(r) times bold(p)$ やトルク $bold(r) times bold(F)$ も同じ決まりなので、止まった軸のまわりの回転では、軸の向きの角運動量も $L_z = I omega$ と符号なしで書けます。],
  )
]

#summary[角速度ベクトル $bold(omega)$ を使うと、回る物体の点の速度は $bold(omega) times bold(r)$、固定されたベクトルの変わり方は $bold(omega) times bold(A)$ です。角速度ベクトルは足し合わせられます。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  物体が、原点を通る軸のまわりに、角速度ベクトル $bold(omega) = (0, 0, 2.0)$~rad/s で回っています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $(3.0, 4.0, 5.0)$~m にある物体の点の速度を求め、その大きさが、軸からの距離と $|bold(omega)|$ の積に等しいことを確かめなさい。],
    [(2)　求めた速度が、$bold(omega)$ と位置ベクトルの両方に垂直であることを、内積で確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  地球の自転の角速度を $7.29 times 10^(-5)$~rad/s、半径を $6.37 times 10^6$~m とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　北緯 $60 degree$ の地表の点の、自転による速さを求めなさい。],
    [(2)　北緯 $lambda$ の点を原点からの位置ベクトル $bold(r) = R (cos lambda, 0, sin lambda)$（$z$ 軸は北極へ向かう向き）で表し、$bold(omega) times bold(r)$ を計算して、速度が東向き（$y$ の正の向き）で大きさ $omega R cos lambda$ であることを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  回る物体に固定されたベクトル $bold(A)$ は、$upright(d) bold(A) \/ upright(d) t = bold(omega) times bold(A)$ と変わります。$bold(omega)$ は一定とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|bold(A)|^2 = bold(A) dot bold(A)$ を時刻で微分して、$bold(A)$ の大きさが変わらないことを示しなさい。],
    [(2)　$bold(A) dot bold(omega)$ が変わらないことを示し、$bold(A)$ の先が、$bold(omega)$ に垂直な平面の中で円を描くことを説明しなさい。],
  )
]

#exercise("s3.4", [3.4])[
  回転台が、鉛直な $z$ 軸のまわりに角速度 2.0 rad/s で（上から見て反時計回りに）回っています。

  回転台の上で、円板が、回転台に固定された水平な軸のまわりに、回転台に対して 10 rad/s で回っています。

  ある瞬間、この水平な軸は $x$ 軸の向きで、円板の回る向きに右ねじを回すと、ねじは $x$ 軸の正の向きに進みます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この瞬間の、円板の地面に対する角速度ベクトルと、その大きさを求めなさい。],
    [(2)　円板の中心が回転台の軸の上にあるとき、円板の縁の点 $(0, 0.10, 0)$~m（中心からの位置）の、この瞬間の速度を求めなさい。],
  )
]

#deepdive[
  この節では、止まった軸のまわりの回転と、その組み合わせだけを扱いました。一般に、剛体のどんな運動も、各瞬間には、ある点（位置 $bold(R)$、速度 $bold(V)$）の動きと、その点のまわりの角速度ベクトル $bold(omega)$ の回転の組み合わせとして $bold(v) = bold(V) + bold(omega) times (bold(r) - bold(R))$ と書けます。

  異なる軸のまわりに回すと、回す順序によって結果が変わることがあります。そのため、回転の角をベクトルのようには足し合わせられません。

  足し合わせられるのは、角速度のような、限りなく小さな回転の割合だけです（第13巻第6節「オイラー角」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([角速度ベクトルを定義し、点の速度が $bold(omega) times bold(r)$ と書けることを示せる], [ステップ1・2、角速度ベクトルの定義、図3.1、式を読む、#study-ref("read-9")[解説例「地球の自転」]、よくある誤解、手が止まりやすいところ、確認問題3.1・3.2]),
  ([回る物体に固定されたベクトルの変わり方を導いて使える], [ステップ3、確認問題3.3]),
  ([回る台の上で回る物体の角速度を、ベクトルの和で求められる], [ステップ4、#study-ref("read-10")[解説例「カーブを曲がる車輪」]、確認問題3.4]),
)

#nextsec([第4節　実体振り子とこま])[
  角速度も、角運動量やトルクと同じように、ベクトルで扱えるようになりました。次の節では、大きさのある物体が支点のまわりに揺れる振り子と、速く回るこまの軸がゆっくり向きを変える運動を調べます。
]
]
