#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：ベクトルの成分と関数の対応。左：成分 z_i（点）、右：関数 f(x)（曲線）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：ベクトルの成分
  let vals = (0.55, 0.9, 0.7, 1.05, 0.5, 0.8)
  for (i, v) in vals.enumerate() {
    let xx = 0.35 + i * 0.42
    line((xx, 0), (xx, v), stroke: 1.2pt + c.blue)
    circle((xx, v), radius: 0.05, fill: c.blue, stroke: none)
  }
  line((0, 0), (2.8, 0), stroke: 0.6pt + c.ink)
  content((1.4, -0.3), lab(size: 8pt)[番号 $i = 1, 2, dots, n$])
  content((1.4, 1.45), lab(size: 8pt)[ベクトル $bold(z) = (z_1, dots, z_n)$])
  // 矢印
  arr((3.2, 0.6), (4.3, 0.6), color: c.sub)
  content((3.75, 0.85), lab(size: 8pt)[$n -> infinity$])
  // 右：関数
  let ox = 4.7
  line((ox, 0), (ox + 2.8, 0), stroke: 0.6pt + c.ink)
  curve(tt => (ox + tt, 0.75 + 0.22 * calc.sin(2.4 * tt) + 0.1 * calc.cos(5.1 * tt)), 0, 2.8, n: 80, stroke: 1.2pt + c.blue)
  content((ox + 1.4, -0.3), lab(size: 8pt)[位置 $a <= x <= b$])
  content((ox + 1.4, 1.45), lab(size: 8pt)[関数 $f(x)$])
})

#opener(no: 2, title: [スツルム-リウヴィル問題], subtitle: [直交する関数の組が現れるしくみを、\ エルミート行列と同じ形にまとめる])

#goals(time: [80〜100分],
  [2階の線形な微分方程式を、#strong[スツルム-リウヴィル問題]の形に書きかえ、重み $w$ を見つけられる],
  [端の条件のもとで、微分の演算子が#strong[エルミート演算子]であることを、部分積分で示せる],
  [エルミート演算子の固有値が実数で、重み $w$ をつけた内積で#strong[固有関数の直交性]が成り立つことを示し、これまでの直交関数をまとめて説明できる],
)

#prereq[第8巻第10節（関数の内積）、第9巻第4節（エルミート行列）、第1節（ルジャンドル陪関数の直交性）]

#part[なぜこれが必要？]

ここまでに、直交する関数の組がいくつも出てきました。弦の $sin(n pi x \/ L)$、断熱した棒の $cos(n pi x \/ L)$（第26巻第2節）、$P_l$（第26巻第8節）、そして第1節の $P_l^m$ です。

そのたびに直交性を示しましたが、手順はいつも同じでした。2つの方程式に相手の関数をかけて引き、端の項が消えることを確かめると、固有値の差と積分の積が0になる、という式が残ります。

一方、第9巻では、エルミート行列の固有値は実数で、違う固有値の固有ベクトルは直交することを学びました。

この節では、関数を「成分が限りなく多いベクトル」、微分の演算子を「行列」とみて、2つの話を1つにまとめます。

そうすると、次の節以降のベッセル関数やエルミート多項式の直交性も、計算なしで手に入ります。

#recall(src: [第8巻第10節、第9巻第4節、第1節])[
  - 関数の内積（第8巻第10節）：区間 $a <= x <= b$ の関数について、次の式です。実数の関数なら、共役は不要です。
    $ chevron.l f, g chevron.r = integral_a^b overline(f(x)) g(x) dif x $
  - エルミート行列（第9巻第4節）：$H^dagger = H$ の行列では、どんなベクトル $bold(z)$、$bold(w)$ についても $chevron.l bold(z), H bold(w) chevron.r = chevron.l H bold(z), bold(w) chevron.r$ です。これから、固有値は実数で、違う固有値の固有ベクトルは直交します。
  - 陪関数の直交性（第1節ステップ6）：$((1 - x^2) f')'$ の形に書いた2つの方程式に相手をかけて引くと、$((1 - x^2)(g f' - f g'))'$ が現れ、$x = plus.minus 1$ で $(1 - x^2) f'$ も $(1 - x^2) g'$ も0に近づくので、積分すると消えました。
]

#part[関数をベクトル、微分を行列とみる]

#step(1, [成分の番号を、位置 $x$ に置きかえる])[
  ベクトル $bold(z) = (z_1, dots, z_n)$ は、番号 $i$ ごとに数 $z_i$ を決めたものです。関数 $f(x)$ は、位置 $x$ ごとに数 $f(x)$ を決めたもので、番号の代わりに連続な $x$ を使った「成分が限りなく多いベクトル」とみなせます（図2.1）。

  成分ごとの積の和 $sum overline(z_i) w_i$ は、間隔 $Delta x$ をかけて点を限りなく増やすと（第8巻第10節）、積分 $integral overline(f) g dif x$ になります。

  行列 $H$ はベクトルを別のベクトルに変えます。同じように、$-upright(d)^2 \/ upright(d) x^2$ は関数 $f$ を別の関数 $-f''$ に変えます。

  このように関数を関数に変える規則を、演算子（operator）と呼びます。固有値の問題 $H bold(v) = lambda bold(v)$ に当たるのは、$-y'' = lambda y$ のような微分方程式です。

  この巻では演算子を筆記体の $cal(L)$ で書きます。区間の長さ $L$ と区別するためです。
]

#zu("2.1", fig21, [左はベクトルの成分 $z_i$、右は関数 $f(x)$ です。番号 $i$ を連続な位置 $x$ に置きかえると、関数を成分が限りなく多いベクトルとみなせます。])

#definition(title: [定義　エルミート演算子])[
  決まった端の条件を満たす関数に作用する演算子 $cal(L)$ が、その条件を満たすどんな関数 $f$、$g$ についても
  $ chevron.l f, cal(L) g chevron.r = chevron.l cal(L) f, g chevron.r $
  を満たすとき、$cal(L)$ を#strong[エルミート演算子]（Hermitian operator）と呼びます。
]

