#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：極座標の単位ベクトル。点 P で e_r（O から遠ざかる向き、赤）と e_φ（φ が増える向き、青）。
// φ が違う点 Q では、2つの向きが回っている
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.3, 0), (4.4, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, -0.3), (0, 3.6), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((4.45, 0), anchor: "west", lab(size: 8.5pt)[$x$])
  content((0, 3.65), anchor: "south", lab(size: 8.5pt)[$y$])
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  let arrows(r, ph, name) = {
    let P = (r * calc.cos(ph), r * calc.sin(ph))
    line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    let er = (calc.cos(ph), calc.sin(ph))
    let ep = (-calc.sin(ph), calc.cos(ph))
    let L = 0.9
    line(P, (P.at(0) + L * er.at(0), P.at(1) + L * er.at(1)), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
    line(P, (P.at(0) + L * ep.at(0), P.at(1) + L * ep.at(1)), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
    circle(P, radius: 0.06, fill: c.ink, stroke: none)
    content((P.at(0) + 0.12, P.at(1) - 0.12), anchor: "north-west", lab(size: 8.5pt)[#name])
    content((P.at(0) + 1.05 * er.at(0), P.at(1) + 1.05 * er.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(e)_r$])
    content((P.at(0) + 1.05 * ep.at(0), P.at(1) + 1.05 * ep.at(1)), anchor: "south", lab(size: 8pt, fill: c.blue)[$bold(e)_phi$])
  }
  arrows(2.6, 22deg, [P])
  arrows(2.5, 60deg, [Q])
  arc((0, 0), start: 0deg, stop: 22deg, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.75, 0.13), anchor: "west", lab(size: 8pt)[$phi$])
})

// 図4.2：速度の分け方。P を通る道筋の接線の向きの速度 v を、e_r の成分 r′ と e_φ の成分 rφ′ に分ける
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pts = range(41).map(i => { let t = i / 40; let ph = 5deg + 60deg * t; let r = 1.4 + 1.6 * t; (r * calc.cos(ph), r * calc.sin(ph)) })
  line(..pts, stroke: (paint: c.ink, thickness: 0.8pt))
  // t = 0.5 の点：φ = 35°, r = 2.2。r' = 1.6、φ' = 60°（rad で 1.047）
  let ph = 35deg
  let r = 2.2
  let P = (r * calc.cos(ph), r * calc.sin(ph))
  let er = (calc.cos(ph), calc.sin(ph))
  let ep = (-calc.sin(ph), calc.cos(ph))
  let s = 0.5
  let vr = 1.6 * s
  let vp = r * 1.047 * s
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -0.05), anchor: "north-east", lab(size: 8pt)[O])
  let A = (P.at(0) + vr * er.at(0), P.at(1) + vr * er.at(1))
  let B = (P.at(0) + vp * ep.at(0), P.at(1) + vp * ep.at(1))
  let C = (P.at(0) + vr * er.at(0) + vp * ep.at(0), P.at(1) + vr * er.at(1) + vp * ep.at(1))
  line(A, C, B, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(P, A, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  line(P, B, stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line(P, C, stroke: (paint: c.ink, thickness: 1.4pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  circle(P, radius: 0.06, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1) - 0.12), anchor: "north-west", lab(size: 8.5pt)[P])
  content((A.at(0) + 0.06, A.at(1) - 0.04), anchor: "north-west", lab(size: 8pt, fill: c.red)[$r' bold(e)_r$])
  content((B.at(0) - 0.06, B.at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$r phi' bold(e)_phi$])
  content((C.at(0) + 0.06, C.at(1) + 0.04), anchor: "south-west", lab(size: 8.5pt)[$bold(v)$])
})

#opener(no: 4, title: [極座標の運動方程式], subtitle: [中心からの距離と角度で、速度と加速度を書く])

#goals(time: [80〜100分],
  [極座標の単位ベクトル $bold(e)_r$、$bold(e)_phi$ を作り、時刻による変わり方を求められる],
  [#strong[極座標の速度と加速度]を導き、各項の意味を説明できる],
  [中心力のもとでの運動方程式を極座標で書き、$r^2 phi'$ が一定になることを示せる],
)

#prereq[第5巻第6節（極座標）、第5巻第5節（中心力、角運動量保存則、面積速度）、第4巻第4節（位置・速度・加速度のベクトル、角速度）、第4巻第3節（外積）、第2巻第3節（三角関数の微分）、第1巻第3節（積の微分、合成関数の微分）（主なものを下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節で、2つの天体の相対運動は、決まった点から中心力を受ける1つの物体の運動になることを見ました。

角運動量が保存されるので、その運動は1つの平面の上で起こります（第5巻第5節）。この平面の上の運動を調べるには、直交座標 $(x, y)$ よりも、力の中心からの距離 $r$ と向きの角 $phi$ を使うほうが自然です。力が距離 $r$ だけで決まるからです。

けれども、運動方程式 $m bold(r)'' = bold(F)$ を $r$ と $phi$ で書くには、加速度を $r$ と $phi$ とその微分で表す必要があります。この節では、それを導きます。

#recall(src: [第5巻第5・6節、第4巻第4節、第2巻第3節、第1巻第3節])[
  - 極座標（第5巻第6節）：平面の点を、原点からの距離 $r$ と、$x$ 軸から測った角 $phi$ で表し、$x = r cos phi$、$y = r sin phi$ です。
  - 速度と加速度（第4巻第4節）：$bold(v) = upright(d) bold(r) \/ upright(d) t$、$bold(a) = upright(d) bold(v) \/ upright(d) t$ です。等速円運動の加速度は中心向きで、大きさ $R omega^2$ です。速さが変わる円運動では、これに接線の向きの部分が加わります。
  - 中心力と面積速度（第5巻第5節）：中心力のもとでは、中心のまわりの角運動量が保存され、面積速度 $|bold(L)| \/ (2 m)$ が一定です。
  - 三角関数の微分（第2巻第3節）：$phi$ で微分すると、$cos phi$ は $-sin phi$ に、$sin phi$ は $cos phi$ になります。$phi$ が時刻 $t$ の関数なら、合成関数の微分から、$cos phi$ を $t$ で微分すると $-phi' sin phi$ です。この節の「′」は時刻での微分です。
]

#part[極座標の単位ベクトル]

#step(1, [点ごとに向きの変わる単位ベクトル])[
  点 P の極座標を $(r, phi)$ とします。P で、2つの単位ベクトルを
  $ bold(e)_r = (cos phi, sin phi), quad bold(e)_phi = (-sin phi, cos phi) $
  と決めます。1つ目は、原点から点 P へ向かう向きの単位ベクトルで、$r$ が増える向きです（図4.1）。

  第1〜3節や第5巻第5節で $hat(bold(r)) = bold(r) \/ r$ と書いた向きと同じですが、この節からは、2つ目と対にして $bold(e)_r$ と書きます。

  2つ目は、1つ目を反時計回りに $90 degree$ 回した向きで、$phi$ が増える向きです。$bold(e)_r dot bold(e)_phi = -cos phi sin phi + sin phi cos phi = 0$ なので直交し、どちらも大きさは1です。

  直交座標の基本ベクトルと違って、2つの向きは点ごとに（$phi$ によって）変わります。
]

#zu("4.1", fig41, [極座標の単位ベクトル。点 P で、$bold(e)_r$（赤）は O から遠ざかる向き、$bold(e)_phi$（青）は $phi$ が増える向き。角 $phi$ の違う点 Q では、2つの向きがその分だけ回っている。])

#step(2, [単位ベクトルの時刻による変化])[
  物体が動くと、$phi$ が時刻 $t$ とともに変わるので、$bold(e)_r$ と $bold(e)_phi$ も変わります。成分ごとに、合成関数の微分を使って微分すると
  $ (dif bold(e)_r) / (dif t) = (-phi' sin phi, phi' cos phi) = phi' bold(e)_phi, quad (dif bold(e)_phi) / (dif t) = (-phi' cos phi, -phi' sin phi) = -phi' bold(e)_r $
  です。2つの単位ベクトルは、どちらも角速度 $phi'$ で回ります。$phi' > 0$ なら、$bold(e)_r$ の先は $bold(e)_phi$ の向きに、$bold(e)_phi$ の先は $-bold(e)_r$ の向きに動きます。
]

#part[速度と加速度]

#step(3, [位置と速度])[
  P の位置ベクトルは、O から P への向きに長さ $r$ なので、$bold(r) = r bold(e)_r$ です。積の微分（第1巻第3節）を成分ごとに使い、ステップ2を使うと
  $ bold(v) = (dif bold(r)) / (dif t) = r' bold(e)_r + r (dif bold(e)_r) / (dif t) = r' bold(e)_r + r phi' bold(e)_phi $
  です（図4.2）。速度の $bold(e)_r$ の成分 $r'$ は、O からの距離が増える割合で、遠ざかるとき正、近づくとき負です。

  $bold(e)_phi$ の成分 $r phi'$ は、O のまわりを回る向きの成分で、反時計回りのとき正、時計回りのとき負です。
]

#zu("4.2", fig42, [O から遠ざかりながら回る道筋（黒）の上の点 P での速度 $bold(v)$。$bold(e)_r$ の成分 $r'$（赤）と、$bold(e)_phi$ の成分 $r phi'$（青）に分かれる。])

#step(4, [加速度])[
  もう1回、積の微分とステップ2を使って微分すると
  $ bold(a) = (dif bold(v)) / (dif t) = r'' bold(e)_r + r' phi' bold(e)_phi + (r' phi' + r phi'') bold(e)_phi + r phi' (-phi' bold(e)_r) $
  です。$bold(e)_r$ と $bold(e)_phi$ の項をまとめると
  $ bold(a) = (r'' - r phi'^2) bold(e)_r + (2 r' phi' + r phi'') bold(e)_phi $
  です。$bold(e)_phi$ の成分は、$upright(d) (r^2 phi') \/ upright(d) t = 2 r r' phi' + r^2 phi''$ を使うと、$(1 \/ r) upright(d) (r^2 phi') \/ upright(d) t$ とも書けます。
]

#definition(title: [定義　極座標の速度と加速度])[
  平面の上を動く点の極座標を $(r(t), phi(t))$ とすると、速度と加速度は
  $ bold(v) = r' bold(e)_r + r phi' bold(e)_phi $
  $ bold(a) = (r'' - r phi'^2) bold(e)_r + 1 / r (dif (r^2 phi')) / (dif t) bold(e)_phi $
  です。これを#strong[極座標の速度と加速度]（velocity and acceleration in polar coordinates）と呼びます。
]

