#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：両端を止めた弦のグリーン関数 G(x, L/2)（三角形、灰色の太線）と、固有関数の和の、初めの1項・2項（奇数の n）までの和。
// 横は x/L、縦は G を L/T を単位にして描く。和は (2/π²) Σ sin(nπx) sin(nπ/2)/n²。
#let gser(xv, nmax) = {
  let s = 0.0
  for n in range(1, nmax + 1) {
    s += calc.sin(n * calc.pi * xv) * calc.sin(n * calc.pi / 2) / (n * n)
  }
  2 * s / (calc.pi * calc.pi)
}
// 図8.2：揺すった弦の応答の大きさ |G_ω(L/4, L/4)|（角振動数 ω を ω1 を単位にして）。ω = 1, 2, 3 で大きくなる。
#let gom(w) = {
  // 閉じた形 sin(kx<) sin(k(L − x>)) / (T k sin kL)、x = x' = L/4、kL = π w。L = T = 1。
  let kL = calc.pi * w
  calc.sin(kL / 4) * calc.sin(3 * kL / 4) / (kL * calc.sin(kL))
}
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 10.0
  xy-axes(x0: 0, x1: 1, y0: 0, y1: 0.28, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.1, 0.2), xl: [$x \/ L$], yl: [$G \/ (L \/ T)$])
  line((0, 0), (0.5 * sx, 0.25 * sy), (sx, 0), stroke: (paint: c.line, thickness: 3pt))
  fplot(xx => gser(xx, 1), 0, 1, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(xx => gser(xx, 3), 0, 1, sx: sx, sy: sy, n: 120, stroke: 1.1pt + c.blue)
  content((0.5 * sx, 0.25 * sy + 0.1), anchor: "south", lab(size: 8pt)[$G(x, L \/ 2)$])
  content((0.22 * sx, 0.055 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[1項])
  content((0.78 * sx, 0.18 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[2項])
})
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.55
  xy-axes(x0: 0, x1: 3.6, y0: 0, y1: 4.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (), xl: [$omega \/ omega_1$], yl: [応答])
  for (a0, b0) in ((0.00001, 0.872866), (1.076941, 1.899895), (2.091178, 2.969178), (3.033365, 3.6)) {
    fplot(w => calc.abs(gom(w)) * 8, a0, b0, sx: sx, sy: sy, n: 120, stroke: 1.1pt + c.blue)
  }
  for w in (1, 2, 3) {
    line((w * sx, 0), (w * sx, 4.2 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
})
#let fig8 = grid(columns: (1fr, 1fr), column-gutter: 10pt, row-gutter: 6pt, align: center + bottom,
  fig81, fig82,
  lab(size: 8pt)[(a) $G(x, L \/ 2)$ と固有関数の和], lab(size: 8pt)[(b) 揺すった弦の応答（$x = x' = L \/ 4$）],
)

#opener(no: 8, title: [固有関数展開], subtitle: [固有関数の組が「足りている」ことを使うと、源のある問題は、係数ごとの簡単な式に分かれる])

#goals(time: [80〜100分],
  [スツルム-リウヴィル問題の固有関数で関数を展開し（#strong[固有関数展開]）、係数を重みつきの内積で求め、完全性をデルタ関数の形で書ける],
  [源のある問題を展開で解き、グリーン関数を固有関数の和で書いて、第5節のグリーン関数と一致することを確かめられる],
  [揺すった弦の応答が基準振動の角振動数で大きくなること（共鳴）と、時間を含む問題のグリーン関数を、展開から説明できる],
)

#prereq[第2節（スツルム-リウヴィル問題）、第5節（グリーン関数）、第10巻第4節（パーセバルの等式とその和）、第26巻第2節（拡散方程式の変数分離）]

#part[なぜこれが必要？]

第2節で、スツルム-リウヴィル問題の固有関数は、重みつきの内積で直交することを示しました。この節では、もう1つの性質「固有関数の組は足りている（完全である）」を使います。足りていれば、どんな関数も固有関数の和で書けます。

そうすると、源のある問題が、係数ごとのかけ算と割り算に変わります。行列で言えば、固有ベクトルを基底にとると行列が対角になり、逆行列がすぐ求まることに当たります。

その結果、グリーン関数を固有関数の和で書けて、第5節の形や、共鳴が、別の角度から見えてきます。

#recall(src: [第2節、第5節、第10巻第4節、第26巻第2節])[
  - スツルム-リウヴィル問題（第2節）：$(p y')' + q y + lambda w y = 0$ を、次の演算子で $cal(L) y = lambda y$ と書きます。違う固有値の固有関数は、$chevron.l f, g chevron.r_w = integral overline(f) g w dif x$ で直交します。
    $ cal(L) = -1 / w ((upright(d)) / (upright(d) x) p (upright(d)) / (upright(d) x) + q) $
  - グリーン関数（第5節）：両端を止めた弦（$T u'' = -f$）のグリーン関数は、$x <= x'$ で $x (L - x') \/ (T L)$、$x >= x'$ で $x' (L - x) \/ (T L)$ でした。
  - パーセバルの等式とその和（第10巻第4節）：フーリエ級数の部分和との差の2乗の積分は、項を増やすと0に近づきます。その結果として、$sum_(n = 1)^infinity 1 \/ n^2 = pi^2 \/ 6$、$1 + 1 \/ 3^2 + 1 \/ 5^2 + dots = pi^2 \/ 8$ でした。
  - 拡散方程式の変数分離（第26巻第2節）：両端を0に保った長さ $L$ の棒の温度は、$sin(n pi x \/ L)$ の成分ごとに $ee^(-D (n pi \/ L)^2 t)$ で小さくなります。
]

#part[固有関数で展開する]

#step(1, [係数を内積で取り出す])[
  スツルム-リウヴィル問題の固有値を小さい順に $lambda_1 < lambda_2 < dots$、固有関数を $phi_1, phi_2, dots$（実数の関数）とし、$N_n = chevron.l phi_n, phi_n chevron.r_w$ と書きます。

  関数 $f$ が $f = sum_n c_n phi_n$ と書けたとすると、両辺に $phi_m w$ をかけて積分すれば、直交性で $n = m$ の項だけが残るので
  $ c_m = (chevron.l phi_m, f chevron.r_w) / N_m = 1 / N_m integral_a^b phi_m (x) f(x) w(x) dif x $
  です。フーリエ級数の係数の式と同じ形です。
]