#step(2, [$-upright(d)^2 \/ upright(d) x^2$ はエルミート演算子])[
  区間 $0 <= x <= L$ で、両端で0になる関数（$f(0) = f(L) = 0$）を考えます。部分積分を1回使うと
  $ chevron.l f, -g'' chevron.r = -integral_0^L overline(f) g'' dif x = -[overline(f) g']_0^L + integral_0^L overline(f)' g' dif x $
  です。$overline(f)$ は両端で0なので、最初の項は消えます。もう1回部分積分すると
  $ integral_0^L overline(f)' g' dif x = [overline(f)' g]_0^L - integral_0^L overline(f)'' g dif x = chevron.l -f'', g chevron.r $
  で、今度は $g$ が両端で0なので、端の項が消えます。合わせて $chevron.l f, -g'' chevron.r = chevron.l -f'', g chevron.r$ で、$-upright(d)^2 \/ upright(d) x^2$ はエルミート演算子です。

  端の条件を $f'(0) = f'(L) = 0$（断熱した棒の条件）に変えても、同じく端の項は消えます。
]

#readeq[
  - #strong[意味]：エルミートかどうかは、演算子の式だけでは決まらず、#strong[端の条件とセットで]決まります。端の条件がないと、部分積分の端の項が残ってしまいます。
  - #strong[確かめ]：$f = x (L - x)$、$g = x^2 (L - x)$ では $-f'' = 2$、$-g'' = 6 x - 2 L$ で、両辺とも $L^4 \/ 6$ になり、等しくなっています。
]

#part[スツルム-リウヴィル問題]

#definition(title: [定義　スツルム-リウヴィル問題])[
  区間 $a <= x <= b$ で、実数の関数 $p(x)$、$q(x)$、$w(x)$（区間の中で $p > 0$、$w > 0$）を使った方程式
  $ (p y')' + q y + lambda w y = 0 $
  を、端の条件とともに満たす $y$ と定数 $lambda$ を求める問題を、#strong[スツルム-リウヴィル問題]（Sturm-Liouville problem）と呼びます。

  $lambda$ を固有値、$y$ を固有関数（eigenfunction）、$w$ を重み（weight）と呼びます。
]

演算子の形にするには、方程式を $w$ で割って、$cal(L) y = lambda y$ と書きます。
$ cal(L) = -1 / w ((upright(d)) / (upright(d) x) p (upright(d)) / (upright(d) x) + q) $
重み $w$ が $lambda$ にかかっているので、内積にも重みをつけて
$ chevron.l f, g chevron.r_w = integral_a^b overline(f(x)) g(x) w(x) dif x $
を使います。$w > 0$ なので、$chevron.l f, f chevron.r_w$ は、$f$ が0でなければ正です。エルミート演算子の定義も、ここからはこの内積で読みます。

