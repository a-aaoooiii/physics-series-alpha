#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：小さな直方体の流体の粒子の、x の向きの圧力の力。左の面は p で右向きに、右の面は p + (∂p/∂x)dx で左向きに押される。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.0
  let hh = 1.2
  rect((0, 0), (w, hh), stroke: (paint: c.ink, thickness: 0.9pt), fill: rgb("#eef3fa"))
  let ar(p, q, col) = line(p, q, stroke: (paint: col, thickness: 1.1pt), mark: (end: "stealth", fill: col, scale: 0.5))
  for y in (0.3, 0.6, 0.9) {
    ar((-0.75, y), (-0.05, y), c.blue)
    ar((w + 0.95, y), (w + 0.05, y), c.red)
  }
  content((-0.8, hh + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$p$])
  content((w + 0.05, hh + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.red)[$p + (partial p slash partial x) dif x$])
  line((0, -0.3), (w, -0.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((w / 2, -0.38), anchor: "north", lab(size: 8pt, fill: c.sub)[$dif x$])
  content((w / 2, hh / 2), anchor: "center", lab(size: 8pt, fill: c.ink)[体積$dif x dif S$])
})

// 図3.2：一定の角速度 Ω で回る容器の水。水面は z = Ω² r² / (2g) の放物面（断面は放物線）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.4
  let H0 = 0.9
  let k = 0.55
  let z(r) = H0 + k * r * r
  // 容器
  line((-R, 2.4), (-R, 0), (R, 0), (R, 2.4), stroke: (paint: c.ink, thickness: 1pt))
  // 水
  let pts = range(0, 41).map(i => { let r = -R + 2 * R * i / 40; (r, z(r)) })
  line((-R, 0), ..pts, (R, 0), close: true, fill: rgb("#dbe8f6"), stroke: none)
  line(..pts, stroke: (paint: c.blue, thickness: 1.1pt))
  // 軸と回転
  line((0, -0.25), (0, 2.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arc((0, 2.62), start: -20deg, stop: 200deg, radius: (0.45, 0.12), anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((0.53, 2.62), anchor: "west", lab(size: 8pt, fill: c.red)[$Omega$])
  // 高さの差
  line((R + 0.15, z(0)), (R + 0.55, z(0)), stroke: (paint: c.sub, thickness: 0.5pt))
  line((R + 0.15, z(R)), (R + 0.55, z(R)), stroke: (paint: c.sub, thickness: 0.5pt))
  line((R + 0.4, z(0)), (R + 0.4, z(R)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((R + 0.5, (z(0) + z(R)) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega^2 R^2 slash (2 g)$])
  line((0, z(0)), (R + 0.15, z(0)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[軸])
})

#opener(no: 3, title: [完全流体の運動方程式], subtitle: [圧力の差と重力が、流体の粒子の加速度を決める])

#goals(time: [70〜90分],
  [粘りけのない流体の粒子の運動方程式（#strong[流体のオイラー方程式]）を、応力テンソルと物質微分から導ける],
  [オイラー方程式と連続の式で、未知の量と式の数がそろうことと、壁での速度の条件を説明できる],
  [回る容器や加速する容器の水面の形、よどみ点の流れの圧力を、オイラー方程式から求められる],
)

#prereq[#box[第1節]（物質微分、流体の連続の式）、#box[第2節]（応力テンソル、体積あたりの力、静水圧の式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]で流体の粒子の加速度を、#box[第2節]で粒子にはたらく体積あたりの力を求めました。この2~つを結べば、流体の粒子の運動方程式ができます。

この節では、まず粘りけ（粘性）を無視した「完全流体」で運動方程式を作ります。水や空気の多くの流れは、壁から離れたところでは、この式でよく説明できます。

#recall(src: [#box[第1節]、#box[第2節]])[
  - 物質微分と連続の式（#box[第1節]）：流体の粒子の加速度は$upright(D) bold(v) slash upright(D) t = partial bold(v) slash partial t + (bold(v) dot nabla) bold(v)$です。質量の保存は$partial rho slash partial t + nabla dot (rho bold(v)) = 0$で、縮まない流れでは$nabla dot bold(v) = 0$です。
  - 体積あたりの力（#box[第2節]）：面の力は、単位体積あたり$f_i = sum_j partial sigma_(i j) slash partial x_j$の力と同じはたらきをします。$sigma_(i j) = -p delta_(i j)$なら$bold(f) = -nabla p$で、重力の中で静止した流体では$-nabla p + rho bold(g) = bold(0)$です。
]

#part[オイラー方程式]

#step(1, [完全流体])[
  静止した流体にはせん断応力がありません（#box[第2節]）。動いている流体では、速さのちがう層どうしがこすれ合って、せん断応力（粘性の応力）が生じます。

  けれども、粘りけの小さい水や空気が、壁から離れたところを流れるときは、その効果は小さいことが多いのです（どれだけ小さいかは#box[第8節]のレイノルズ数で決まります）。

  そこで、動いているときもせん断応力がなく、応力テンソルが静止しているときと同じ$sigma_(i j) = -p delta_(i j)$の形の流体を考えます。

  これを完全流体（理想流体）と呼びます。完全流体の面の力は、どの面にも垂直な圧力だけです。
]

#step(2, [流体の粒子の運動方程式])[
  体積$dif V$の流体の粒子の質量は$rho dif V$、加速度は$upright(D) bold(v) slash upright(D) t$です。はたらく力は、圧力の力$-nabla p dif V$と重力$rho bold(g) dif V$なので、ニュートンの運動方程式は
  $ rho dif V (upright(D) bold(v)) / (upright(D) t) = -nabla p dif V + rho bold(g) dif V $
  です。$dif V$でわると、次の式が得られます。$x$#sym.wj;成分で見ると、左右の面（面積$dif S$）の圧力$p$と$p + (partial p slash partial x) dif x$の差が、粒子を$x$の向きに$-(partial p slash partial x) dif x dif S$の力で押しています（図3.1）。
]

#definition(title: [定義　流体のオイラー方程式])[
  完全流体の粒子の運動方程式
  $ rho ((partial bold(v)) / (partial t) + (bold(v) dot nabla) bold(v)) = -nabla p + rho bold(g) $
  を、#strong[流体のオイラー方程式]（Euler equation）と呼びます。
]

