#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：上から見た回る円板（反時計回り、ω は紙面の手前向き）。円板の上を、左上の向きに速度 v′ で動く物体 P に、
// 回転座標系で見えるはたらく2つの慣性力：遠心力（軸から遠ざかる向き）と、コリオリ力（v′ の右向き）
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.2
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 回る向き
  arc((0, 0), start: 100deg, stop: 145deg, radius: R + 0.25, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: ">", fill: c.green))
  content((-1.2, R + 0.35), anchor: "south", lab(size: 8pt, fill: c.green)[回る向き])
  // 中心の ω（手前向き）
  circle((0, 0), radius: 0.16, fill: white, stroke: (paint: c.green, thickness: 0.9pt))
  circle((0, 0), radius: 0.05, fill: c.green, stroke: none)
  content((0.22, 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[$bold(omega)$])
  // 物体 P（中心から 225° の向き。v′ は上向き、コリオリ力は右向き、遠心力は左下向き）
  let P = (1.25 * calc.cos(225deg), 1.25 * calc.sin(225deg))
  line((0, 0), P, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle(P, radius: 0.09, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1) - 0.08), anchor: "north-west", lab(size: 8pt)[P])
  // 速度 v′（上向き）
  let vd = (0, 1)
  arr(P, (P.at(0) + 1.25 * vd.at(0), P.at(1) + 1.25 * vd.at(1)), color: c.blue, w: 1.1pt)
  content((P.at(0) - 0.08, P.at(1) + 1.15), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(v)'$])
  // コリオリ力（v′ の右向き = 時計回りに 90° 回した向き）
  let cd = (1, 0)
  line(P, (P.at(0) + 1.0 * cd.at(0), P.at(1) + 1.0 * cd.at(1)), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  arr((P.at(0) + 0.98 * cd.at(0), P.at(1) + 0.98 * cd.at(1)), (P.at(0) + 1.1 * cd.at(0), P.at(1) + 1.1 * cd.at(1)), color: c.orange, w: 1.1pt)
  content((P.at(0) + 1.15 * cd.at(0), P.at(1) + 1.15 * cd.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[コリオリ力])
  // 遠心力（O から P の向き）
  let sl = calc.sqrt(P.at(0) * P.at(0) + P.at(1) * P.at(1))
  let fd = (P.at(0) / sl, P.at(1) / sl)
  line(P, (P.at(0) + 0.8 * fd.at(0), P.at(1) + 0.8 * fd.at(1)), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  arr((P.at(0) + 0.78 * fd.at(0), P.at(1) + 0.78 * fd.at(1)), (P.at(0) + 0.9 * fd.at(0), P.at(1) + 0.9 * fd.at(1)), color: c.red, w: 1.1pt)
  content((P.at(0) + 0.9 * fd.at(0) - 0.15, P.at(1) + 0.9 * fd.at(1) - 0.15), anchor: "north-east", lab(size: 8pt, fill: c.red)[遠心力])
})

// 図7.2：なめらかな回る円板（反時計回り）の中心から、慣性系で見てまっすぐ進む物体。
// 左：慣性系 S から見ると直線。右：円板といっしょに回る座標系 S′ から見ると、右へ曲がっていく曲線
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.7
  let k = 1.0 / R * 1.6
  let n = 6
  // 左
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  arc((0, 0), start: 30deg, stop: 75deg, radius: R + 0.2, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: ">", fill: c.green))
  line((0, 0), (R, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for i in range(0, n + 1) { circle((R * i / n, 0), radius: 0.06, fill: c.blue, stroke: none) }
  content((0, R + 0.45), anchor: "south", lab(size: 8pt)[慣性系 S から見ると])
  // 右
  let x0 = 4.6
  circle((x0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line(..range(0, 61).map(i => { let s = R * i / 60; (x0 + s * calc.cos(k * s * 1rad), -s * calc.sin(k * s * 1rad)) }), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for i in range(0, n + 1) { let s = R * i / n; circle((x0 + s * calc.cos(k * s * 1rad), -s * calc.sin(k * s * 1rad)), radius: 0.06, fill: c.blue, stroke: none) }
  content((x0, R + 0.45), anchor: "south", lab(size: 8pt)[円板の座標系 S′ から見ると])
})

#opener(no: 7, title: [回転座標系], subtitle: [回る立場から見ると、遠心力とコリオリ力が現れる])

#goals(time: [80〜100分],
  [#strong[回転座標系]から見たベクトルの変わり方と、慣性系から見た変わり方の関係を導ける],
  [回転座標系の運動方程式を導き、#strong[遠心力]と#strong[コリオリ力]の向きと大きさを読み取れる],
  [回る円板の上の物体の運動を、遠心力とコリオリ力で説明できる],
)

#prereq[第3節（角速度ベクトル、回る物体に固定されたベクトルの変わり方）、第5節（慣性系）、第6節（慣性力）、第4巻第3節（外積、ベクトル三重積）、第4巻第4節（等速円運動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

私たちは、自転する地球の上で暮らしています。地面に固定した座標系は、地球といっしょに回っているので、厳密には慣性系ではありません。回転台や遊園地の回る乗り物の上も、同じく回る座標系です。

第6節では、向きを変えずに加速する座標系で、慣性力を1つ加えれば運動方程式が使えることを見ました。

座標軸そのものが回る場合はどうなるでしょうか。この節では、第3節の角速度ベクトルを使って、回る座標系から見た運動方程式を導きます。

そこには、遠心力と、動く物体だけにはたらくコリオリ力という、2つの慣性力が現れます。

#recall(src: [第3・5・6節、第4巻第3・4節])[
  - 固定されたベクトルの変わり方（第3節）：角速度ベクトル $bold(omega)$ で回る物体に固定されたベクトル $bold(A)$ は、$upright(d) bold(A) \/ upright(d) t = bold(omega) times bold(A)$ と変わります。物体といっしょに回る座標軸の単位ベクトル $bold(e)'_x$、$bold(e)'_y$、$bold(e)'_z$ も同じです。
  - 慣性系と慣性力（第5・6節）：運動方程式 $m bold(a) = bold(F)$ がそのまま成り立つのは慣性系です。慣性系でない座標系でも、見かけの力を加えれば、運動方程式が使えます。
  - ベクトル三重積（第4巻第3節）：$bold(A) times (bold(B) times bold(C)) = bold(B) (bold(A) dot bold(C)) - bold(C) (bold(A) dot bold(B))$ です。
  - 等速円運動（第4巻第4節）：半径 $R$、角速度 $omega$ の等速円運動の加速度は、中心を向き、大きさは $R omega^2$ です。
]

#part[回る座標系から見たベクトルの変わり方]

#step(1, [回転座標系])[
  慣性系 S と同じ原点 O をもち、座標軸が、S に対して一定の角速度ベクトル $bold(omega)$ で回る座標系 S′ を考えます。

  S′ の座標軸の単位ベクトルを $bold(e)'_x$、$bold(e)'_y$、$bold(e)'_z$ とすると、これらは S′ に固定されたベクトルなので、第3節から
  $ (dif bold(e)'_x) / (dif t) = bold(omega) times bold(e)'_x, quad (dif bold(e)'_y) / (dif t) = bold(omega) times bold(e)'_y, quad (dif bold(e)'_z) / (dif t) = bold(omega) times bold(e)'_z $
  と変わります（S から見た変わり方です）。
]

#definition(title: [定義　回転座標系])[
  慣性系に対して、ある軸のまわりに回る座標系を、#strong[回転座標系]（rotating frame）と呼びます。

  この節では、慣性系と原点を共有し、一定の角速度ベクトル $bold(omega)$ で回る回転座標系を扱います。
]

#step(2, [2つの立場から見た変わり方])[
  どんなベクトル $bold(B)$ も、S′ の単位ベクトルで $bold(B) = B'_x bold(e)'_x + B'_y bold(e)'_y + B'_z bold(e)'_z$ と書けます。S′ にいる人は、自分の座標軸を止まっていると考えるので、$bold(B)$ の変わり方を、成分の変わり方だけで
  $ ((dif bold(B)) / (dif t))_upright(S') = (dif B'_x) / (dif t) bold(e)'_x + (dif B'_y) / (dif t) bold(e)'_y + (dif B'_z) / (dif t) bold(e)'_z $
  と測ります。S にいる人から見ると、単位ベクトルも回るので、積の微分から、それらの変わり方の分が加わります。ステップ1を使うと
  $ ((dif bold(B)) / (dif t))_upright(S) = ((dif bold(B)) / (dif t))_upright(S') + B'_x bold(omega) times bold(e)'_x + B'_y bold(omega) times bold(e)'_y + B'_z bold(omega) times bold(e)'_z $
  で、最後の3つの項はまとめて $bold(omega) times bold(B)$ です。したがって
  $ ((dif bold(B)) / (dif t))_upright(S) = ((dif bold(B)) / (dif t))_upright(S') + bold(omega) times bold(B) $
  です。これは、第3節ステップ4の、回る台の上で回る物体の式と同じ考え方です。
]

#readeq[
  - #strong[意味]：慣性系から見た変わり方は、回る座標系から見た変わり方に、座標系といっしょに回ることによる分 $bold(omega) times bold(B)$ を足したものです。
  - #strong[符号]：$+bold(omega) times bold(B)$ は、S′ の座標軸が S に対して、$bold(omega)$ の向きに右ねじを回す向きに回ることから来ます。S′ から見て止まっている（成分が一定の）ベクトルは、S から見ると座標軸といっしょにその向きに回り、右辺の第1項が0で、第3節の $bold(omega) times bold(B)$ に戻ります。
  - #strong[単位]：$bold(omega) times bold(B)$ は、$bold(B)$ の単位を s で割ったもので、左辺と同じです。
  - #strong[確かめ]：$bold(B) = bold(omega)$ とすると、$bold(omega) times bold(omega) = bold(0)$ なので、2つの立場の変わり方は同じです。$bold(omega)$ は S で一定なので、S′ から見ても一定です。
]

#part[回転座標系の運動方程式]

#step(3, [速度と加速度の関係])[
  物体の位置 $bold(r)$ にステップ2を使います。S から見た速度を $bold(v)$、S′ から見た速度を $bold(v)' = (upright(d) bold(r) \/ upright(d) t)_upright(S')$ とすると
  $ bold(v) = bold(v)' + bold(omega) times bold(r) $
  です。この $bold(v)$ に、もう1回ステップ2を使います。S から見た加速度は
  $ bold(a) = ((dif bold(v)) / (dif t))_upright(S) = ((dif bold(v)) / (dif t))_upright(S') + bold(omega) times bold(v) $
  です。右辺の第1項は、$bold(v) = bold(v)' + bold(omega) times bold(r)$ を S′ から見て微分したものです。外積の微分は積の微分と同じ形で（第5巻第4節）、$bold(omega)$ は S′ から見ても一定（式を読むの「確かめ」）なので、$bold(r)$ の変わり方の分だけが残ります。

  S′ から見た加速度 $bold(a)' = (upright(d) bold(v)' \/ upright(d) t)_upright(S')$ を使うと
  $ ((dif bold(v)) / (dif t))_upright(S') = ((dif bold(v)') / (dif t))_upright(S') + bold(omega) times ((dif bold(r)) / (dif t))_upright(S') = bold(a)' + bold(omega) times bold(v)' $
  です。第2項は $bold(omega) times bold(v) = bold(omega) times bold(v)' + bold(omega) times (bold(omega) times bold(r))$ です。足し合わせると
  $ bold(a) = bold(a)' + 2 bold(omega) times bold(v)' + bold(omega) times (bold(omega) times bold(r)) $
  です。
]

#step(4, [2つの慣性力])[
  S は慣性系なので $m bold(a) = bold(F)$ です。ステップ3の $bold(a)$ を入れて、$bold(a)'$ 以外の項を右辺に移すと
  $ m bold(a)' = bold(F) - 2 m bold(omega) times bold(v)' - m bold(omega) times (bold(omega) times bold(r)) $
  です。回転座標系でも、本当の力 $bold(F)$ に2つの見かけの力を加えれば、運動方程式が成り立ちます。

  力 $bold(F)$ は、物体どうしの距離や、触れている相手（床や空気）に対する速度で決まります。距離も、同じ位置にあるものどうしの速度の差（$bold(omega) times bold(r)$ が等しいので、引くと消えます）も S と S′ で同じなので、力も同じです。
]