#step(3, [端の項を1つにまとめる])[
  積の微分で、次の式が成り立ちます。右辺を展開すると、$p overline(f)' g'$ の2つの項が打ち消し合って左辺になります。
  $ overline(f) (p g')' - (p overline(f)')' g = (p (overline(f) g' - overline(f)' g))' $
  $q$ は実数なので、$overline(f) (q g) - (q overline(f)) g = 0$ です。この2つを使うと、重みの $w$ は $cal(L)$ の $1 \/ w$ と打ち消し合って
  $ chevron.l f, cal(L) g chevron.r_w - chevron.l cal(L) f, g chevron.r_w = -integral_a^b (overline(f) (p g')' - (p overline(f)')' g) dif x = -[p (overline(f) g' - overline(f)' g)]_a^b $
  です。右辺の端の項が0になれば、$cal(L)$ はエルミート演算子です。
]

端の項が0になる、よく使う端の条件は、次のとおりです。初めの3つは、それぞれの端で、どれか1つが成り立てば十分です。4つ目の周期は、両端をまとめた条件です。
- #strong[値が0]：$y = 0$（固定した弦、温度を0に保った端）
- #strong[傾きが0]：$y' = 0$（断熱した端、自由な端）
- #strong[$p = 0$ の端]：$p(a) = 0$ なら、$y$ が有限で、$p y'$ が0に近づくことだけを求めます（ルジャンドル方程式と陪方程式の $x = plus.minus 1$）
- #strong[周期]：$p(a) = p(b)$ で、$y(a) = y(b)$、$y'(a) = y'(b)$（円周の上の関数）

#theorem(title: [定理　固有関数の直交性])[
  エルミート演算子 $cal(L)$ の固有値は実数です。違う固有値 $lambda_1 != lambda_2$ の固有関数 $y_1$、$y_2$ は
  $ chevron.l y_1, y_2 chevron.r_w = integral_a^b overline(y_1) thin y_2 thin w dif x = 0 $
  を満たします。これを、#strong[固有関数の直交性]と呼びます。
]

#step(4, [第9巻と同じ証明])[
  $cal(L) y = lambda y$（$y != 0$）なら、$chevron.l y, cal(L) y chevron.r_w = lambda chevron.l y, y chevron.r_w$ です。一方、左の関数の数倍は共役になって出るので、$chevron.l cal(L) y, y chevron.r_w = overline(lambda) chevron.l y, y chevron.r_w$ です。エルミートなので2つは等しく、$(lambda - overline(lambda)) chevron.l y, y chevron.r_w = 0$ です。

  $chevron.l y, y chevron.r_w > 0$ なので $overline(lambda) = lambda$、つまり $lambda$ は実数です。

  次に、$cal(L) y_1 = lambda_1 y_1$、$cal(L) y_2 = lambda_2 y_2$ とします。$lambda_1$ は実数なので
  $ chevron.l y_1, cal(L) y_2 chevron.r_w = lambda_2 chevron.l y_1, y_2 chevron.r_w, quad chevron.l cal(L) y_1, y_2 chevron.r_w = lambda_1 chevron.l y_1, y_2 chevron.r_w $
  で、エルミートなので2つは等しく
  $ (lambda_2 - lambda_1) chevron.l y_1, y_2 chevron.r_w = 0 $
  です。$lambda_1 != lambda_2$ なら、$chevron.l y_1, y_2 chevron.r_w = 0$ です。第9巻第4節のステップ2・3と、行列を演算子に変えただけで同じ証明です。
]

#part[これまでの直交関数を、この形に当てはめる]

#step(5, [$p$、$q$、$w$ を読みとる])[
  これまでの方程式と、次の節以降の方程式を、$(p y')' + q y + lambda w y = 0$ の形に並べます。
  #table(columns: (auto, auto, auto, auto, auto, auto), align: center + horizon, inset: 4pt, stroke: 0.5pt + c.line,
    [方程式], [区間], [$p$], [$q$], [$w$], [$lambda$],
    [弦・棒（$y'' + k^2 y = 0$）], [$0 <= x <= L$], [$1$], [$0$], [$1$], [$k^2$],
    [ルジャンドル], [$-1 <= x <= 1$], [$1 - x^2$], [$0$], [$1$], [$l(l + 1)$],
    [ルジャンドル陪], [$-1 <= x <= 1$], [$1 - x^2$], [$-m^2 \/ (1 - x^2)$], [$1$], [$l(l + 1)$],
    [ベッセル（第3節）], [$0 <= r <= a$], [$r$], [$-m^2 \/ r$], [$r$], [$k^2$],
    [エルミート（第4節）], [$-infinity < x < infinity$], [$ee^(-x^2)$], [$0$], [$ee^(-x^2)$], [$2 n$],
  )
  ルジャンドル陪方程式では、$q$ は $m^2$ を含みますが、固有値 $lambda = l(l + 1)$ は $l$ で変わります。$m$ を決めるごとに、別のスツルム-リウヴィル問題になっていて、同じ $m$ の $P_l^m$ どうしが直交します（第1節ステップ6）。
]