#readeq[
  - #strong[意味]：加速度の $bold(e)_r$ の成分のうち、$r''$ は距離の変わり方の加速、$-r phi'^2$ は回っていることによる中心向きの加速度です。$bold(e)_phi$ の成分は、回る勢い $r^2 phi'$ の変わり方を表します。
  - #strong[符号]：$-r phi'^2$ は、回る向き（$phi'$ の符号）によらず0以下で、いつも中心向き（$-bold(e)_r$ の向き）です。
  - #strong[単位]：$r phi'^2$ は $"m" times ("rad/s")^2 = "m/s"^2$ で、$r''$ と同じ単位です。
  - #strong[確かめ]：半径 $R$ の円の上を、一定の角速度 $omega$ で回るとき（$r = R$、$phi' = omega$）は、加速度は $bold(a) = -R omega^2 bold(e)_r$ で、中心向き、大きさ $R omega^2$ です。第4巻第4節の等速円運動の加速度に戻ります。
]

#misread[
  「加速度の $bold(e)_r$ の成分は $r''$ だけ」は誤りです。$r$ が一定でも（円運動でも）、回っていれば中心向きの加速度 $-r phi'^2$ があります。

  逆に、まっすぐ進む物体を極座標で見ると、$r''$ は0ではありませんが、$r'' - r phi'^2$ は0になります（#study-ref("read-11")[解説例「まっすぐ進む物体」]）。

  単位ベクトルの向きが変わることを忘れて、成分を1つずつ微分してはいけません。
]