#definition(title: [定義　遠心力とコリオリ力])[
  回転座標系の運動方程式 $m bold(a)' = bold(F) - 2 m bold(omega) times bold(v)' - m bold(omega) times (bold(omega) times bold(r))$ に現れる慣性力のうち、$-m bold(omega) times (bold(omega) times bold(r))$ を#strong[遠心力]（centrifugal force）、$-2 m bold(omega) times bold(v)'$ を#strong[コリオリ力]（Coriolis force）と呼びます。
]

#step(5, [遠心力は、軸から遠ざかる向き])[
  ベクトル三重積の公式から
  $ bold(omega) times (bold(omega) times bold(r)) = bold(omega) (bold(omega) dot bold(r)) - omega^2 bold(r) $
  です。$bold(r)$ を、$bold(omega)$ に平行な部分と、垂直な部分 $bold(r)_perp$ に分けると、$bold(omega) (bold(omega) dot bold(r))$ は平行な部分の $omega^2$ 倍なので、右辺は $-omega^2 bold(r)_perp$ です。したがって、遠心力は
  $ -m bold(omega) times (bold(omega) times bold(r)) = m omega^2 bold(r)_perp $
  です。回る軸から垂直に遠ざかる向きで（図7.1）、大きさは、軸からの距離を $s$ として $m omega^2 s$ です。

  S′ で止まっている物体は、S から見ると半径 $s$ の等速円運動をしていて、その加速度は中心向きに $s omega^2$ です。

  遠心力は、これに質量 $m$ をかけたものと大きさが同じで、向きがちょうど反対です。
]

