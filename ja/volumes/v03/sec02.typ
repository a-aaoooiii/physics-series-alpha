#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// #study-ref("fig-A")[解答図A]：冷めていくコーヒーの温度。室温との差が、同じ時間ごとに半分になる
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.13, 0.045)
  xy-axes(x0: 0, x1: 42, y0: 0, y1: 88, sx: sx, sy: sy, xt: (10, 20, 30, 40), yt: (20, 35, 50, 80), xl: [$t$（分）], yl: [$T$（℃）])
  line((0, 20 * sy), (42 * sx, 20 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  fplot(tt => 20 + 60 * calc.pow(0.5, tt / 10), 0, 42, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt))
  for (tt, TT) in ((0, 80), (10, 50), (20, 35)) {
    circle((tt * sx, TT * sy), radius: 0.06, fill: c.red, stroke: none)
    line((tt * sx, 20 * sy), (tt * sx, TT * sy), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  }
  content((42 * sx, 20 * sy - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[室温 $T_s$])
  content((0.8 * sx, 46 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[差 60])
  content((11 * sx, 36 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[差 30])
  content((21 * sx, 28 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[差 15])
})

// 図2.1：水槽の底の小さな穴から水が流れ出る（左）と、水の深さの変わり方（右）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 水槽
  let (W, H, h) = (2.2, 2.6, 1.8)
  rect((0, 0), (W, h), fill: c.blue-l, stroke: none)
  line((0, H), (0, 0), (W, 0), (W, H), stroke: (paint: c.ink, thickness: 1.0pt))
  line((0, h), (W, h), stroke: (paint: c.blue, thickness: 0.9pt))
  // 穴と流れ（穴は底にある）
  rect((W - 0.62, -0.03), (W - 0.48, 0.03), fill: white, stroke: none)
  line((W - 0.55, 0), (W - 0.55, -0.85), stroke: (paint: c.blue, thickness: 1.0pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((W - 0.43, -0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[$sqrt(2 g h)$])
  content((W - 0.67, -0.5), anchor: "east", lab(size: 8pt)[穴の面積 $a$])
  // 深さ h
  line((-0.25, 0), (-0.25, h), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.32, h / 2), anchor: "east", lab(size: 8pt)[$h$])
  content((W / 2, h + 0.12), anchor: "south", lab(size: 8pt)[断面積 $A$])
  // 右：h(t) のグラフ（h0 = 1、空になる時刻 T = 1）
  let ox = 4.4
  let (sx, sy) = (2.4, 1.8)
  group({
    translate((ox, 0))
    xy-axes(x0: 0, x1: 1.15, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$h$])
    fplot(tt => calc.pow(1 - tt, 2), 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
    line((sx, 0), (1.15 * sx, 0), stroke: (paint: c.blue, thickness: 1.3pt))
    content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$h_0$])
    line((-0.06, sy), (0.06, sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$tau$])
    line((sx, -0.06), (sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  })
})

#opener(no: 2, title: [変数分離], subtitle: [変数ごとに分けて、両辺を積分する])

#goals(time: [70〜90分],
  [$dif y \/ upright(d) t = f(t) g(y)$ の形の方程式を#strong[変数分離]で解き、その手順が正しい理由を置換積分で説明できる],
  [$g(y) = 0$ となる定数の解を見落とさずに、一般解と、初期条件に合う解を求められる],
  [冷めていく温度や、水槽から流れ出る水の深さ、エネルギー保存の式から時刻を求める問題を、変数分離で解ける],
)

#prereq[第1節（微分方程式、一般解と特解）、第1巻第6節（置換積分）、第1巻第10節（力学的エネルギー保存則）、第2巻第2節（自然対数、指数関数）、第2巻第3節（逆三角関数の積分）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、答えの形に見当をつけてから、式に代入して確かめました。見当がつかないとき、どこから手をつければよいでしょうか。

たとえば、いまの温度がわかれば、お茶がどれくらいの速さで冷めるかを見積もれます。

室温が一定なら、冷める速さは室温との温度差にほぼ比例します。第1節の原子核の崩壊でも、残っている数 $N$ から、減る速さが $N' = -lambda N$ という式でわかりました。

こうした式では、求めたい量と時刻を左右に分けて積分できます。変化の割合が「時刻だけの関数」と「求めたい量だけの関数」の積でも、同じ方法が使えます。

#recall(src: [第1巻第6・10節、第2巻第2・3節、第1節])[
  - 置換積分（第1巻第6節）：$integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u$。原始関数で書くと、$integral f(g(t)) g'(t) dif t$ は、$integral f(u) dif u$ に $u = g(t)$ を入れたものです。
  - 自然対数と指数関数（第2巻第2節）：$integral (1 \/ y) dif y = ln |y| + C$（$y != 0$）。$ln$ と $exp$ は逆関数どうしで、$upright(e)^(ln a) = a$（$a > 0$）です。
  - 逆三角関数（第2巻第3節）：$tan theta = x$ を満たす $-pi \/ 2 < theta < pi \/ 2$ の角が $arctan x$（$arctan 0 = 0$）、$sin theta = x$ を満たす $-pi \/ 2 <= theta <= pi \/ 2$ の角が $arcsin x$ です。$a > 0$ として $integral dif x \/ sqrt(a^2 - x^2) = arcsin (x \/ a) + C$（$|x| < a$）、$integral dif x \/ (1 + x^2) = arctan x + C$ です。
  - 力学的エネルギー保存則（第1巻第10節）：位置で決まる力だけを受けて直線の上を動く物体では、運動エネルギーとポテンシャルエネルギー $U(x)$ の和 $(1 \/ 2) m v^2 + U(x)$ が一定です。
  - 一般解（第1節）：定数を含み、定数を選べばどんな初期条件の解も表せる解です。
]

#part[変数分離の手順]

#step(1, [わかっている例で手順を確かめる])[
  答えを知っている $dif N \/ upright(d) t = -lambda N$ で、手順を確かめます。$N(t)$ を解とし、まず $N(t) != 0$ の区間で考えます。両辺を $N$ で割ると
  $ 1 / N (dif N) / (dif t) = -lambda $
  です。左辺は「$N$ だけの関数 $1 \/ N$」と「$N$ の導関数」の積、右辺は $t$ だけの式です。両辺を $t$ で積分すると、左辺は置換積分（$u = N(t)$）で
  $ integral 1 / N (dif N) / (dif t) dif t = integral (dif u) / u = ln |N| $
  になるので、$ln |N| = -lambda t + C$（$C$ は定数）です。両辺を $upright(e)$ の指数にすると $|N| = upright(e)^C upright(e)^(-lambda t)$ で、$N = plus.minus upright(e)^C upright(e)^(-lambda t)$ です。
]

ここで、割り算のときに外した $N = 0$ も、$N' = 0 = -lambda dot 0$ を満たすので解です。$plus.minus upright(e)^C$ は0以外のどんな数にもなれるので、$N = 0$ と合わせて、解は $N = D upright(e)^(-lambda t)$（$D$ は任意の定数）とまとめられます。第2巻第2節の結果と一致しました。

#definition(title: [定義　変数分離])[
  $dif y \/ upright(d) t = f(t) g(y)$ の形の微分方程式を、$g(y) != 0$ のところで
  $ 1 / g(y) (dif y) / (dif t) = f(t) $
  と変形し、両辺を $t$ で積分して
  $ integral (dif y) / g(y) = integral f(t) dif t + C $
  から $y$ を求める方法を、#strong[変数分離]（separation of variables）と呼びます。

  左辺の積分は、置換積分で $y$ についての積分にしたものです。$g(y_0) = 0$ となる $y_0$ があれば、定数の関数 $y = y_0$ も解なので、別に加えます。
]

#stuck[
  #qa(
    [「$dif y \/ g(y) = f(t) dif t$ と書いて、両辺に積分記号をつける」と習いました。$dif y$ や $dif t$ を、分数のように切り離してよいのですか。],
    [その書き方は、ステップ1でした計算の略記です。本当にしていることは、両辺を $t$ で積分し、左辺を置換積分で $y$ についての積分に直すことです。置換積分で $u = y(t)$ とおくと
      $ integral 1 / g(y(t)) (dif y) / (dif t) dif t = integral (dif u) / g(u) $
      で、左辺の $(dif y \/ upright(d) t) dif t$ が $dif u$ に置きかわります。ちょうど「$dif y \/ upright(d) t$ の $dif t$ を払った」ように見えるので、その書き方で計算しても結果は正しくなります。迷ったときは、置換積分に戻って確かめましょう。],
  )
]

