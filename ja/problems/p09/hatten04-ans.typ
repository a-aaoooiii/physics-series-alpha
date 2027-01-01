#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：N = 12 の列の X_n。上：θ = 36°（ω ≈ 0.62√(k/m)）、下：ω² = 9k/(2m)（e^η = 2、ω ≈ 2.12√(k/m)）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let N = 12
  let sx = 0.66
  let sy = 0.68
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(oy, X, ttl) = {
    line((-0.3, oy), (13 * sx + 0.35, oy), stroke: st)
    for k in (1, -1) {
      line((-0.36, oy + k * sy), (-0.24, oy + k * sy), stroke: st)
      content((-0.42, oy + k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, if k == 1 [$a$] else [$-a$]))
    }
    line((-0.3, oy - 1.12 * sy), (-0.3, oy + 1.2 * sy), stroke: st)
    for n in range(N + 2) {
      let y = X(n) * sy
      let col = if n == 0 { c.orange } else if n == N + 1 { c.ink } else { c.blue }
      line((n * sx, oy), (n * sx, oy + y), stroke: (paint: col, thickness: 1.2pt))
      if n == N + 1 { line((n * sx, oy - 0.22), (n * sx, oy + 0.22), stroke: (paint: c.ink, thickness: 1.4pt)) }
      else { circle((n * sx, oy + y), radius: 0.075, fill: col, stroke: none) }
    }
    content((13 * sx + 0.5, oy + 0.75 * sy), anchor: "west", lab(size: 8.5pt, al: left, ttl))
  }
  let th = 36deg
  panel(0, n => calc.sin((N + 1 - n) * th) / calc.sin((N + 1) * th), [$omega approx 0.62 sqrt(k \/ m)$ \ 奥まで届く])
  let e = calc.ln(2)
  panel(-2.05, n => (if calc.rem(n, 2) == 0 { 1 } else { -1 }) * calc.sinh((N + 1 - n) * e) / calc.sinh((N + 1) * e), [$omega approx 2.12 sqrt(k \/ m)$ \ しみこんで消える])
  for (n, t) in ((0, [左端]), (1, [1]), (2, [2]), (6, [6]), (12, [12]), (13, [壁])) {
    content((n * sx, -2.05 - 1.2 * sy), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([4], level: "hatten", title: [列の端をゆさぶる：届くゆれと、しみこんで消えるゆれ], aim: [となりどうしの関係式を、右端の条件に合う形で解き、左端で大きさを決めること。最大の角振動数をこえると、解の形が振動から指数関数に変わることを、式と、力の限りの両方から理解すること。], fuda: "9-9, 9-10, 2-7", back: [第9節の正弦関数の形と端の条件、第10節の力と基準振動の形の内積・共鳴、第2巻第7節の双曲線関数])[
  #plan[
    運動方程式に $x_n = X_n cos omega t$ を入れると、時刻が消えて、となりどうしの $X$ の関係式になります。(1) も (2) も、この1本の式を、「右端の壁で0」「左端で $a$」という2つの条件のもとで解きます。右端から数えると、壁の条件がはじめから満たされる形を選べます。

    (2) では、関係式の係数が $-2$ より小さくなり、三角関数では書けません。符号が1つごとに入れかわることを先に取り出すと、(1) の三角関数を双曲線関数に替えた形で解けます。(3) は、振幅が最大のおもりに注目して、必要な力とばねの出せる力を比べます。
  ]
  #solve[
    #strong[(1)]　#strong[となりどうしの関係式]。$n$ 番目のおもりは、両どなりのばねから力を受けるので、運動方程式は
    $ m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1)) quad (n = 1, 2, dots, N) $
    です。$x_0 = a cos omega t$ と、壁の $x_(N + 1) = 0$ も、この式の中で使います。$x_n = X_n cos omega t$ を入れ、$cos omega t$ と $k$ で割って整理すると
    $ X_(n + 1) + X_(n - 1) = (2 - (m omega^2) / k) X_n, quad X_0 = a, quad X_(N + 1) = 0 $
    となります。$omega = 2 sqrt(k \/ m) sin(theta \/ 2)$ なら $m omega^2 \/ k = 4 sin^2 (theta \/ 2) = 2 - 2 cos theta$ なので、右辺の係数は $2 cos theta$ です。

    #strong[右端の条件に合う形]。この係数を見て、加法定理から出る次の式を思い出します（$p$ はどんな数でもかまいません）。
    $ sin (p + 1) theta + sin (p - 1) theta = 2 cos theta sin p theta $
    関係式と同じ形です。$p = N + 1 - n$ とおくと、$sin (N + 1 - n) theta$ は関係式を満たし、しかも $n = N + 1$ で0になります。

    右端の $X_(N + 1) = 0$ と $X_N$ の値を決めると、関係式から $X_(N - 1)$、$X_(N - 2)$、… が順に1つずつ決まります。したがって、右端の条件に合う解は、この形の定数倍だけです。$X_n = C sin (N + 1 - n) theta$ とおき、$X_0 = a$ から $C$ を決めます。
    $ X_n = a (sin (N + 1 - n) theta) / (sin (N + 1) theta) $

    #strong[共鳴]。分母が0に近づくと、分子が0に近づかないおもりの振幅は、限りなく大きくなります。$0 < theta < pi$ で $sin (N + 1) theta = 0$ となるのは
    $ theta = (j pi) / (N + 1) quad (j = 1, 2, dots, N) $
    のときです。このとき、おもり1の分子は $sin N theta = sin (j pi - theta) = plus.minus sin theta$ で0でないので、たしかに共鳴が起こります。

    両端を固定した列の基準振動は、右の壁で0になる条件から、これとまったく同じ $theta$ に決まります（形は $x_n = sin n theta$）。$omega$ と $theta$ の関係も同じなので、角振動数は $N$ 個ともすべて一致します。

    #strong[一致する理由]。左端を動かす影響が入るのは、おもり1の式だけです。
    $ m x''_1 = k (x_2 - 2 x_1) + k a cos omega t $
    右辺の第1項は、左端が壁に固定された列で、おもり1が受ける力と同じです。つまり、左端を $a cos omega t$ と動かすことは、両端を固定した列のおもり1だけを、力 $k a cos omega t$ で押すことと同じです。

    連成系は、力と形の内積が0でない基準振動の角振動数で共鳴します。ここでの力は $(k a, 0, dots, 0)$ なので、内積は形の1番目の成分 $sin (j pi \/ (N + 1))$ に比例します。$j = 1$ から $N$ まで、これが0になることはないので、$N$ 個の基準振動がすべて共鳴します。

    #kotae[$X_n = a sin (N + 1 - n) theta \/ sin (N + 1) theta$。共鳴は $theta = j pi \/ (N + 1)$（$j = 1, dots, N$）。\ 端を動かすことは、両端を固定した列のおもり1を、力 $k a cos omega t$ で押すことと同じ。]

    #strong[(2)]　#strong[符号を取り出す]。$cosh$ の定義から、$4 cosh^2 (eta \/ 2)$ は $upright(e)^(eta \/ 2) + upright(e)^(-eta \/ 2)$ の2乗です。展開すると $upright(e)^eta + 2 + upright(e)^(-eta)$、つまり $2 + 2 cosh eta$ です。したがって
    $ (m omega^2) / k = 4 cosh^2 eta / 2 = 2 + 2 cosh eta $
    なので、関係式は次のようになります。
    $ X_(n + 1) + X_(n - 1) = -2 cosh eta dot X_n $
    右辺にマイナスがつくので、$X_n$ は1つごとに符号が入れかわりそうです。そこで $X_n = (-1)^n Y_n$ とおき、両辺を $(-1)^(n + 1)$ で割ると、マイナスが消えます。
    $ Y_(n + 1) + Y_(n - 1) = 2 cosh eta dot Y_n $

    #strong[形と大きさ]。(1) で使った三角関数の式にあたるものを作ります。$2 cosh eta$ と $2 sinh p eta$ を定義の指数関数で書き、かけて展開すると
    $ (upright(e)^eta + upright(e)^(-eta))(upright(e)^(p eta) - upright(e)^(-p eta)) = (upright(e)^((p + 1) eta) - upright(e)^(-(p + 1) eta)) + (upright(e)^((p - 1) eta) - upright(e)^(-(p - 1) eta)) $
    です。両辺を2で割ると、関係式と同じ形になります。
    $ sinh (p + 1) eta + sinh (p - 1) eta = 2 cosh eta sinh p eta $
    (1) と同じように $p = N + 1 - n$ とおくと、右端で0になる解は $Y_n = C sinh (N + 1 - n) eta$ です。$Y_0 = X_0 = a$ から $C$ を決めます。
    $ X_n = (-1)^n a (sinh (N + 1 - n) eta) / (sinh (N + 1) eta) $

    $eta > 0$ なら、分母の $sinh (N + 1) eta$ は正で、0になりません。どんな $omega > 2 sqrt(k \/ m)$ でも振幅は決まった大きさなので、共鳴は起こりません。両端を固定した列には、角振動数が $2 sqrt(k \/ m)$ をこえる基準振動がないので、(1) の理由とも合っています。

    #strong[長い列]。$sinh$ を指数関数で書き、分子と分母を $upright(e)^((N + 1) eta) \/ 2$ で割ると
    $ abs(X_n) = a upright(e)^(-n eta) (1 - upright(e)^(-2 (N + 1 - n) eta)) / (1 - upright(e)^(-2 (N + 1) eta)) $
    です。壁までのおもりが十分に多ければ、最後の分数は1とみなせるので、$abs(X_n)$ はほぼ $a upright(e)^(-n eta)$ です。

    $omega^2 = 9 k \/ (2 m)$ なら $m omega^2 \/ k = 9 \/ 2 = 2 + 2 cosh eta$ で、$cosh eta = 5 \/ 4$ です。$u = upright(e)^eta$ とおくと $u + 1 \/ u = 5 \/ 2$、つまり
    $ 2 u^2 - 5 u + 2 = (2 u - 1)(u - 2) = 0 $
    です。$eta > 0$ なので $u > 1$ で、$upright(e)^eta = 2$ です。となりへ1つ移るごとに、振幅はちょうど半分になります。
    $ X_n approx a (-1 / 2)^n $
    $2^9 = 512$、$2^10 = 1024$ なので、$a \/ 1000$ より小さくなるのは10番目のおもりからです（図2の下）。

    #kotae[$X_n = (-1)^n a sinh (N + 1 - n) eta \/ sinh (N + 1) eta$。\ 分母は0にならないので、共鳴は起こらない。長い列では $X_n approx a (-1 \/ 2)^n$ で、10番目のおもりから。]

    #zu([2], fig2, [$N = 12$ の列の $X_n$。列の向きのずれを、縦に描いた。上：$theta = 36 degree$ では、ゆれが壁の近くまで届く。下：$omega^2 = 9 k \/ (2 m)$ では、となりと逆向きに動きながら、1つごとに半分になって消える。])

    #strong[(3)]　振幅 $abs(X_n)$ で角振動数 $omega$ の単振動をするには、力の大きさの最大が $m omega^2 abs(X_n)$ でなければなりません。この力は両どなりのばねが出します。運動方程式に $x_n = X_n cos omega t$ を入れて両辺の大きさをとり、和の絶対値は絶対値の和以下であることを使います。
    $ m omega^2 abs(X_n) = k abs(X_(n + 1) - 2 X_n + X_(n - 1)) <= k (abs(X_(n + 1)) + 2 abs(X_n) + abs(X_(n - 1))) $

    $abs(X_0)$ から $abs(X_(N + 1))$ までの中で、いちばん大きい値を $B$ とします。$abs(X_0) = a$ なので、$B > 0$ です。もし、おもりのどれか（$1 <= n <= N$）の振幅が $B$ だとすると、両どなりの振幅も $B$ 以下なので
    $ m omega^2 B <= k (B + 2 B + B) = 4 k B, quad "つまり" quad omega^2 <= (4 k) / m $
    となります。これは $omega > 2 sqrt(k \/ m)$ と合いません。したがって、どのおもりの振幅も $B$ より小さく、右端の壁は動かないので、$B$ になるのは左端だけです。

    言葉で言うと、次のとおりです。となりも同じ振幅 $B$ で、しかも逆向きに動くとき、1本のばねの伸びは $2 B$ で、2本を合わせた力 $4 k B$ が、おもりを引きもどせる力の限りです。$omega$ が $2 sqrt(k \/ m)$ をこえると、これでは足りません。おもりが振動できるのは、どちらかのとなりが自分より大きく動いて、もっと強く引いてくれるときだけです。それをたどっていくと、必ず、手で動かしている左端に行き着きます。

    #kotae[振幅が最大のおもりがあるとすると、必要な力 $m omega^2 B > 4 k B$ が、2本のばねの出せる力の限り $4 k B$ をこえてしまう。だから、振幅が最大なのは、手で動かしている左端だけ。]
  ]
  #verify(
    unit: [$m omega^2 \/ k$ は kg·(1/s²) ÷ (N/m) で、単位がありません。$theta$ と $eta$ も単位のない数で、$X_n$ は $a$ と同じ長さの単位です。(3) の $m omega^2 B$ と $4 k B$ は、どちらも N です。],
    limit: [$omega -> 0$（$theta -> 0$）では $X_n -> a (N + 1 - n) \/ (N + 1)$ で、すべてのばねが同じだけ縮む、静かに押したときのずれになります。$omega$ を下と上から $2 sqrt(k \/ m)$ に近づけると、(1) と (2) の式は、どちらも $(-1)^n a (N + 1 - n) \/ (N + 1)$ に近づいてつながります。],
    number: [$N = 1$、$omega^2 = 9 k \/ (2 m)$ のとき、おもり1つの式 $-m omega^2 X_1 = k (a - 2 X_1)$ を直接解くと、$X_1 = a \/ (2 - 9 \/ 2) = -0.4 a$ です。(2) の式でも、$sinh 2 eta = 2 cosh eta sinh eta$（解き方の式で $p = 1$）から $-a \/ (2 cosh eta) = -0.4 a$ で一致します。],
  )
  #pitfall[
    #slip([(1) で、左端の条件だけを見て $X_n = a cos n theta$ とする], [関係式も $X_0 = a$ も満たしますが、壁の条件 $X_(N + 1) = 0$ を満たしません。], [$N = 1$ で $omega -> 0$ とすると $X_1 = a$ になります。ゆっくり動かせば、2本のばねが同じだけ縮むので、本当は $a \/ 2$ です。])
    #slip([(2) で、$sin (theta \/ 2) > 1$ となる角はないから、おもりは動かないとする], [見つからないのは三角関数の形の解です。関係式そのものは、どんな $omega$ でも順に解けます。], [$N = 1$ で直接解くと $X_1 = -0.4 a$ で、0ではありません。])
    #slip([(2) で、符号 $(-1)^n$ を落とす], [関係式の右辺のマイナスを忘れています。], [$N = 1$ で $+0.4 a$ となり、共鳴より速く動かすと逆向きにゆれるという、強制振動の性質と合いません。])
  ]
  #further[
    決まった角振動数を境に、波が奥まで進めずに消えることは、ほかの場所でも起こります。金属の管の中の電波では、逆に、低いほうの波が入れません（第24巻第8節「導波管」）。結晶の中の原子の列では、$2 sqrt(k \/ m)$ が振動の角振動数の上限になります（第52巻第5節「格子振動」）。
  ]
]