#step(6, [コリオリ力は、動く物体を横へ曲げる])[
  コリオリ力 $-2 m bold(omega) times bold(v)'$ は、回転座標系で動いている物体（$bold(v)' != bold(0)$）だけにはたらきます。外積なので、$bold(omega)$ にも $bold(v)'$ にも垂直で、物体の動く向きを横へ曲げます。

  速度に垂直なので、仕事をしません。$bold(omega)$ が鉛直上向き（上から見て反時計回り）のとき、水平に動く物体には、上から見て、動く向きの右向きにはたらきます（図7.1）。

  たとえば $bold(omega) = (0, 0, omega)$、$bold(v)' = (v, 0, 0)$ なら
  $ -2 m bold(omega) times bold(v)' = -2 m (0, omega v, 0) = (0, -2 m omega v, 0) $
  で、$x$ の向きに動く物体に、$-y$ の向き（上から見て右）の力です。大きさは、$bold(v)'$ が $bold(omega)$ に垂直なとき $2 m omega v'$ です。
]

#zu("7.1", fig71, [上から見て反時計回りに回る円板（$bold(omega)$ は紙面の手前向き）の上を、速度 $bold(v)'$（青）で動く物体 P。円板の座標系では、軸から遠ざかる向きの遠心力（赤の破線）と、$bold(v)'$ の右向きのコリオリ力（橙の破線）がはたらいて見える。])

