#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1(a)：紙面の裏から表へ向かう一様な磁場（⊙）の中の正の電荷の円運動。時計回り。
// 3つの点で速度（赤）と力（緑、中心向き）。
#let fig21a = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  for i in range(-2, 3) {
    for j in range(-2, 3) {
      // 力の矢じりと v の文字に重なる2つの印は描かない
      if (i, j) in ((0, 1), (1, 2)) { continue }
      let p = (i * 0.55, j * 0.55)
      circle(p, radius: 0.05, stroke: (paint: c.sub, thickness: 0.4pt))
      circle(p, radius: 0.012, fill: c.sub, stroke: none)
    }
  }
  let Rr = 0.85
  circle((0, 0), radius: Rr, stroke: (paint: c.orange, thickness: 0.9pt))
  for a in (90deg, -30deg, 210deg) {
    let p = (Rr * calc.cos(a), Rr * calc.sin(a))
    // 時計回りの接線（a − 90°の向き）
    let tv = (calc.cos(a - 90deg), calc.sin(a - 90deg))
    arr(p, (p.at(0) + 0.5 * tv.at(0), p.at(1) + 0.5 * tv.at(1)), color: c.red, w: 0.9pt)
    arr(p, (p.at(0) - 0.4 * calc.cos(a), p.at(1) - 0.4 * calc.sin(a)), color: c.green, w: 0.9pt)
    circle(p, radius: 0.06, fill: c.red, stroke: none)
  }
  content((0.52, Rr + 0.1), anchor: "south-west", box(fill: white, inset: 1pt, lab(fill: c.red)[$bold(v)$]))
  content((0, Rr - 0.45), anchor: "north", box(fill: white, inset: 1pt, lab(fill: c.green)[$q bold(v) times bold(B)$]))
  content((1.2, -1.25), anchor: "north-east", lab(fill: c.sub)[$bold(B)$（裏から表へ）])
})
// 図2.1(b)：磁場の向きの速度の成分があるときの、らせん運動（斜めから見た図）。
#let fig21b = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let rr = 0.45
  let pitch = 0.42
  let proj(t) = {
    // 軸は上向き。円は横に rr、奥行きを 0.35 倍に縮めて描く
    (rr * calc.cos(t), 0.35 * rr * calc.sin(t) + pitch * t / (2 * calc.pi) - 1.0)
  }
  let n = 160
  let tmax = 5 * calc.pi
  let pts = range(n + 1).map(i => proj(tmax * i / n))
  line(..pts, stroke: (paint: c.orange, thickness: 0.9pt))
  arr((0, -1.35), (0, 1.35), color: c.sub, w: 0.8pt)
  content((0.06, 1.3), anchor: "west", lab(fill: c.sub)[$bold(B)$])
  let pk = proj(tmax * 0.62)
  circle(pk, radius: 0.05, fill: c.red, stroke: none)
  line((0.75, -0.62), (0.75, -0.62 + pitch), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.8, -0.62 + pitch / 2), anchor: "west", lab(size: 8pt)[1周で進む距離])
})

#opener(no: 2, title: [ローレンツ力], subtitle: [動く電荷が受ける、速度に垂直な力から、磁場を決める])