#theorem(title: [定理　固有関数の完全性])[
  有限の区間のスツルム-リウヴィル問題で、両端まで含めて $p > 0$、$w > 0$ で、$p$、$p'$、$q$、$w$ が連続なら、第2節に並べた端の条件のもとでの固有関数の組は、#strong[完全]です。

  つまり、$integral f^2 w dif x$ が有限などんな $f$ についても、ステップ1の係数による部分和 $S_N = sum_(n = 1)^N c_n phi_n$ が
  $ integral_a^b (f - S_N)^2 w dif x -> 0 quad (N -> infinity) $
  を満たします。端で $p=0$ になるルジャンドルやベッセルの問題でも、この巻の境界条件のもとで完全性が成り立ちます。これらは知られた事実で、この巻では証明しません。フーリエ級数でも、第10巻第4節で知られた事実として使いました。
]

#definition(title: [定義　固有関数展開])[
  完全な固有関数の組で、関数を $f = sum_n c_n phi_n$（$c_n = chevron.l phi_n, f chevron.r_w \/ N_n$）と書くことを、#strong[固有関数展開]（eigenfunction expansion）と呼びます。
]

#step(2, [完全性を、デルタ関数で書く])[
  ステップ1の $c_n$ を展開の式に入れ、和と積分の順を入れかえると
  $ f(x) = sum_n (phi_n (x)) / N_n integral_a^b phi_n (x') f(x') w(x') dif x' = integral_a^b (sum_n (phi_n (x) phi_n (x')) / N_n) w(x') f(x') dif x' $
  です。どんな $f$ でもこれが成り立つので、かっこの中に $w(x')$ をかけたものは、$delta(x - x')$ のはたらきをしています。
  $ sum_n (phi_n (x) phi_n (x')) / N_n = (delta(x - x')) / (w(x')) $
  これを、完全性の関係と呼びます。両端を止めた弦（$phi_n = sin(n pi x \/ L)$、$w = 1$、$N_n = L \/ 2$）では、$(2 \/ L) sum sin(n pi x \/ L) sin(n pi x' \/ L) = delta(x - x')$ です。
]

#part[源のある問題を展開で解く]

#step(3, [係数ごとの割り算になる])[
  源 $F(x)$ のある問題
  $ -(p u')' - q u - lambda w u = F(x) $
  を、固有関数と同じ境界の条件で解きます。$lambda$ は、どの固有値とも違う定数です。左辺は $w (cal(L) - lambda) u$ と書けるので、$u = sum a_n phi_n$ とおくと、$cal(L) phi_n = lambda_n phi_n$ から
  $ sum_n a_n (lambda_n - lambda) w phi_n = F $
  です。両辺に $phi_m$ をかけて積分すると、左辺は直交性で $a_m (lambda_m - lambda) N_m$ だけが残り
  $ a_m = 1 / (N_m (lambda_m - lambda)) integral_a^b phi_m (x') F(x') dif x' $
  です。行列で言えば、固有ベクトルの基底では $cal(L) - lambda$ が対角になり、その逆は、対角の成分 $lambda_m - lambda$ で割ることです。
]

#step(4, [グリーン関数を、固有関数の和で書く])[
  $a_m$ を $u = sum a_m phi_m$ に戻し、和と積分の順を入れかえると、$u(x) = integral G(x, x') F(x') dif x'$ の形で
  $ G(x, x') = sum_n (phi_n (x) phi_n (x')) / (N_n (lambda_n - lambda)) $
  です。$x$ と $x'$ を入れかえても同じで、第5節の相反性が、形から見えます。$cal(L) - lambda$ を作用させると、各項の分母の $lambda_n - lambda$ が消えて、ステップ2の完全性の関係から $w (cal(L) - lambda) G = delta(x - x')$ になります。
]

#example("read-14",split:false,title: [弦のグリーン関数を、固有関数の和で確かめる])[
  両端を止めた弦 $-T u'' = f$ は、$p = T$、$q = 0$、$w = 1$、$lambda = 0$ の場合です。固有関数は $phi_n = sin(n pi x \/ L)$、固有値は $lambda_n = T (n pi \/ L)^2$、$N_n = L \/ 2$ なので
  $ G(x, x') = sum_(n = 1)^infinity (2 \/ L) / (T (n pi \/ L)^2) sin (n pi x) / L sin (n pi x') / L = (2 L) / (T pi^2) sum_(n = 1)^infinity 1 / n^2 sin (n pi x) / L sin (n pi x') / L $
  です。真ん中 $x = x' = L \/ 2$ では、$sin^2 (n pi \/ 2)$ は $n$ が奇数で1、偶数で0なので
  $ G(L / 2, L / 2) = (2 L) / (T pi^2) (1 + 1 / 3^2 + 1 / 5^2 + dots) = (2 L) / (T pi^2) times pi^2 / 8 = L / (4 T) $
  で、第5節の $G(L \/ 2, L \/ 2) = L \/ (4 T)$ と一致します。項は $1 \/ n^2$ で小さくなるので、初めの数項で三角形の形にかなり近づきます（図8.1 (a)）。
]

#part[揺すった弦と共鳴]

#step(5, [基準振動の角振動数で、応答が大きくなる])[
  線密度 $rho$ の弦を、長さあたり $F(x) cos omega t$ の力で揺すります。運動方程式は、第11巻第2節の弦の式に、第5節と同じく力の項を足した
  $ rho (partial^2 u) / (partial t^2) = T (partial^2 u) / (partial x^2) + F(x) cos omega t $
  です。$u = U(x) cos omega t$ を代入し、$cos omega t$ の係数を比べると
  $ -T U'' - rho omega^2 U = F(x) $
  です。$p = T$、$w = rho$、$lambda = omega^2$ の場合で、固有値は基準振動の角振動数の2乗、$N_n = rho L \/ 2$ です。$omega_n^2 = (T \/ rho)(n pi \/ L)^2$ なので、ステップ4から
  $ G_omega (x, x') = (2 / (rho L)) sum_(n = 1)^infinity (sin(n pi x \/ L) sin(n pi x' \/ L)) / (omega_n^2 - omega^2) $
  で、$omega$ が基準振動の角振動数 $omega_n$ に近づくと、その項の分母が0に近づき、応答が大きくなります（図8.1 (b)）。

  これが共鳴です。ただし、押す点 $x'$ がモード $n$ の節（$sin(n pi x' \/ L) = 0$）なら、その項は0で、そのモードは共鳴しません。
]