#readeq[
  - #strong[意味]：回転座標系の運動方程式は、本当の力に、遠心力とコリオリ力を加えたものです。遠心力は位置で、コリオリ力は速度で決まります。
  - #strong[符号]：遠心力は、いつも軸から外向きです。コリオリ力は、反時計回りに回る座標系では、動く向きの右向き、時計回りなら左向きです。
  - #strong[単位]：$m omega^2 s$ は $"kg" dot (1\/"s"^2) dot "m" = "N"$、$m omega v'$ は $"kg" dot (1\/"s") dot "m/s" = "N"$ で、どちらも力の単位です。
  - #strong[確かめ]：$bold(omega) = bold(0)$ なら、2つの慣性力は消え、慣性系の運動方程式に戻ります。
]

#example("read-19",title: [回る円板の上のコイン])[
  水平な円板が、角速度 $omega = 2.0$~rad/s で回っていて、中心から $s = 0.30$~m の点に、質量 $m$ のコインが、円板に対して止まっています。

  円板の座標系では、コインは止まっているので $bold(v)' = bold(0)$ で、コリオリ力ははたらきません。水平な力は、外向きの遠心力 $m omega^2 s$ と、円板からの静止摩擦力で、これがつり合います。摩擦力の大きさは
  $ m omega^2 s = m times 2.0^2 times 0.30 = m times 1.2 space "m/s"^2 $
  です。静止摩擦係数を $mu$ とすると、摩擦力は $mu m g$ までしか出せないので、すべらない条件は $mu m g >= m omega^2 s$、つまり $mu >= 1.2 \/ 9.8 approx 0.12$ です。

  慣性系から見ると、コインは半径 0.30 m の等速円運動をしていて、その中心向きの加速度 $omega^2 s$ を、摩擦力が生んでいます。同じ式です。
]

