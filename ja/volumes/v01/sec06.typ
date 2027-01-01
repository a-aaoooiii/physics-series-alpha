#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：なめらかに止まる車と、一定の加速度で止まる場合
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.5, 0.15)
  let smooth(t) = 20 * calc.pow(1 - t / 10, 2)
  line((0, 0), (0, 20 * sy), ..range(51).map(i => (i / 5 * sx, smooth(i / 5) * sy)), (10 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  xy-axes(x1: 10.8, y1: 21.5, sx: sx, sy: sy, xt: (5, 10), yt: (10, 20), xl: [$t$（s）], yl: [$v$（m/s）])
  line((0, 20 * sy), (10 * sx, 0), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(smooth, 0, 10, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  content((5.2 * sx, 10.5 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[一定の加速度（面積 100 m）])
  content((0.4 * sx, 2.2 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$v_0 (1 - t \/ T)^2$\ （面積 $200 \/ 3$~m）])
})

// 図6.2：時刻 s の加速度が、時刻 t の位置に残す分
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.1, 0.55)
  let A(s) = 2 - 0.35 * s + 0.08 * s * s
  xy-axes(x1: 5.6, y1: 2.9, sx: sx, sy: sy, xt: (), yt: (), xl: [時刻], yl: [$a$])
  fplot(A, 0, 5.2, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt))
  let s0 = 1.6
  let ds = 0.25
  rect((s0 * sx, 0), ((s0 + ds) * sx, A(s0) * sy), fill: c.green-l, stroke: (paint: c.green, thickness: 0.7pt))
  content(((s0 + ds / 2) * sx, -0.12), anchor: "north", lab(size: 8pt)[$s$])
  line((5.0 * sx, -0.06), (5.0 * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((5.0 * sx, -0.12), anchor: "north", lab(size: 8pt)[$t$])
  content((-0.08, -0.12), anchor: "north-east", lab(size: 8pt)[$0$])
  line(((s0 + ds) * sx, -0.75), (5.0 * sx, -0.75), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.4))
  content((((s0 + ds) + 5.0) / 2 * sx, -0.82), anchor: "north", lab(size: 8pt, fill: c.orange)[残りの時間 $t - s$])
  content((5.2 * sx + 0.08, A(5.2) * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$a(s)$])
  content((0.12, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.green)[速度の変化\ $a(s) dif s$])
  line((1.5, 0.3), (s0 * sx + 0.12, 0.3), stroke: (paint: c.green, thickness: 0.6pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
})

#opener(no: 6, title: [積分の計算技術], subtitle: [微分の規則を逆向きに使って、原始関数を探す])

#goals(time: [70〜90分],
  [合成関数の微分を逆に読んで、#strong[置換積分]で原始関数を見つけ、定積分では積分区間も置き換えられる],
  [積の微分を逆に読んで、#strong[部分積分]で定積分を計算できる],
  [部分積分を使って、加速度から位置を1回の積分で求める式を導き、意味を説明できる],
)

#prereq[第3節（合成関数の微分、積の微分）、第4節（加速度）、第5節（定積分、微積分の基本定理、原始関数、初期条件）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

$t sqrt(1+t^2)$ を積分したいとき、根号の中の $1+t^2$ を試しに微分すると $2t$ です。根号の外の $t$ と、定数倍しか違いません。

この組み合わせ、どこかで見ませんでしたか。合成関数を微分すると、内側の関数を微分したものが掛け算で現れました。

この規則を逆にたどるのが#strong[置換積分]です。もう1つ、積の微分を逆にたどると、#strong[部分積分]が使えます。

第5節では、加速度から位置を求めるのに積分を2回使いました。この節の最後で、部分積分を使ってその計算を1回にまとめます。

#recall(src: [第3〜5節])[
  - 合成関数の微分：$(F(g(t)))' = F'(g(t)) dot g'(t)$ です。
  - 積の微分：$(F G)' = F' G + F G'$ です。
  - 微積分の基本定理：$F' = f$ なら $integral_a^b f(t) dif t = F(b) - F(a) = [F(t)]_a^b$ です。原始関数をまとめて $integral f(t) dif t = F(t) + C$ と書きます。
  - 加速度と初期条件：$a = upright(d) v \/ upright(d) t$ です。加速度から速度と位置を求めるには、ある時刻での速度と位置の2つの初期条件が要りました。
]

#part[置換積分]

#step(1, [合成関数の微分を逆に読む])[
  $F$ を $f$ の原始関数（$F' = f$）とすると、合成関数の微分から
  $ (dif) / (dif t) F(g(t)) = f(g(t)) dot g'(t) $
  です。これを逆に読むと、「$f(g(t)) dot g'(t)$ の原始関数は $F(g(t))$」です。被積分関数の中に、ある関数 $g(t)$ と、その導関数 $g'(t)$ がかけ算でそろっていたら、$g(t)$ を1つの文字 $u$ と見て、$f(u)$ の原始関数を探せばよいのです。
]

#theorem(title: [置換積分])[
  $g(t)$ が微分でき、$g'(t)$ もなめらかに変わり、$f$ が $g(t)$ のとる値の範囲でなめらかに変わる関数のとき、$u = g(t)$ とおくと
  $ integral f(g(t)) g'(t) dif t = integral f(u) dif u $
  です（右辺を計算したら、最後に $u$ を $g(t)$ に戻します）。定積分では、積分区間も $u$ の値に置き換えて
  $ integral_a^b f(g(t)) g'(t) dif t = integral_(g(a))^(g(b)) f(u) dif u $
  です。これを#strong[置換積分]（integration by substitution）と呼びます。
]