#zu("8.1", fig8, [(a) 両端を止めた弦の中央を押したときのグリーン関数が灰色の太線です。橙の破線は $n=1$ の項、青は $n=1,3$ の和です。(b) $L \/ 4$ を揺すったときの同じ点の応答は、角振動数 $omega_1,omega_2,omega_3$ の近くで大きくなります。左端は静止した弦の値です。])

#step(6, [時間を含む問題のグリーン関数])[
  同じ考え方は、初めの状態から時間とともに変わる問題にも使えます。両端を0に保った棒の拡散方程式 $partial u \/ partial t = D partial^2 u \/ partial x^2$ で、時刻0に点 $x'$ に熱を集めた初めの状態 $delta(x - x')$ を、完全性の関係で $(2 \/ L) sum sin(n pi x \/ L) sin(n pi x' \/ L)$ と展開します。

  各成分は $ee^(-D (n pi \/ L)^2 t)$ で小さくなる（第26巻第2節）ので
  $ G(x, x', t) = 2 / L sum_(n = 1)^infinity sin (n pi x) / L sin (n pi x') / L dot ee^(-D (n pi \/ L)^2 t) quad (t > 0) $
  です。一般の初めの温度 $f$ からの解は、$u(x, t) = integral_0^L G(x, x', t) f(x') dif x'$ です。
]