#misread[
  「$g(y)$ で割れば、あとは積分するだけ」と考えると、$g(y) = 0$ となる定数の解を落とします。たとえば $dif y \/ upright(d) t = y^2$ を変数分離すると
  $ -1 / y = t + C, quad "つまり" quad y = -1 / (t + C) $
  ですが、$y = 0$ も解です。$y(0) = 0$ という初期条件には、$y = -1 \/ (t + C)$ のどの $C$ でも合わせられないので、$y = 0$ を落とすと「解がない」と誤ります。

  割り算をしたら、割った式が0になる場合を別に調べます。
]

#part[冷めていく温度]

温かいお茶やコーヒーは、室温との温度差が大きいほど速く冷めます。温度差があまり大きくない範囲では、温度 $T$ の下がる速さが、室温 $T_s$ との差 $T - T_s$ に比例するとよく近似できます。比例の定数を $k > 0$ とすると
$ (dif T) / (dif t) = -k (T - T_s) $
です。$T > T_s$ のとき右辺は負で、温度は下がります。

#step(2, [変数分離で解く])[
  $T != T_s$ として両辺を $T - T_s$ で割り、$t$ で積分します。左辺は置換積分で
  $ integral (dif T) / (T - T_s) = ln |T - T_s| $
  なので、$ln |T - T_s| = -k t + C$ です。ステップ1と同じく両辺を $upright(e)$ の指数にし、定数の解 $T = T_s$ も合わせると、$T - T_s = D upright(e)^(-k t)$（$D$ は定数）です。

  $t = 0$ で $T = T_0$ とすると $D = T_0 - T_s$ なので
  $ T(t) = T_s + (T_0 - T_s) upright(e)^(-k t) $
  です。
]