#example("read-20",title: [回る円板の上をすべる物体])[
  なめらかな（摩擦のない）水平な円板が、上から見て反時計回りに角速度 $omega$ で回っています。慣性系 S で、時刻 0 に円板の中心から、$x$ の向きに速さ $u$ で物体をすべらせると、水平な力ははたらかないので、物体は $bold(r) = (u t, 0)$ とまっすぐ進みます。

  円板の座標系 S′（時刻 0 に S と重なり、角 $omega t$ だけ回っている）では、位置は、$bold(r)$ を角 $omega t$ だけ逆に回したもので
  $ bold(r)' = (u t cos omega t, -u t sin omega t) $
  です。物体は、中心から離れながら、上から見て時計回りに、つまり動く向きの右へ曲がっていきます（図7.2）。

  時刻 0 で、運動方程式を確かめます。$bold(r)'$ の成分を微分すると
  $ bold(v)' &= u (cos omega t - omega t sin omega t, space -sin omega t - omega t cos omega t) \
  bold(a)' &= u (-2 omega sin omega t - omega^2 t cos omega t, space -2 omega cos omega t + omega^2 t sin omega t) $
  で、$t = 0$ では $bold(v)' = (u, 0)$、$bold(a)' = (0, -2 omega u)$ です。このとき $bold(r) = bold(0)$ なので遠心力は0で、コリオリ力は、ステップ6の例から $(0, -2 m omega u)$ です。

  力ははたらかないので、$m bold(a)'$ はコリオリ力に等しく、一致します。
]

#zu("7.2", fig72, [なめらかな回る円板（反時計回り）の中心からすべらせた物体の、等しい時間ごとの位置（青）。慣性系から見るとまっすぐ進むが、円板の座標系から見ると、右へ曲がっていく。])

#misread[
  「回る物体には、外へ引っぱる遠心力という本当の力がはたらく」は誤りです。慣性系から見ると、遠心力はありません。

  ひもにつけて回した石は、ひもに中心の向きへ引かれて円を回っています。ひもが切れると、石は外へ（中心から遠ざかる向きに）ではなく、そのときの速度の向き、つまり円の接線の向きにまっすぐ飛んでいきます。

  遠心力は、回る座標系から見るときにだけ加える慣性力です。
]

#stuck[
  #qa(
    [コリオリ力の「2」は、どこから来るのですか。],
    [ステップ3で、$bold(omega) times bold(v)'$ が2回出てきたからです。1回目は、S′ で測った速度 $bold(v)'$ そのものが、座標系といっしょに向きを変えることから（ステップ2を $bold(v)$ に使った分）、2回目は、物体が S′ の中で動くと、座標系といっしょに回る速度 $bold(omega) times bold(r)$ が場所によって違うことから（$bold(omega) times bold(r)$ を S′ で微分した分）来ています。],
  )
]

#summary[回転座標系では、遠心力 $-m bold(omega) times (bold(omega) times bold(r))$ とコリオリ力 $-2 m bold(omega) times bold(v)'$ が加わります。\ 遠心力は軸から外向きで、コリオリ力は動く物体を横へ曲げます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  回転台が、1分間に 45 回転の速さで回っています。中心から 0.10 m の点に、質量 5.0 g の消しゴムが、回転台に対して止まっています（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　回転台の角速度と、回転台の座標系で消しゴムにはたらく遠心力の大きさを求めなさい。],
    [(2)　消しゴムがすべらないために必要な、静止摩擦係数の最小値を求めなさい。],
  )
]