#goals(time: [70〜90分],
  [#strong[ローレンツ力]の式で磁場 $bold(B)$ を定義し、単位 T（テスラ）の意味を説明できる],
  [磁場からの力が、粒子に仕事をしないことを示せる],
  [一様な磁場の中の荷電粒子の#strong[サイクロトロン運動]を運動方程式から導き、半径と角振動数を求められる],
)

#prereq[第4巻第3・4・11節（外積、等速円運動、仕事率）、第3巻第1節（初期条件で運動が1つに決まる）、第17巻第2・7節（電場、電子ボルト）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

導線に電流を流すと、近くの方位磁針の向きが変わります。電流を流した2本の導線は、引き合ったり反発したりします。

磁石のそばを通る電子の流れは、曲げられます。どれも、電荷が動くと、クーロン力とは別の力がはたらくことを示しています。

この節では、電場を「止まった試験電荷が受ける力」で定義したのと同じように、#strong[磁場]を「動く試験電荷が受ける力」で決めます。

そのうえで、一様な磁場の中の運動を調べます。オーロラや、粒子加速器の中で粒子が円を描くのも、この運動です。

#recall(src: [第3巻第1節、第4巻第3・4・11節、第17巻第2・7節])[
  - 外積（第4巻第3節）：$bold(a) times bold(b)$ は、$bold(a)$ と $bold(b)$ の両方に垂直で、$bold(a)$ から $bold(b)$ へ右ねじを回したときに進む向きを向き、大きさが $a b sin theta$（$theta$ は2つのなす角）のベクトルです。成分では $(a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x)$ です。$bold(a) times bold(a) = bold(0)$、$bold(b) times bold(a) = -bold(a) times bold(b)$ です。
  - 等速円運動（第4巻第4節）：半径 $r$ の円の上を速さ $v$ で回るとき、加速度は円の中心を向き、大きさは $v^2 \/ r = r omega^2$（$omega = v \/ r$ は角速度）です。
  - 仕事率（第4巻第11節）：運動エネルギーの増える速さは、仕事率 $bold(F) dot bold(v)$ です。
  - 初期条件（第3巻第1節）：力が位置や速度でなめらかに決まるなら、はじめの位置と速度で、運動はただ1つに決まります。
  - 電場（第17巻第2・7節）：点 $bold(r)$ の電荷 $q$ は力 $q bold(E)(bold(r))$ を受けます。$q$ がポテンシャルの差 $V$ を下ると、電場は $q V$ の仕事をします（1 eV $= 1.6 times 10^(-19)$~J）。
]

#part[磁場の定義]

#step(1, [動く電荷が受ける力])[
  電流の近くや磁石の近くで、試験電荷 $q$ をいろいろな速度 $bold(v)$ で動かして、受ける力を調べると、電場からの力 $q bold(E)$ のほかに、次の性質をもつ力が見つかります。
  - 大きさは $q$ に比例し、$q$ の符号を変えると向きが逆になります。
  - 力は、いつも速度 $bold(v)$ に垂直です。
  - それぞれの点に、力が0になる速度の向きがあり、力はその向きにも垂直です。その向きと速度のなす角を $theta$ とすると、力の大きさは $v sin theta$ に比例します。

  この3つは、各点に1つのベクトル $bold(B)$ を決めて、力を $q bold(v) times bold(B)$ と書けば、まとめて表せます。外積は $bold(v)$ にも $bold(B)$ にも垂直で、$bold(v)$ が $bold(B)$ と平行なら0、大きさは $v B sin theta$ だからです。
]

#definition(title: [定義　ローレンツ力と磁場])[
  電場 $bold(E)$ と磁場 $bold(B)$ のある点を、速度 $bold(v)$ で通る電荷 $q$ は、力
  $ bold(F) = q (bold(E) + bold(v) times bold(B)) $
  を受けます。この力を#strong[ローレンツ力]（Lorentz force）と呼び、この式で決まるベクトル場 $bold(B)$ を#strong[磁場]（magnetic field）と呼びます。

  単位は T（テスラ）で、$1 "T" = 1 "N/(C" dot "m/s)" = 1 "N/(A" dot "m)"$ です。
]

$bold(B)$ を「磁束密度」と呼ぶ本もありますが、このシリーズでは磁場と呼びます。地球の表面の磁場は $5 times 10^(-5)$~T ほど、病院の MRI の装置の中の磁場は 1.5〜3 T ほどです。