#step(6, [一般の方程式を、この形に直す])[
  $A(x) y'' + B(x) y' + C(x) y + lambda E(x) y = 0$ の形の方程式は、ある関数 $mu(x)$ をかけて、$mu A y'' + mu B y'$ を $(p y')'$ にまとめられます。$(p y')' = p y'' + p' y'$ なので、$p = mu A$ と $p' = mu B$ の両方が必要で、$p' \/ p = B \/ A$ から
  $ p = exp(integral B / A dif x), quad mu = p / A, quad q = mu C, quad w = mu E $
  です。たとえば、第4節のエルミートの方程式 $y'' - 2 x y' + lambda y = 0$ では、$A = 1$、$B = -2 x$ なので $p = exp(-x^2)$、$mu = ee^(-x^2)$、$w = ee^(-x^2)$ です。
]

#example("read-3",split:false,title: [密度が場所で変わる弦の重み])[
  張力 $T$ の弦の線密度が、場所によって $rho(x)$ と変わるとします。弦の波動方程式は $T partial^2 u \/ partial x^2 = rho(x) partial^2 u \/ partial t^2$ です。$u = X(x) cos omega t$ を入れると
  $ T X'' + omega^2 rho(x) X = 0 $
  です。$p = T$、$q = 0$、$w = rho$、$lambda = omega^2$ のスツルム-リウヴィル問題です。両端を固定すると端の項は消えるので、違う角振動数のモードの形は
  $ integral_0^L X_m (x) X_n (x) rho(x) dif x = 0 $
  を満たします。重みは線密度です。密度が一様なら、ふつうの内積で直交する $sin(n pi x \/ L)$ に戻ります。質量の大きい部分の振れ幅ほど、直交性の計算で重く数えられます。

  第13巻第4節で、基準振動の形が質量行列をはさんだ内積で直交したことの、連続版です。
]

#stuck[
  #qa(
    [端で $p = 0$ なら、どんなときに端の項が消えますか。],
    [端の項 $p (overline(f) g' - overline(f)' g)$ は、$p = 0$ の端では、$f$、$g$ が有限で、$p f'$、$p g'$ が0に近づけば消えます。$P_1^1 = sqrt(1 - x^2)$ の傾きは $x = plus.minus 1$ で無限大ですが、$1 - x^2$ をかけると0に近づきます。その代わりに、「端で有限」という条件が、解をしぼります。第26巻第7節で、ルジャンドル方程式の級数が $x = plus.minus 1$ で発散しないのは $lambda = l(l + 1)$ のときだけでした。],
  )
  #qa(
    [同じ固有値の固有関数が2つあるときは、直交しますか。],
    [必ずしも直交しません。たとえば、周期の条件を課した $-upright(d)^2 \/ upright(d) x^2$ では、$cos(2 pi x \/ L)$ と $sin(2 pi x \/ L)$ に対応する固有値は同じです。この2つは直交しますが、$cos$ と $cos + sin$ も同じ固有値の固有関数で、こちらは直交しません。同じ固有値の固有関数の中では、直交するように選び直せます。第9巻第4節で、固有値が重なっても固有ベクトルを直交に選べたのと同じです。],
  )
]

#misread[
  「固有関数は、いつもふつうの内積 $integral overline(f) g dif x$ で直交する」は誤りです。直交するのは、$lambda$ にかかっている重み $w$ をつけた内積です。

  $w = 1$ の弦やルジャンドル方程式では区別が見えませんが、第3節のベッセル関数では $r dif r$、第4節のエルミート多項式では $ee^(-x^2) dif x$ をつけないと、直交しません。
]

#summary[$(p y')' + q y + lambda w y = 0$ は、端の項が消えればエルミート演算子の問題です。\ 固有値は実数で、固有関数は重み $w$ つきで直交します。]