#readeq[
  - #strong[意味]：室温との差 $T - T_s$ が、指数関数で小さくなります。差が半分になるまでの時間は、いつも $ln 2 \/ k$ で同じです（第2巻第2節の半減期と同じ計算です）。
  - #strong[符号]：$T_0 > T_s$ なら $T$ は上から室温に近づき、$T_0 < T_s$（冷たい飲み物）なら下から近づきます。どちらも式は同じです。
  - #strong[単位]：$k t$ は単位のない数なので、$k$ の単位は 1/s（または 1/分）です。
  - #strong[確かめ]：$t = 0$ で $T = T_0$、$t -> infinity$ で $T -> T_s$ です。$T_0 = T_s$ なら、温度はいつまでも $T_s$ で、変わりません。
]

#exercise("E2-4", [コーヒーが冷める時間],kind:[例題])[
室温は 20~℃ で一定です。入れた直後に 80~℃ だったコーヒーが、10~分後には 50~℃ になりました。

コーヒーの温度 $T$（℃）が下がる速さは、室温との差に比例するとします。入れた直後からの時間を $t$（分）、比例定数を $k>0$ とすると、温度は次の式に従います。
$ (dif T)/(dif t) = -k (T-20), quad T(0)=80, quad T(10)=50 $
$k$ を単位つきで求めましょう。35 ℃ になるのは入れてから何分後ですか。このモデルで 20 ℃ に達する時刻はあるでしょうか。
]



#part[流れ出る水と、エネルギー保存]