定積分の式は、基本定理から確かめられます。左辺は、原始関数 $F(g(t))$ の両端の差 $F(g(b)) - F(g(a))$ で、右辺は、$f$ の原始関数 $F$ の両端 $g(a)$、$g(b)$ での差なので、同じ値です。

計算では、$dif u \/ upright(d) t = g'(t)$ を、分数のように $dif u = g'(t) dif t$ と書いて、式の中の $g'(t) dif t$ を $dif u$ に置き換えます。これは、上の定理を覚えやすく使うための書き方です。

#example("read-12",title: [置換積分を使う])[
  (1)　$integral 2 t (1 + t^2)^5 dif t$：$u = 1 + t^2$ とおくと $dif u = 2 t dif t$ なので
  $ integral 2 t (1 + t^2)^5 dif t = integral u^5 dif u = u^6 / 6 + C = (1 + t^2)^6 / 6 + C $
  微分して確かめると、$(1 \/ 6) dot 6 (1 + t^2)^5 dot 2 t = 2 t (1 + t^2)^5$ で、もとに戻ります。

  (2)　$integral_0^1 t sqrt(1 + t^2) dif t$：$u = 1 + t^2$ とおくと $dif u = 2 t dif t$、つまり $t dif t = (1 \/ 2) dif u$ です。$t = 0$ で $u = 1$、$t = 1$ で $u = 2$ なので
  $ integral_0^1 t sqrt(1 + t^2) dif t = 1 / 2 integral_1^2 sqrt(u) dif u = 1 / 2 [2 / 3 u^(3 \/ 2)]_1^2 = (2 sqrt(2) - 1) / 3 $
  です。$2^(3 \/ 2) = (sqrt(2))^3 = 2 sqrt(2)$ なので、$1 \/ 2 dot 2 \/ 3 dot (2 sqrt(2) - 1) = (2 sqrt(2) - 1) \/ 3$ になります。

  (3)　$integral (3 t - 1)^4 dif t$：$u = 3 t - 1$ とおくと $dif u = 3 dif t$、つまり $dif t = (1 \/ 3) dif u$ なので
  $ integral (3 t - 1)^4 dif t = 1 / 3 integral u^4 dif u = u^5 / 15 + C = (3 t - 1)^5 / 15 + C $
  です。中が1次式 $p t + q$ のときは、いつも「中の係数 $p$ で割る」形になります。
]

#misread[
  置換積分で、$dif t$ を置き換え忘れる誤りがよくあります。(3) で $integral u^4 dif t$ のまま $u^5 \/ 5$ とすると、答えは3倍の $(3 t - 1)^5 \/ 5$ になってしまいます。

  $u=3t-1$ なら $dif u=3 dif t$ です。$dif t$ を $dif u \/ 3$ に直すと、ちょうど3倍のずれが消えます。定積分では、上下の端も $u$ の値に直します。
]