#zu("3.1", fig31, [流体の粒子にはたらく$x$の向きの圧力の力。左右の面（面積$dif S$）の圧力の差が、正味の力$-(partial p slash partial x) dif x dif S$になる。])

#readeq[
  - #strong[意味]：単位体積あたりの「質量$times$加速度$=$力」です。流体の粒子は、圧力の高いほうから低いほうへ押されて加速します。
  - #strong[符号]：$-nabla p$は、圧力が下がる向きを向きます。圧力の大きさそのものではなく、場所による差が力を生みます。
  - #strong[単位]：どの項も、単位体積あたりの力#box[N/m³]（$"kg/(m²·s²)"$）です。
  - #strong[確かめ]：$bold(v) = bold(0)$なら$-nabla p + rho bold(g) = bold(0)$で、#box[第2節]の静水圧の式に戻ります。
]

#step(3, [式の数と、壁での条件])[
  未知の量は、速度の3~つの成分と、圧力と密度の5~つです。式は、オイラー方程式が3~つ、連続の式が1~つで、もう1~つ、密度と圧力の関係が要ります。

  密度$rho$がどこでも同じで一定なら、未知の量は$bold(v)$と$p$の4~つ、式は
  $ rho (upright(D) bold(v)) / (upright(D) t) = -nabla p + rho bold(g), quad nabla dot bold(v) = 0 $
  の4~つでそろいます。気体では、温度が変わらないときの$p prop rho$や、熱の出入りのないときの$p prop rho^gamma$（$gamma$は比熱比）のような関係を使います。

  流体が動かない壁に接するところでは、流体は壁をつきぬけないので、壁の法線の向きの速度は0です（$bold(v) dot hat(bold(n)) = 0$）。

  完全流体では、壁に沿った向きの速度は0でなくてかまいません。本当の流体では、壁に沿った速度も0になり、その差が、壁の近くの薄い層（#box[第9節]の境界層）を生みます。
]