#readeq[
  - #strong[意味]：電場からの力は電荷の速度によりませんが、磁場からの力は速度に比例し、速度に垂直です。止まった電荷は、磁場から力を受けません。
  - #strong[符号]：負の電荷は、同じ速度でも、正の電荷と逆向きの力を受けます。
  - #strong[単位]：$q v B$ は $"C" times "m/s" times "T" = "C" times "m/s" times "N/(C" dot "m/s)" = "N"$ です。
  - #strong[確かめ]：$bold(B) = B bold(e)_z$、$bold(v) = v bold(e)_x$ なら、$bold(v) times bold(B) = v B (bold(e)_x times bold(e)_z) = -v B bold(e)_y$ で、正の電荷は $-y$ の向きに押されます。
]

#step(2, [磁場からの力は、仕事をしない])[
  磁場からの力 $q bold(v) times bold(B)$ が、動いている粒子にする仕事率は
  $ (q bold(v) times bold(B)) dot bold(v) = 0 $
  です。$bold(v) times bold(B)$ は $bold(v)$ に垂直だからです。磁場だけの中では、粒子の運動エネルギーは変わらず、速さは一定です。磁場は、粒子の進む向きだけを変えます。
]

#part[一様な磁場の中の運動]

#step(3, [運動方程式を成分で書く])[
  一様な磁場 $bold(B) = B bold(e)_z$（$B > 0$）の中で、質量 $m$、電荷 $q$（$q > 0$）の粒子が、$x y$ 平面の中を動き始めるとします。

  $bold(v) times bold(B) = (v_y B, thin -v_x B, thin 0)$ なので、運動方程式は
  $ m (dif v_x) / (dif t) = q B v_y, quad m (dif v_y) / (dif t) = -q B v_x, quad m (dif v_z) / (dif t) = 0 $
  です。$v_z$ ははじめの0のままで、粒子は $x y$ 平面の中を動きます。$omega = q B \/ m$ とおくと、$dot(v)_x = omega v_y$、$dot(v)_y = -omega v_x$ です（点は時刻での微分です）。
]

#step(4, [解は円運動])[
  1つ目の式を $t$ でもう1回微分し、2つ目の式を使うと $upright(d)^2 v_x \/ upright(d) t^2 = -omega^2 v_x$ です。ばねの運動方程式（第3巻第1節）と同じ形なので、解は $cos omega t$ と $sin omega t$ で書けます。

  はじめ（$t = 0$）に原点にいて、速度が $(v_0, 0, 0)$ だとします。
  $ v_x = v_0 cos omega t, quad v_y = -v_0 sin omega t $
  とすると、$dot(v)_x = -omega v_0 sin omega t = omega v_y$、$dot(v)_y = -omega v_0 cos omega t = -omega v_x$ で、運動方程式を満たし、$t = 0$ の速度も合っています。積分して位置は
  $ x = v_0 / omega sin omega t, quad y = v_0 / omega (cos omega t - 1) $
  です。$sin^2 omega t + cos^2 omega t = 1$ を使って時刻を消すと
  $ x^2 + (y + v_0 / omega)^2 = (v_0 / omega)^2 $
  なので、点 $(0, -v_0 \/ omega)$ を中心とする半径 $v_0 \/ omega$ の円です。初期条件で運動はただ1つに決まるので、粒子はこの円の上を、$z$ 軸の正の側から見て時計回りに回ります（図2.1(a)）。
]

#definition(title: [定義　サイクロトロン運動])[
  一様な磁場 $B$ の中で、質量 $m$、電荷 $q$ の粒子が、磁場に垂直な面の中で描く等速円運動を、#strong[サイクロトロン運動]（cyclotron motion）と呼びます。

  速さを $v$ とすると、半径と角振動数（等速円運動の角速度 $v \/ r$ と同じ）は
  $ r = (m v) / (abs(q) B), quad omega = (abs(q) B) / m $
  です。
]