#stuck[
  #qa(
    [固有関数が限りなく多くあれば、いつでも「足りている」のですか。],
    [いいえ。たとえば、両端を止めた弦の固有関数から $sin(pi x \/ L)$ を1つ除いた組も、限りなく多くの関数を含みますが、足りていません。除いた $sin(pi x \/ L)$ 自身は、残りのどれとも直交するので、残りの和では書けないからです。完全かどうかは数の多さでは決まらず、定理として示す必要があります。],
  )
  #qa(
    [$lambda$ が、ちょうど固有値 $lambda_m$ に等しいときはどうなりますか。],
    [ステップ3の $a_m (lambda_m - lambda) N_m = integral phi_m F dif x'$ の左辺が0になります。右辺が0でなければ、解はありません。右辺も0（源が $phi_m$ と直交する）なら、$a_m$ は何でもよく、解は1つに決まりません。弦では、基準振動の角振動数でちょうど揺すると、減衰がない限り振れ幅が限りなく大きくなることに当たります。],
  )
]

#readeq[
  - #strong[意味]：ステップ4の $G$ は、源の $phi_n$ 成分を $1 \/ (lambda_n - lambda)$ 倍して応答にします。
  - #strong[符号]：$lambda < lambda_1$ なら分母は正で、弦なら、押した点が押した向きにずれます。
  - #strong[単位]：弦では $N_n$ が m、$lambda_n$ が N/m² なので、$G$ は m/N です。
  - #strong[確かめ]：$lambda = 0$ の弦では、#study-ref("read-14")[解説例「弦のグリーン関数を、固有関数の和で確かめる」]で第5節の $G$ に戻りました。
]

#misread[
  「固有関数展開の級数は、どの点でも、もとの関数の値に収束する」は誤りです。完全性が保証するのは、2乗の積分の意味で差が0に近づくことです。

  もとの関数の値が飛ぶ点では、フーリエ級数と同じく、級数は飛びの前後の平均に近づき、そのまわりではギブス現象が残ります（第10巻第4節）。

  ただし、グリーン関数のように、区分的になめらかにつながり、端でも固有関数と同じ条件（弦なら両端で0）を満たす関数では、級数は各点でも収束します。
]