#example("read-13",title: [なめらかに止まる車])[
  速さ $v_0$ で走っていた車がブレーキをかけ、時間 $T$ かけて止まりました。ブレーキをかけた時刻を $t = 0$ として、速度が
  $ v(t) = v_0 (1 - t / T)^2 quad (0 <= t <= T) $
  だったとします。このとき加速度は $a = upright(d) v \/ upright(d) t = -(2 v_0 \/ T)(1 - t \/ T)$ で、止まる瞬間 $t = T$ に0になります。止まる瞬間に加速度が急に0へ変わらないので、止まるときに「かくん」とゆれない止まり方です。

  そのかわり、ブレーキをかけはじめた $t = 0$ の加速度は $-2 v_0 \/ T$ で、同じ時間で一定の加速度で止まるとき（$-v_0 \/ T$）の2倍の大きさです。

  止まるまでに進む距離は、$u = 1 - t \/ T$ とおくと $dif u = -(1 \/ T) dif t$、つまり $dif t = -T dif u$ で、$t = 0$ で $u = 1$、$t = T$ で $u = 0$ なので
  $ integral_0^T v_0 (1 - t / T)^2 dif t = v_0 integral_1^0 u^2 (- T) dif u = v_0 T integral_0^1 u^2 dif u = (v_0 T) / 3 $
  です。2つ目の等号では、定数 $-T$ を積分の外に出し、第5節で決めた
  $ integral_b^a f dif u = -integral_a^b f dif u $
  を使って、積分の下端と上端を入れかえました（マイナスはそこで消えます）。$v_0 = 20$~m/s、$T = 10$~s なら $200 \/ 3 approx 67$~m です。

  同じ時間で一定の加速度で止まると $v_0 T \/ 2 = 100$~m 進むので、なめらかに止まるほうが、進む距離は短くなります（図6.1）。
]

#zu("6.1", fig61, [$v_0 = 20$~m/s、$T = 10$~s の車の $v$-$t$ グラフ。実線（なめらかに止まる）の下の面積は $200 \/ 3$~m、破線（一定の加速度で止まる）の下の三角形は 100 m。])

#part[部分積分]

#step(2, [積の微分を逆に読む])[
  積の微分 $(F G)' = F' G + F G'$ の両辺を $a$ から $b$ まで積分します。左辺は基本定理から $[F G]_a^b$ なので
  $ [F G]_a^b = integral_a^b F' G dif t + integral_a^b F G' dif t $
  です。右辺の2つ目を左辺に移すと、次の式になります。
]

#theorem(title: [部分積分])[
  $F'(t)$ と $G'(t)$ がなめらかに変わるとき
  $ integral_a^b F'(t) G(t) dif t = [F(t) G(t)]_a^b - integral_a^b F(t) G'(t) dif t $
  です。これを#strong[部分積分]（integration by parts）と呼びます。不定積分でも、$[F G]_a^b$ を $F G$ に変えた式が成り立ちます。
]

#readeq[
  - #strong[意味]：積 $F' G$ の積分を、「$F'$ を積分して $F$ に、$G$ を微分して $G'$ に」した積 $F G'$ の積分に取りかえる式です。$G$ が微分すると簡単になる関数（$t$ など）のとき、右辺の積分のほうが易しくなります。
  - #strong[符号]：右辺の積分の前のマイナスを落とさないようにしましょう。積の微分の右辺の1項を、反対側に移したことから来ています。
  - #strong[単位]：$F' G$ を $t$ で積分したものと、$F G$ は同じ単位です（$F'$ に $t$ の単位をかけると $F$ の単位）。
  - #strong[確かめ]：$G = 1$ とすると $G' = 0$ で、$integral_a^b F' dif t = [F]_a^b$ となり、基本定理そのものに戻ります。
]