#part[オイラー方程式を解く]

#step(4, [回る容器の水])[
  円筒の容器に水を入れ、鉛直の軸のまわりに一定の角速度$Omega$で回し続けると、水全体が剛体のように回ります。

  軸からの距離を$r$とすると、水の粒子は半径$r$の等速円運動をし、加速度は軸に向かって$Omega^2 r$です（$(bold(v) dot nabla) bold(v)$を計算しても同じです。確認問題3.1）。オイラー方程式の、軸から外向きの成分と鉛直の成分は
  $ -rho Omega^2 r = -(partial p) / (partial r), quad 0 = -(partial p) / (partial z) - rho g $
  です。積分すると$p = p_0 + rho Omega^2 r^2 slash 2 - rho g z$です。水面は気圧$p_0$の等圧面なので、水面の高さは
  $ z = (Omega^2 r^2) / (2 g) $
  （軸のところの水面を$z = 0$とする）で、放物線を軸のまわりに回した放物面になります（図3.2）。
]

#v(12pt)
#example("read-3",split:false,title: [回る容器の水面のくぼみ])[
  半径$R = 0.10$~mの容器を、1~秒に1.6~回（$Omega = 2 pi times 1.6 space "s"^(-1) med approx 10$~#box[rad/s]）回します。ふちと中心の水面の高さの差は
  $ (Omega^2 R^2) / (2 g) = (10^2 times 0.10^2) / (2 times 9.81) "m" med approx 0.051 "m" $
  で、約5~cmです。高さの差は$Omega^2$に比例するので、回す速さを2~倍にすると4~倍になります。
]

#v(16pt)
#zu("3.2", fig32, [一定の角速度で回る容器の水。中心へ向かう加速度を、外ほど高い圧力が生む。水面は放物面になる。])

#stuck[
  #qa(
    [粘りけを無視してよいのは、どんなときですか。],
    [粘性の力が、慣性の項$rho (bold(v) dot nabla) bold(v)$にくらべて小さいときです。その比は#box[第8節]のレイノルズ数で決まり、水や空気のふつうの流れでは、壁のすぐ近くを除いて、粘性を無視できることが多いのです。また、ステップ4の回る容器の水のように、全体が剛体のように動いて層どうしのずれがないときは、粘性の応力そのものが0なので、本当の水でもオイラー方程式がそのまま成り立ちます。],
  )
  #qa(
    [壁に沿った速度が0でなくてよいのは、おかしくありませんか。],
    [本当の流体では、壁に接した流体は壁とともに動き（#box[第7節]）、壁に沿った速度も0です。完全流体は、その変化が起こる薄い層の外側だけを表す近似で、層の中は#box[第9節]の境界層として、粘性を入れて調べます。],
  )
]

#misread[
  「流体は、圧力の大きいところで強く押されて加速する」は誤りです。一様な圧力は、粒子のどの面も同じ強さで押すので、正味の力は0です。

  粒子を加速させるのは、圧力の場所による差（勾配）$-nabla p$です。深い水の中でも、静止していられるのは、この勾配が重力とつり合っているからです。
]

#summary[完全流体の粒子の運動方程式は$rho upright(D) bold(v) slash upright(D) t = -nabla p + rho bold(g)$（オイラー方程式）です。\ 密度が一定なら、これと$nabla dot bold(v) = 0$の4~つの式で、速度と圧力が決まります。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  剛体のように回る流れ$bold(v) = (-Omega y, Omega x, 0)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$nabla dot bold(v) = 0$を確かめ、$(bold(v) dot nabla) bold(v) = -Omega^2 (x, y, 0)$を示しなさい。],
    [(2)　オイラー方程式（重力は$-z$の向き）から、圧力が$p = p_0 + rho Omega^2 (x^2 + y^2) slash 2 - rho g z$となることを確かめなさい（$p_0$は原点の圧力）。],
    [(3)　半径0.15~mの容器に、深さ0.20~mまで水を入れて$Omega = 6.0$~#box[rad/s]で回します。水の体積が変わらないことから、中心の水面が回す前より何cm下がるかを求めなさい（$g = 9.81 "m/s²"$）。],
  )
]