#readeq[
  - #strong[意味]：角振動数 $omega$ は、粒子の速さによりません。速い粒子は大きな円を、遅い粒子は小さな円を、同じ時間で1周します。
  - #strong[符号]：正の電荷は、磁場が手前を向くように見て時計回り、負の電荷は反時計回りです。
  - #strong[単位]：$"N" = "kg" dot "m/s"^2$、$"A" = "C/s"$ から $"T" = "kg/(C" dot "s)"$ なので、$q B \/ m$ の単位は $1"/s"$ です。
  - #strong[確かめ]：等速円運動の加速度 $v^2 \/ r$ に質量をかけると $m v^2 \/ r = q v B$ で、磁場からの力の大きさ $q v B$ と一致します。
]

#zu("2.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
    fig21a, fig21b,
    [(a) 磁場に垂直な面の中の円運動], [(b) 磁場の向きの速度もあるとき],
  )
}, [(a) 紙面の裏から表へ向かう一様な磁場の中の、正の電荷。速度（赤）に垂直な力（緑）がいつも円の中心を向き、時計回りの等速円運動になる。(b) 磁場の向きの速度の成分は変わらないので、円運動にまっすぐな運動が重なり、らせんを描く。])

#step(5, [磁場の向きの速度があるとき])[
  はじめの速度に、磁場の向き（$z$ の向き）の成分 $v_parallel$ もあると、ステップ3の $z$ 成分の式から、$v_z = v_parallel$ のまま変わりません。

  $x y$ 平面に映した運動は、ステップ4と同じ円運動で、半径は磁場に垂直な速度の成分で決まります。

  合わせると、粒子は磁場を軸とするらせんを描き、1周の時間 $2 pi \/ omega$ に、軸の向きに $v_parallel times 2 pi \/ omega$ だけ進みます（図2.1(b)）。
]

#example("read-3",title: [地球の磁場の中の電子])[
  大きさ $5.0 times 10^(-5)$~T の磁場に垂直に、電子（質量 $9.1 times 10^(-31)$~kg、電荷の大きさ $1.6 times 10^(-19)$~C）が速さ $1.0 times 10^6$~m/s で入ると、円の半径と角振動数は
  $ r = (m v) / (e B) = (9.1 times 10^(-31) times 1.0 times 10^6) / (1.6 times 10^(-19) times 5.0 times 10^(-5)) approx 0.11 "m", quad omega = (e B) / m approx 8.8 times 10^6 "rad/s" $
  です。地球のまわりの宇宙空間にある電子や陽子は、地球の磁場の向きを軸とするらせんを描きながら、磁場にそって運ばれます。

  極の近くの空で光るオーロラは、こうして運ばれた粒子が大気にぶつかって起こります。
]

#example("read-4",title: [速度選別器])[
  電場 $bold(E) = E bold(e)_y$ と磁場 $bold(B) = B bold(e)_z$ を、どちらも一様にかけた領域に、正の電荷が $x$ の向きに速さ $v$ で入ります。

  ローレンツ力の $y$ 成分は $q E - q v B$ なので、$v = E \/ B$ の粒子だけは力を受けずにまっすぐ進みます。速すぎる粒子は $-y$ の側へ、遅すぎる粒子は $+y$ の側へ曲がるので、出口の小さな穴を通るのは、速さがほぼ $E \/ B$ の粒子だけです。
]

#misread[
  「磁場の中では、粒子は磁場から力を受けて速くなる」は誤りです。磁場からの力は速度に垂直なので、仕事をせず、速さは変わりません。

  変わるのは、進む向きだけです（向きが変わるので、加速度は0ではありません）。粒子加速器で粒子を速くするのは電場で、磁場は粒子の通り道を曲げる役をします。
]

#stuck[
  #qa(
    [$bold(v) times bold(B)$ の向きは、どう考えればよいですか。],
    [右手の親指以外の4本の指を $bold(v)$ の向きに向け、$bold(B)$ の向きへ曲げたとき、親指の向きが $bold(v) times bold(B)$ です。迷ったら、ステップ3のように成分で計算するのが確実です。負の電荷では、力はその逆向きになります。],
  )
]