#example("read-14",title: [部分積分を使う])[
  $integral_0^1 t (1 + t)^5 dif t$ を求めます。微分すると簡単になる $t$ を $G$ に、積分しやすい $(1 + t)^5$ を $F'$ にとります。

  $F = (1 + t)^6 \/ 6$、$G' = 1$ なので
  $ integral_0^1 t (1 + t)^5 dif t &= [t (1 + t)^6 / 6]_0^1 - integral_0^1 (1 + t)^6 / 6 dif t \
    &= 64 / 6 - [(1 + t)^7 / 42]_0^1 = 32 / 3 - (128 - 1) / 42 = 448 / 42 - 127 / 42 = 321 / 42 = 107 / 14 $
  です。同じ積分は、置換積分でも計算できます。$g(t) = 1 + t$ とおくと、$g'(t) = 1$、$t = g(t) - 1$ なので
  $ t (1 + t)^5 = (g(t) - 1) g(t)^5 dot g'(t) $
  と書けます。つまり、$f(u) = (u - 1) u^5$ として置換積分の定理が使えます。$t$ を $u - 1$ と書き直すのは、この $f(u)$ を作るためです。

  $dif t = upright(d) u$ で、$u$ は1から2までなので
  $ integral_1^2 (u - 1) u^5 dif u = [u^7 / 7 - u^6 / 6]_1^2 = (128 / 7 - 64 / 6) - (1 / 7 - 1 / 6) = 127 / 7 - 63 / 6 = 107 / 14 $
  で、同じ値になります。2つの方法で一致すれば、計算の誤りはまずありません。
]

#part[加速度から位置を1回で求める]

#step(3, [部分積分で、2回の積分を1回にまとめる])[
  第5節では、加速度から速度を、速度から位置を、2回の積分で求めました。部分積分を使うと、これを1回の積分にまとめられます。

  時刻 $t$ を決めて、積分の変数を $s$（$0 <= s <= t$）とします。初期条件を $x(0) = x_0$、$v(0) = v_0$ とすると
  $ x(t) - x_0 = integral_0^t v(s) dif s $
  です。わかっているのは加速度 $a(s)$ で、積分の中にある速度 $v(s)$ はまだわかりません。$v(s)$ を微分すれば $a(s)$ になります。そこで、$v(s)$ を $1 dot v(s)$ と見て、部分積分で $v(s)$ を微分する側に回します。

  $G=v(s)$、$F'=1$ とおきます。ここで $F=s$ とすると、積分の上端に未知の $t v(t)$ が残ります。上端で0になるように $F=s-t$ を選びましょう。$t$ は固定しているので、これも $s$ で微分すると1です。

  $G' = upright(d) v \/ upright(d) s = a(s)$ なので、部分積分から
  $ integral_0^t v(s) dif s &= [(s-t)v(s)]_(s=0)^(s=t) - integral_0^t (s-t)a(s) dif s \
    &= 0-(-t v_0) + integral_0^t (t-s)a(s) dif s \
    &= t v_0 + integral_0^t (t-s)a(s) dif s $
  上端では $(t-t)v(t)=0$、下端では $(0-t)v(0)=-t v_0$ です。積分の前のマイナスは中に入れて、$-(s-t)=t-s$ としました。
]

#theorem(title: [加速度から位置を求める式])[
  時刻0での位置を $x_0$、速度を $v_0$ とすると
  $ x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s $
  です。
]


#readeq[
  - #strong[意味]：時刻 $s$ から $s + dif s$ までのごく短いあいだの加速度は、速度を $a(s) dif s$ だけ変えます。その速度差が残りの時間 $t - s$ のあいだ続くので、時刻 $t$ の位置を $(t - s) a(s) dif s$ だけずらします。それをすべての $s$ について足したものが積分です（図6.2）。早い時刻の加速度ほど、残りの時間が長いので、同じ速度変化でも位置が大きくずれます。
  - #strong[符号]：$a > 0$ の加速度は、あとの位置を正の向きにずらします（$t - s >= 0$ なので）。
  - #strong[単位]：$t - s$ は時間なので単位は s、$a$ は m/s²、$dif s$ も時間で単位は s なので、積は m です。
  - #strong[確かめ]：$a$ が一定なら、積分は
    $ integral_0^t (t - s) a dif s = a [t s - s^2 / 2]_0^t = 1 / 2 a t^2 $
    で、物理基礎の $x = x_0 + v_0 t + (1 \/ 2) a t^2$ に戻ります。
]

#zu("6.2", fig62, [時刻 $s$ から $s + dif s$ までのごく短いあいだの加速度は、速度を $a(s) dif s$（細い長方形の面積）だけ変え、その速度差が残りの時間 $t - s$ だけ続き、時刻 $t$ の位置を $(t - s) a(s) dif s$ ずらす。])