#example("read-2",title: [水槽が空になるまでの時間])[
  断面積 $A$ の水槽の底に、面積 $a$ の穴があります（図2.1）。穴から出る水の速さを $v$ とします。$a$ は $A$ に比べて十分に小さいので、水面が下がる速さは $v$ に比べて無視できます。水のねばりけも無視します。

  水深を $h$ とします。短い時間に質量 $Delta m$ の水が出ると、水面の薄い層がその分だけなくなります。水全体のエネルギーの変化は、この層の水が穴の高さまで下りて外へ出たと考えれば求められます。

  高さ $h$ の分のポテンシャルエネルギー $Delta m g h$ が、出ていく水の運動エネルギー $(1 \/ 2) Delta m v^2$ になる（力学的エネルギー保存則）とすると、$v = sqrt(2 g h)$ です。

  短い時間 $Delta t$ に穴から出る水の体積は $a sqrt(2 g h) Delta t$ で、水槽の水はその体積だけ減るので、$A Delta h = -a sqrt(2 g h) Delta t$ です。$Delta t -> 0$ として
  $ (dif h) / (dif t) = -c sqrt(h), quad c = a / A sqrt(2 g) $
  です。$h > 0$ として $sqrt(h)$ で割り、$t$ で積分すると、$integral h^(-1 \/ 2) dif h = 2 sqrt(h)$ なので
  $ 2 sqrt(h) = -c t + 2 sqrt(h_0) $
  です（$t = 0$ で $h = h_0$ として定数を決めました）。$sqrt(h) = sqrt(h_0) - c t \/ 2$ が0になる時刻
  $ tau = (2 sqrt(h_0)) / c = A / a sqrt((2 h_0) / g) $
  に、水槽は空になります。そのあとは、定数の解 $h = 0$ が続きます。
]

#zu("2.1", fig22, [左：断面積 $A$ の水槽の底の、面積 $a$ の穴から水が速さ $sqrt(2 g h)$ で流れ出る。右：水の深さ $h$ は、$sqrt(h)$ が時刻とともに一定の割合で減るように下がり、時刻 $tau$ に0になって、そのあとは0のまま。])

この例では、右辺の $sqrt(h)$ が $h = 0$ でなめらかでない（グラフが縦に立つ）ため、空になったあとの水槽からは、いつ空になったのかがわかりません。

時刻を逆にたどると、解がただ1つに決まらないのです。第1節の深追い注意で触れたことが、身近な場面で起きています。

#step(3, [エネルギー保存の式から時刻を求める])[
  位置で決まる力だけを受けて直線の上を動く物体では、$(1 \/ 2) m v^2 + U(x) = E$（一定）です。$v = upright(d) x \/ upright(d) t$ なので、物体が正の向きに動いている区間では
  $ (dif x) / (dif t) = sqrt(2 / m (E - U(x))) $
  です。右辺は $x$ だけの関数なので、これも変数分離の形（$f(t) = 1$）です。両辺を右辺で割って $t$ で積分すると、位置 $x_1$ から $x_2$ まで進む時間は
  $ t_2 - t_1 = integral_(x_1)^(x_2) (dif x) / sqrt(2 (E - U(x)) \/ m) $
  です。ばねの力の場合、折り返し点を $x = plus.minus A$（$A > 0$。水槽の断面積とは別の量です）とすると、$U = k x^2 \/ 2$、$E = k A^2 \/ 2$ で、$sqrt(2 (E - U) \/ m) = omega sqrt(A^2 - x^2)$（$omega = sqrt(k \/ m)$）なので、第2巻第3節と同じ $arcsin$ の積分になります。
]

#example("read-3",title: [落ちるまでの時間を、エネルギー保存から])[
  高さ $h$ から静かに落とした物体の、地面からの高さを $x$ とします。ポテンシャルエネルギーは $U = m g x$、力学的エネルギーは $E = m g h$ なので、速さは $sqrt(2 g (h - x))$ です。

  高さ $x$ は落ちるほど小さくなるので、速度は $dif x \/ upright(d) t = -sqrt(2 g (h - x))$ です。出発点 $h$ から高さ $x$ まで積分します。上端の $x$ と区別して積分変数を $s$ と書くと
  $ t = -integral_h^x (dif s) / sqrt(2 g (h-s)) $
  マイナスを使って、積分の向きを逆にします。
  $ t = integral_x^h (dif s) / sqrt(2 g (h - s)) = [- sqrt((2 (h - s)) / g)]_x^h = sqrt((2 (h - x)) / g) $
  最後の積分は、$-sqrt(2 (h - s) \/ g)$ を $s$ で微分して確かめられます。

  地面に着くのは $x = 0$ の $t = sqrt(2 h \/ g)$ で、$x = h - g t^2 \/ 2$ を解いた結果と一致します。
]