#summary[ローレンツ力 $q (bold(E) + bold(v) times bold(B))$ で磁場を決めます。磁場からの力は仕事をしません。\ 一様な磁場では、角振動数 $abs(q) B \/ m$ のサイクロトロン運動をします。]

#exercise("E2-0", [直進できる速度は1つか],kind:[例題])[
一様で時間によらない場 $bold(E)=E bold(e)_y$、$bold(B)=B bold(e)_z$（$E,B>0$）の中で、電荷 $q != 0$ の粒子が力を受けずに動きます。光速による制限とほかの力を無視して、許される速度 $(v_x,v_y,v_z)$ をすべて求めてください。速さもただ1つに決まりますか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  運動エネルギー 1.0 MeV（$1.6 times 10^(-13)$~J）の陽子が、大きさ 1.0 T の一様な磁場に垂直に入ります。

  陽子の質量は $1.67 times 10^(-27)$~kg、電荷は $1.6 times 10^(-19)$~C です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　陽子の速さと、円の半径を求めなさい。],
    [(2)　1周にかかる時間を求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  電荷 $e>0$ のイオンを、静止した状態からポテンシャルが $V>0$ だけ下がる向きに加速し、大きさ $B>0$ の一様な磁場に垂直に入れます。磁場の中には電場はありません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　質量 $m$ のイオンの円の半径を、$m$、$e$、$V$、$B$ で表しなさい。],
    [(2)　$V = 1.0 times 10^3$~V、$B = 0.50$~T で、質量 $12 "u"$ と $14 "u"$（$1 "u" = 1.66 times 10^(-27)$~kg）の炭素のイオンの半径を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  一様な磁場 $B bold(e)_z$（$B > 0$）の中で、電子（質量 $m_upright(e)$、電荷 $-e$）が、磁場と $60 degree$ の角をなす向きに、速さ $v$ で動き始めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　らせんの半径と、1周するあいだに $z$ の向きに進む距離を求めなさい。],
    [(2)　$z$ 軸の正の側から見て、電子は時計回りと反時計回りのどちらに回りますか。],
    [(3)　らせんを描くあいだ、電子の速さが $v$ のまま変わらない理由を説明しなさい。],
  )
]

#exercise("s2.4", [2.4])[
  電場のない点で、正の電荷 $q$ を $x$ の向きに速さ $v$ で通すと $-y$ の向きに大きさ $F$ の力を受け、$z$ の向きに通すと力を受けませんでした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この点の磁場の向きと大きさを求めなさい。],
    [(2)　$q = 1$~C、$v = 1$~m/s、$F = 1$~N のときの磁場の大きさから、1 T がどんな磁場かを説明しなさい。],
  )
]

#deepdive[
  粒子の速さが光の速さに近づくと、運動方程式は特殊相対論の形に変わり、サイクロトロン運動の角振動数は、速さとともに小さくなります（第30巻第5節「相対論的な運動方程式」）。

  また、ローレンツ力の電場の部分と磁場の部分は、見る人の速度によって混ざり合います。電場と磁場が1つのものの2つの面であることは、第31巻第5節「電場と磁場の変換」で学びます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ローレンツ力の式で磁場を定義し、単位 T の意味を説明できる], [ステップ1、定義、式を読む、手が止まりやすいところ、確認問題2.4]),
  ([磁場からの力が仕事をしないことを示せる], [ステップ2、よくある誤解、確認問題2.3]),
  ([サイクロトロン運動を運動方程式から導き、半径と角振動数を求められる], [ステップ3〜5、定義、図2.1、#study-ref("read-3")[解説例「地球の磁場の中の電子」]、確認問題2.1〜2.3]),
)

#nextsec([第3節　電流にはたらく力])[
  導線の中の電流は、動く電荷の集まりです。次の節では、1つ1つの電荷が受けるローレンツ力を足し合わせて、磁場の中の導線にはたらく力とトルクを求めます。
]
]