#stuck[
  #qa(
    [ステップ3で、原始関数を $F = s$ ではなく $F = s - t$ にしたのはなぜですか。原始関数には定数の自由があるのに、選び方で答えが変わりませんか。],
    [答えは変わりません。どちらを選んでも、部分積分の式は正しく成り立ちます。$F = s$ にすると、境界の項が $[s v(s)]_0^t = t v(t)$ となり、まだわかっていない $v(t)$ が残ります。そこで $v(t) = v_0 + integral_0^t a(s) dif s$ を入れると、$t v_0 + t integral_0^t a(s) dif s - integral_0^t s a(s) dif s$ です。$t$ は積分のあいだ定数なので、積分の中に入れられます。2つの積分をまとめると、同じ式 $x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$ になります。$F = s - t$ と選ぶと、境界の項の $s = t$ の側が最初から0になるので、その手間が省けるのです。原始関数の定数の自由は、計算を楽にするために使ってかまいません。],
  )
]

#summary[置換積分は合成関数の微分の逆、部分積分は積の微分の逆です。\ 部分積分で、位置は $x = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s$ と1回の積分で書けます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  置換積分で計算しなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$integral (2 t + 1)^3 dif t$],
    [(2)　$integral_0^2 t (1 + t^2)^(-2) dif t$],
    [(3)　$integral_0^3 t sqrt(t + 1) dif t$（$u = t + 1$ とおく）],
  )
]

#exercise("s6.2", [6.2])[
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　部分積分で $integral_0^1 t (1 - t)^4 dif t$ を計算しなさい。],
    [(2)　同じ定積分を、$u = 1 - t$ と置換して計算し、(1) と一致することを確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  第5節の確認問題5.3の車（$x_0 = 0$、$v_0 = 0$、$a(s) = 2 - s$）と、ステップ3の式
  $ x(t) = x_0 + v_0 t + integral_0^t (t - s) a(s) dif s $
  について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　この式で位置を求め、第5節で2回積分して求めた $x(t) = t^2 - t^3 \/ 6$ と一致することを確かめなさい。],
    [(2)　この車で、時刻 $s = 1$~s から 0.01 s のあいだの加速度は、時刻 $t = 4$~s の位置を、およそ何 m ずらしますか。$(t - s) a(s) Delta s$ を使って求め、なぜ $(t - s)$ をかけるのかを、言葉で説明しなさい。],
  )
]

#deepdive[
  ステップ3の式は、「各時刻の加速度が、あとの位置をどれだけずらすか」を表す重み $t - s$ を使って、運動を1つの積分で書いています。

  この「原因に重みをかけて足し合わせると、結果になる」という考え方は、ばねにつながれた物体のように、位置によって変わる力もはたらく運動にも広げられます。

  そのときは、外から加える力を原因とし、重みは $t - s$ ではなく、ばねの振動を表す別の関数になります。

  第10巻第11節「線形応答」で扱うインパルス応答や、第27巻第5節「グリーン関数の考え方」で扱うグリーン関数の出発点です。
]

#pagebreak(weak:true)
#part[要点・関連節]

#clear-check(
  ([置換積分を合成関数の微分から導き、$dif u = g'(t) dif t$ と積分区間の置き換えを正しく使える], [ステップ1、置換積分、#study-ref("read-12")[解説例「置換積分を使う」]、#study-ref("read-13")[解説例「なめらかに止まる車」]、よくある誤解、確認問題6.1]),
  ([部分積分を積の微分から導き、どちらを $F'$ にとるかを選べる], [ステップ2、部分積分、#study-ref("read-14")[解説例「部分積分を使う」]、確認問題6.2]),
  ([加速度から位置を1回で求める式を導き、重み $t - s$ の意味を説明できる], [ステップ3、図6.2、確認問題6.3]),
)

#nextsec([第7節　運動の法則])[
  ここまでで、位置・速度・加速度を、微分と積分で自由に行き来できるようになりました。けれども、加速度そのものは何が決めるのでしょうか。

  次の節では、力と加速度を結ぶ運動の法則を、1次元の運動で確かめます。
]