#example("read-11",title: [まっすぐ進む物体])[
  力を受けずに、直線 $y = d$ の上を速度 $(v_0, 0)$ で進む物体を、極座標で見ます（$d > 0$）。$x = v_0 t$ とすると、$r = sqrt(v_0^2 t^2 + d^2)$ です。

  まず、$x = r cos phi$、$y = r sin phi$ を時刻で微分すると
  $ x' = r' cos phi - r phi' sin phi, quad y' = r' sin phi + r phi' cos phi $
  なので、$x y' - y x' = r^2 phi' (cos^2 phi + sin^2 phi) = r^2 phi'$ です（$r r'$ の項は打ち消し合います）。$x' = v_0$、$y' = 0$ を入れると
  $ r^2 phi' = v_0 t times 0 - d times v_0 = -v_0 d $
  で一定です。また、$r' = v_0^2 t \/ r$ です。これを積の微分で微分し、$r'$ を入れて通分してから $r^2 - v_0^2 t^2 = d^2$ を使うと
  $ r'' = v_0^2 / r - (v_0^2 t r') / r^2 = (v_0^2 (r^2 - v_0^2 t^2)) / r^3 = (v_0^2 d^2) / r^3 $
  です。いっぽう $phi' = -v_0 d \/ r^2$ なので、$r phi'^2 = r times v_0^2 d^2 \/ r^4 = v_0^2 d^2 \/ r^3$ で、$r'' - r phi'^2 = 0$ です。加速度の2つの成分がどちらも0で、力を受けない運動と合っています。
]