#stuck[
  #qa(
    [静かに離した点では速さが0です。そこでは $x = h$ のままの定数の関数も、$dif x \/ upright(d) t = -sqrt(2 g (h - x))$ を満たします。割り算で外した定数の解として、足さなくてよいのですか。],
    [エネルギー保存の式は速さを決めるだけで、動き出すかどうかは決めません。$x = h$ のままなら加速度は0ですが、運動方程式では、そこでも重力がはたらいて加速度は $-g$ です。定数の解は運動方程式を満たさないので、捨てます。速さが0の点（折り返し点）から動き出す運動では、いつもこの確かめが要ります。また、その点で被積分関数は限りなく大きくなりますが、第2巻第3節の解説例「ばねにつながれた物体が進む時間」と同じように、端の少し手前まで積分してから端に近づけると、時間は有限の値になります。],
  )
]

#summary[$dif y \/ upright(d) t = f(t) g(y)$ は、$integral dif y \/ g(y) = integral f(t) dif t + C$ で解けます。\ $g(y_0) = 0$ なら定数の解 $y = y_0$ を足し、最後に初期条件で定数を決めます。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  次の微分方程式を、与えられた初期条件のもとで解きなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif y \/ upright(d) t = t y$、$y(0) = 2$。両辺を $t$ で積分し、左辺を置換積分（$u = y(t)$）で $y$ についての積分に直す、という手順を書いて解きなさい。],
    [(2)　$dif y \/ upright(d) t = -y^2$、$y(0) = 1$。また、$y(0) = 0$ のときの解も答えなさい。],
    [(3)　$dif y \/ upright(d) t = 1 + y^2$、$y(0) = 0$。解が使える $t$ の範囲も答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  室温を 20 ℃ に保った部屋で、90 ℃ のスープが 5 分後に 55 ℃ になりました。温度の下がる速さは、室温との差に比例するとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T(t)$ を求めなさい（$t$ は分）。],
    [(2)　スープが 28.75 ℃ になるのは、はじめから何分後ですか。],
  )
]

#exercise("s2.3", [2.3])[
  断面積 0.50 m² の水槽に、深さ 0.80 m まで水が入っています。底にある面積 1.0 cm² の穴から水が流れ出ます。

  水面は十分広く、流出速度を $sqrt(2 g h)$ とします。ここで $h$ は穴から水面までの高さです（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　水槽が空になるまでの時間を求めなさい。],
    [(2)　深さが半分の 0.40 m になるまでの時間を求め、(1) の何割かを答えなさい。前半と後半で時間が違う理由も答えなさい。],
  )
]

#exercise("s2.4", [2.4])[
  なめらかな水平面で、ばね定数 $k$ のばねに質量 $m$ の物体をつなぎます。ばねが自然長の位置を $x=0$ とし、$x=A$（$A>0$）から静かに離しました。力学的エネルギー保存則と変数分離を使って、物体が $x = A$ から $x = A \/ 2$ まで進むのにかかる時間を求めなさい（物体は $x$ が減る向きに動きます）。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([変数分離で方程式を解き、手順が正しい理由を置換積分で説明できる], [ステップ1、変数分離の定義、手が止まりやすいところ、思い出そう（逆三角関数は第2巻第3節）、確認問題2.1(1)(3)]),
  ([割り算で外した定数の解を見落とさない], [ステップ1のあとの段落、よくある誤解、確認問題2.1(2)]),
  ([冷めていく温度を変数分離で求め、時間を計算できる], [ステップ2、式を読む、#study-ref("qE2-4")[例題「コーヒーが冷める時間」]、#study-ref("fig-A")[解答図A]、確認問題2.2]),
  ([流れ出る水や、エネルギー保存の式から時刻を求められる], [#study-ref("read-2")[解説例「水槽が空になるまでの時間」]、ステップ3、#study-ref("read-3")[解説例「落ちるまでの時間を、エネルギー保存から」]、確認問題2.3・2.4]),
)

#nextsec([第3節　抵抗のある運動])[
  変数分離は、速度で決まる力を受ける運動にも使えます。速度を $v$ とすると、運動方程式 $m (dif v \/ upright(d) t) = F(v)$ は、$v$ についての1階の微分方程式で、変数分離の形です。

  次の節では、空気や水の中を動く物体が受ける力をこの形で書き、落ちる物体の速さがどう変わるかを求めます。
]