#exercise("E2-0", [両端で異なる条件を課した弦],kind:[例題])[
長さ $L$ の一様な弦で、左端を止め、右端を上下に自由にします。$cal(L) f=-f''$、$f(0)=f'(L)=0$ とし、実関数の内積は $integral_0^L f g dif x$ とします。

$cal(L)$ はエルミート演算子ですか。固有関数 $sin k x$ について、小さい方から2つの正の波数と、それぞれの大きさの2乗を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  次の方程式を、両辺に同じ正の関数をかけて $(p y')' + q y + lambda w y = 0$ の形に直し、$p$ と $w$ を答えなさい。定数倍の違いは問いません。内積は $integral overline(f) g w dif x$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(1 - x^2) y'' - x y' + lambda y = 0$（$-1 < x < 1$、チェビシェフの方程式）],
    [(2)　$x y'' + (1 - x) y' + lambda y = 0$（$x > 0$、ラゲールの方程式）],
    [(3)　(1) の $lambda = 0$ と $lambda = 4$ の解は $y = 1$ と $y = 2 x^2 - 1$ です。この2つが、(1) で求めた重みをつけた内積で直交し、重みをつけないと直交しないことを確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  区間 $0 <= x <= L$ で、重み1の内積 $integral_0^L overline(f) g dif x$ を使います。周期の条件 $f(0) = f(L)$、$f'(0) = f'(L)$ を満たす関数を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$-upright(d)^2 \/ upright(d) x^2$ が、この条件のもとでエルミート演算子であることを示しなさい。],
    [(2)　固有関数を $ee^(ii k x)$ の形で探し、$k$ の値と固有値を求めなさい。],
    [(3)　違う固有値の固有関数 $ee^(2 pi ii n x \/ L)$ と $ee^(2 pi ii n' x \/ L)$ が直交することを、直接確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  長さ $L$ の弦（張力 $T$）の線密度が $rho(x) = rho_0 L^2 \/ (x + L)^2$（$0 <= x <= L$）で、両端を固定します。$beta>0$ として、$xi = x + L$、$u = ln(xi \/ L)$ とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$X = xi^(1 \/ 2) sin(beta u)$ が、$beta^2 + 1 \/ 4 = omega^2 rho_0 L^2 \/ T$ のとき $T X'' + omega^2 rho X = 0$ を満たすことを示しなさい。「′」は $x$ での微分で、$xi$ での微分と同じです。],
    [(2)　両端の条件から $beta$ の値を求め、モード $X_n$ の角振動数 $omega_n$ を書きなさい。],
    [(3)　$m != n$ のとき、$integral_0^L X_m X_n rho dif x = 0$ を示しなさい。重みをつけない $integral_0^L X_m X_n dif x$ が同じ方法で0にならない理由を説明しなさい。],
  )
]

#deepdive[
  量子力学では、測って得られる値（エネルギーや角運動量など）は、エルミート演算子の固有値で表されます。

  固有値が実数であることは、測った値が実数であることと合っています（第40巻第1節「観測量とエルミート演算子」）。

  また、両端に別々の条件をつけるスツルム-リウヴィル問題の固有値は小さい順に $lambda_1 < lambda_2 < dots$ と並べられ、$n$ 番目の固有関数は、区間の中でちょうど $n - 1$ 回0になることが知られています。

  弦の $sin(n pi x \/ L)$ や、第26巻第7節「ルジャンドル多項式」の $P_l$ の零点の数がその例で、量子力学では節定理と呼ばれます（第39巻第4節「束縛状態の性質」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([方程式を $(p y')' + q y + lambda w y = 0$ の形に直し、重み $w$ を見つけられる], [ステップ5・6、定義、確認問題2.1]),
  ([端の項をまとめて、どんな端の条件で演算子がエルミートになるかを説明できる], [ステップ1〜3、図2.1、定義、式を読む、手が止まりやすいところ、確認問題2.2]),
  ([固有値が実数で、違う固有値の固有関数が重みつきで直交することを示せる], [ステップ4、定理、#study-ref("read-3")[解説例「密度が場所で変わる弦の重み」]、よくある誤解、確認問題2.3]),
)

#nextsec([第3節　ベッセル関数])[
  円い太鼓の膜を極座標で変数分離すると、$r$ の式から新しい方程式が出ます。その解がベッセル関数です。重み $r$ での直交性は、この節の結果から、計算なしで手に入ります。
]
]