#part[中心力の運動方程式]

#step(5, [中心力のもとでの2つの式])[
  原点を中心とする中心力 $bold(F) = f(r) bold(e)_r$ を受けて、平面の上を動く質量 $m$ の物体を考えます。運動方程式 $m bold(a) = bold(F)$ を、$bold(e)_r$ と $bold(e)_phi$ の成分に分けると
  $ m (r'' - r phi'^2) = f(r), quad m / r (dif (r^2 phi')) / (dif t) = 0 $
  です。2つ目の式から、$r^2 phi'$ は時刻によらず一定です。
]

#theorem(title: [中心力と極座標])[
  中心力 $f(r) bold(e)_r$ のもとで平面の上を動く物体では、
  $ m r^2 phi' = L quad "（一定）", quad m (r'' - r phi'^2) = f(r) $
  が成り立ちます。$L$ は原点のまわりの角運動量の $z$ 成分（運動の平面に垂直な成分）です。
]

1つ目の式が角運動量保存則であることは、角運動量を計算すると確かめられます。外積（第4巻第3節）は3次元のベクトルどうしの演算なので、$bold(e)_r$、$bold(e)_phi$ に第3成分 0 を足して考えます。

$bold(e)_r times bold(e)_r = bold(0)$ で、$bold(e)_r times bold(e)_phi = (0, 0, cos^2 phi + sin^2 phi) = bold(e)_z$（$z$ 軸の向きの基本ベクトル）です。したがって $bold(r) times bold(v) = r bold(e)_r times (r' bold(e)_r + r phi' bold(e)_phi) = r^2 phi' bold(e)_z$ で、$bold(L) = m r^2 phi' bold(e)_z$ です。また、面積速度は $(1 \/ 2) |bold(r) times bold(v)| = (1 \/ 2) r^2 |phi'|$ で、第5巻第5節の面積速度一定と同じことを言っています。

#stuck[
  #qa(
    [$bold(e)_r$ や $bold(e)_phi$ を微分するとき、なぜ $phi'$ が出てくるのですか。],
    [$bold(e)_r = (cos phi, sin phi)$ の成分は $phi$ の関数で、$phi$ が時刻の関数なので、合成関数の微分で $phi'$ がかかります。たとえば $x$ 成分は $upright(d) \/ upright(d) t space cos phi = -phi' sin phi$ です。物体が速く回るほど（$phi'$ が大きいほど）、単位ベクトルの向きも速く変わります。],
  )
]

#summary[極座標の速度は $r' bold(e)_r + r phi' bold(e)_phi$、加速度は $(r'' - r phi'^2) bold(e)_r + (1 \/ r)(r^2 phi')' bold(e)_phi$ です。\ 中心力のもとでは $m r^2 phi'$ が一定（角運動量保存則）です。]