#summary[固有関数は完全で、$f = sum c_n phi_n$、$c_n = chevron.l phi_n, f chevron.r_w \/ N_n$ と展開できます。\ グリーン関数は $sum phi_n (x) phi_n (x') \/ (N_n (lambda_n - lambda))$ で、$lambda -> lambda_n$ で共鳴します。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  温度は $partial u \/ partial t=D partial^2 u \/ partial x^2$、$D>0$ に従います。重みは1で、$N_n=integral_0^L phi_n^2 dif x$、初めの温度は $G(x,x',0)=delta(x-x')$ とします。
  断熱した長さ $L$ の棒（両端で $u' = 0$）の固有関数は、$cos(n pi x \/ L)$（$n = 0, 1, 2, dots$）です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$N_n$ を求め、完全性の関係 $1 \/ L + (2 \/ L) sum_(n >= 1) cos(n pi x \/ L) cos(n pi x' \/ L) = delta(x - x')$ になることを確かめなさい。],
    [(2)　拡散方程式のグリーン関数 $G(x, x', t)$ を書き、$integral_0^L G dif x = 1$ がどの時刻でも成り立つことを示しなさい。それは、断熱した棒のどんな性質を表していますか。],
  )
]

#exercise("s8.2", [8.2])[
  両端を止めた長さ $L$、張力 $T$、線密度 $rho$ の弦を角振動数 $omega>0$ で揺すります。$-T G''_omega-rho omega^2 G_omega=delta(x-x')$、$k = omega sqrt(rho \/ T)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$G_omega$ は $x=x'$ で連続です。微分方程式をこの点の前後で積分し、$x < x'$ と $x > x'$ の解をつなぎ、$x <= x'$ で次の式を導きなさい。
    $ G_omega (x, x') = (sin k x sin k (L - x')) / (T k sin k L) $],
    [(2)　(1) の式の分母が0になる $omega$ が、基準振動の角振動数 $omega_n=(n pi \/ L)sqrt(T \/ rho)$ と一致することを確かめなさい。],
    [(3)　$omega -> 0$ で、(1) の式が静止した弦の $G(x,x')=x(L-x') \/ (T L)$ に戻ることを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  両端を止めた長さ $L$、張力 $T$ の弦で、$-T G''=delta(x-x')$ とします。重み1の固有関数展開 $G(x,x)=(2L \/ (T pi^2)) sum_(n=1)^infinity sin^2 (n pi x \/ L) \/ n^2$ を使って、$G(L \/ 4, L \/ 4)$ を求め、第5節の式の値 $3 L \/ (16 T)$ と比べなさい。次の2つを使いなさい。
  - $sin^2 (n pi \/ 4)$ は、$n = 1, 2, 3, 4$ で $1 \/ 2$、$1$、$1 \/ 2$、$0$ をとり、これをくり返す
  - $1 + 1 \/ 3^2 + 1 \/ 5^2 + dots = pi^2 \/ 8$
]

#deepdive[
  量子力学では、エネルギーの固有関数で波動関数を展開すると、各成分は $ee^(-ii E_n t \/ ℏ)$ で回り、時間の変化がすぐに書けます（第38巻第8節「重ね合わせと時間発展」）。

  完全性の関係は、量子力学では $sum_n |n chevron.r chevron.l n| = 1$ と書かれ、演算子を固有値と射影に分ける式になります（第40巻第5節「スペクトル分解」）。

  弦の区間を限りなく長くすると、固有値は連続になり、和は積分に、展開はフーリエ変換に変わります（第4節の振動子のように、限りない区間でも固有値がとびとびのままの問題もあります）。

  第7節で、ラプラシアンの固有関数 $ee^(ii bold(k) dot bold(r))$ で展開したのは、その例です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([固有関数展開の係数を内積で求め、完全性をデルタ関数の形で書ける], [ステップ1・2、定理、定義、よくある誤解、手が止まりやすいところ、確認問題8.1]),
  ([源のある問題を展開で解き、グリーン関数を固有関数の和で書いて、第5節の形と比べられる], [ステップ3・4、#study-ref("read-14")[解説例「弦のグリーン関数を、固有関数の和で確かめる」]、図8.1、確認問題8.3]),
  ([共鳴と、時間を含む問題のグリーン関数を、展開から説明できる], [ステップ5・6、図8.1、手が止まりやすいところ、確認問題8.1・8.2]),
)

#nextsec([第28巻　放射])[
  次の巻では、第7節の遅延グリーン関数を電磁気のポテンシャルに使います。振動する電荷が出す電磁波を求め、加速する電荷は必ず光を出すという結論を導きます。
]
]