#exercise("s3.2", [3.2])[
  水を入れたタンクを積んだ車が、水平に一定の加速度$a$で走っています。水は容器とともに一定の加速度で動いているとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　オイラー方程式の水平と鉛直の成分から、圧力の勾配を求めなさい。],
    [(2)　水面が水平から傾く角$theta$が$tan theta = a slash g$となることを示しなさい。],
    [(3)　$a = 2.0 "m/s²"$のときの$theta$と、長さ4.0~mのタンクの前と後ろの水面の高さの差を求めなさい（$g = 9.81 "m/s²"$）。],
  )
]

#exercise("s3.3", [3.3])[
  #box[第1節]のよどみ点の流れ$bold(v) = (-k x, k y, 0)$を、密度$rho$の縮まない完全流体の定常な流れとして調べます（重力は考えません）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　オイラー方程式から$nabla p$を求め、$p = p_0 - rho k^2 (x^2 + y^2) slash 2$となることを示しなさい（$p_0$は原点の圧力）。],
    [(2)　圧力がいちばん高いのはどこですか。流れの速さとくらべて説明しなさい。],
    [(3)　$rho = 1.0 times 10^3 "kg/m³"$、$k = 2.0 space "s"^(-1)$のとき、原点から0.50~mの点の圧力は、原点より何Pa低いですか。],
  )
]

#exercise("s3.4", [3.4])[
  オイラー方程式の導き方と、式の数、壁での条件を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　体積あたりの力の$x$#sym.wj;成分$sum_j partial sigma_(x j) slash partial x_j$を、$sigma_(i j) = -p delta_(i j)$のときに3~つの項に分けて書き、#h(1.2pt)$-partial p slash partial x$になることを示しなさい。これと物質微分から、オイラー方程式の$x$#sym.wj;成分を速度の成分で書きなさい。],
    [(2)　海の水のように、密度のちがう粒子が混ざらずに流れる縮まない流れでは、$rho$も未知の量です。オイラー方程式と$nabla dot bold(v) = 0$のほかに、どんな式を使えば、未知の量と式の数がそろいますか。],
    [(3)　確認問題3.3の流れで、$x$#sym.wj;軸に沿って平らな壁（$y = 0$）を置きます。この流れが壁での条件を満たすことを確かめなさい。壁に沿った速さは0ですか。],
  )
]

#deepdive[
  オイラー方程式は、1750~年代にオイラーが書き下しました。完全流体の式は、物体のまわりの流れの形や、音の伝わり方（#box[第12節]）をよく説明します。

  けれども、一様な流れの中に置いた物体の抵抗を、完全流体の渦のない定常な流れとして計算すると、物体の形によらず0になってしまいます（ダランベールのパラドックス。#box[第6節]）。

  実際の物体が抵抗を受けるのは、壁のすぐ近くでは粘性を無視できず、流れが物体の後ろではがれて渦を作るからで、それを扱うのが#box[第7〜10節]です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([流体のオイラー方程式を、応力テンソルと物質微分から導ける], [ステップ1・2、定義（流体のオイラー方程式）、図3.1、式を読む、確認問題3.4（1）]),
  ([未知の量と式の数がそろうことと、壁での速度の条件を説明できる], [ステップ3、手が止まりやすいところ、確認問題3.4（2）（3）]),
  ([回る容器や加速する容器の水面、よどみ点の流れの圧力を求められる], [ステップ4、#study-ref("read-3")[解説例「回る容器の水面のくぼみ」]、図3.2、確認問題3.1〜3.3]),
)

#nextsec([第4節　ベルヌーイの定理])[
  オイラー方程式を流線に沿って積分すると、圧力・速さ・高さの間の簡単な関係が得られます。流れの速いところほど圧力が低いことを、エネルギーの保存として読みます。
]
]