#exercise("s7.2", [7.2])[
  回転座標系の角速度ベクトルを $bold(omega) = (0, 0, omega)$ とします。位置 $bold(r) = (x, y, z)$ にある質量 $m$ の物体にはたらく遠心力を、外積を順に計算して成分で求めなさい。

  また、それが $z$ 軸から遠ざかる向きで、大きさが $m omega^2 sqrt(x^2 + y^2)$ であることを確かめなさい。
]

#exercise("s7.3", [7.3])[
  上から見て反時計回りに $0.50$~rad/s で回るメリーゴーラウンドのなめらかな床の上を、小さな物体が、床に対して $2.0$~m/s ですべっています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　床の座標系で見たコリオリ力による加速度の大きさを求めなさい。],
    [(2)　物体が中心に向かって動いているとき、コリオリ力は、上から見て、物体の動く向きの右と左のどちらにはたらきますか。$bold(omega) = (0, 0, omega)$、中心に向かう速度を $(-v, 0, 0)$ として外積で確かめなさい。],
  )
]

#exercise("s7.4", [7.4])[
  なめらかな水平な円板が上から見て反時計回りに一定の角速度 $omega$ で回ります。時刻0に慣性系 S と円板の座標系 S′ の軸は重なり、どちらの原点も静止した円板の中心です。ここから質量 $m$ の物体を S の $x$ 軸の正の向きへ速さ $u$ ですべらせます。円板は十分大きく、$u = 0.50$~m/s、$omega = 1.0$~rad/s とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻 1.0 s での物体の位置を、慣性系 S と円板の座標系 S′ のそれぞれで求めなさい。],
    [(2)　時刻 1.0 s での、S′ で見た物体の速度 $bold(v)'$ と加速度 $bold(a)'$ を、(1) で使った位置を時刻の関数として微分し、求めなさい。それを使って、S′ の成分で計算した $bold(v)' + bold(omega) times bold(r)'$ の大きさが慣性系で見た速さ $u$ に等しいこと（ステップ3）と、$m bold(a)'$ がコリオリ力と遠心力の和に等しいこと（ステップ4）を確かめなさい。],
  )
]

#deepdive[
  この節では、角速度ベクトルが一定で、原点も動かない回転座標系を扱いました。角速度が時間とともに変わるときは、さらに $-m (upright(d) bold(omega) \/ upright(d) t) times bold(r)$ という慣性力（オイラー力と呼ばれます）が加わり、原点が加速度 $bold(A)$ で動くときは、第6節の慣性力 $-m bold(A)$ も加わります。

  どれも、ステップ2の関係を同じように使えば導けます。回転座標系は、第12巻第9節「回転座標系のラグランジアン」でラグランジアンから見直し、第13巻第8節「オイラーの運動方程式」では、角速度が時間とともに変わる、回る物体に固定した座標系として使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([回転座標系から見たベクトルの変わり方と、慣性系から見た変わり方の関係を導ける], [ステップ1・2、回転座標系の定義、式を読む（ステップ2のあと）、確認問題7.4]),
  ([回転座標系の運動方程式を導き、遠心力とコリオリ力の向きと大きさを読み取れる], [ステップ3〜6、遠心力とコリオリ力の定義、図7.1、式を読む（図7.1のあと）、手が止まりやすいところ、確認問題7.2〜7.4]),
  ([回る円板の上の物体の運動を、遠心力とコリオリ力で説明できる], [#study-ref("read-19")[解説例「回る円板の上のコイン」]、#study-ref("read-20")[解説例「回る円板の上をすべる物体」]、図7.2、よくある誤解、確認問題7.1・7.4]),
)

#nextsec([第8節　地球の上の運動])[
  自転する地球の上も、回転座標系です。次の節では、地球の自転による遠心力とコリオリ力が、重力の向き、落ちる物体、そしてゆっくり向きを変える振り子に、どう現れるかを調べます。
]
]