#exercise("E4-0", [距離が増えても加速しない運動],kind:[例題])[
力を受けない物体の位置が $(x,y)=(b,v t)$ です（$b,v>0$）。原点との距離 $r$ の2階微分を $t=0$ で求め、加速度が0であることと矛盾しないか説明しましょう。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$phi = pi \/ 3$ の点での $bold(e)_r$ と $bold(e)_phi$ を成分で書き、どちらも大きさが1で、互いに直交することを確かめなさい。],
    [(2)　$bold(e)_r = (cos phi, sin phi)$ を $phi$ で微分すると $bold(e)_phi$ になり、$bold(e)_phi$ を $phi$ で微分すると $-bold(e)_r$ になることを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  極座標の速度と加速度の式を、次の2つの運動に使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点が、$r = b t$、$phi = omega t$（$b$、$omega$ は正の定数）と、らせん状に広がる道筋を動きます。速度の $bold(e)_r$ 成分と $bold(e)_phi$ 成分を求め、速さを $t$ の式で書きなさい。また、加速度の $bold(e)_r$ 成分と $bold(e)_phi$ 成分を求めなさい。],
    [(2)　点が、半径 $R$ の円の上を、$phi = (1 \/ 2) alpha t^2$（$alpha$ は正の定数）と、だんだん速く回ります。加速度の $bold(e)_r$ 成分と $bold(e)_phi$ 成分と大きさを求め、$t = 0$ では接線の向きだけ、$t$ が大きいと中心向きの成分が大きくなることを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  平面の上を動く点の速さの2乗が $|bold(v)|^2 = r'^2 + r^2 phi'^2$ になることを、次の2通りで示しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極座標の速度の式と、$bold(e)_r$、$bold(e)_phi$ が直交する単位ベクトルであることを使う。],
    [(2)　$x = r cos phi$、$y = r sin phi$ を時刻で微分し、$x'^2 + y'^2$ を計算する。],
  )
]

#exercise("s4.4", [4.4])[
  原点を中心とする中心力 $f(r) bold(e)_r$ を受けて、平面の上を動く質量 $m$ の物体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動方程式の $bold(e)_phi$ 成分から、$m r^2 phi'$ が一定であることを示しなさい。],
    [(2)　物体が半径 $R$ の円の上を回るとき（$r = R$ が一定）、$phi'$ が一定であることを (1) から示しなさい。また、$bold(e)_r$ 成分の式から、$f(R) = -m R phi'^2$ となることを示しなさい。],
    [(3)　万有引力 $f(r) = -G M m \/ r^2$ のもとで、半径 $R$ の円の上を回るときの角速度 $phi'$ を求めなさい。],
  )
]

#deepdive[
  単位ベクトルが点ごとに向きを変える座標では、加速度に、単位ベクトルの変化から来る項（ここでは $-r phi'^2$ や $2 r' phi'$）が現れます。

  回る台の上に乗って運動を見ると、これらの項が「見かけの力」として現れます（第7巻第7節「回転座標系」）。

  また、運動方程式を、座標の取り方によらない形で書く方法があり、どんな座標でも同じ手順でこの節の式が得られます（第12巻第6節「ラグランジュ方程式を使う」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([極座標の単位ベクトルを作り、その時刻による変わり方を求められる], [ステップ1・2、図4.1、手が止まりやすいところ、確認問題4.1]),
  ([極座標の速度と加速度を導き、各項の意味を説明できる], [ステップ3・4、図4.2、極座標の速度と加速度の定義、式を読む、よくある誤解、確認問題4.2・4.3]),
  ([中心力のもとでの運動方程式を極座標で書き、$r^2 phi'$ が一定になることを示せる], [ステップ5、定理「中心力と極座標」、#study-ref("read-11")[解説例「まっすぐ進む物体」]、確認問題4.4]),
)

#nextsec([第5節　有効ポテンシャル])[
  中心力の運動方程式は、$r$ と $phi$ の2つの式になりました。次の節では、$r^2 phi'$ が一定であることを使って $phi'$ を消し、距離 $r$ だけの運動の問題にします。

  すると、第1巻で調べた直線の上の運動と同じように、エネルギーの図から運動の範囲が読めるようになります。
]
]
