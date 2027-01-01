#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：f = (sin x/x)²（青）と、読み取った値 f(nπ/2)（赤い点）、n = −1, 0, 1 の山 f(x_n) sin 2(x − x_n)/(2(x − x_n))（橙・緑の破線）
#let snc(u) = if calc.abs(u) < 1e-6 { 1 } else { calc.sin(u) / u }
#let fsq(x) = calc.pow(snc(x), 2)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.98
  let sy = 2.7
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = calc.pi
  line((-5.6 * sx, 0), (5.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75), (0, 1.22 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // それぞれの山
  fplot(x => snc(2 * x), -5.4, 5.4, sx: sx, sy: sy, n: 240, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(x => fsq(P / 2) * snc(2 * (x - P / 2)), -5.4, 5.4, sx: sx, sy: sy, n: 240, stroke: (paint: c.green, thickness: 1pt, dash: "dotted"))
  fplot(x => fsq(P / 2) * snc(2 * (x + P / 2)), -5.4, 5.4, sx: sx, sy: sy, n: 240, stroke: (paint: c.green, thickness: 1pt, dash: "dotted"))
  // f
  fplot(fsq, -5.4, 5.4, sx: sx, sy: sy, n: 240, stroke: (paint: c.blue, thickness: 1.4pt))
  for n in range(-3, 4) {
    circle((n * P / 2 * sx, fsq(n * P / 2) * sy), radius: 0.075, fill: c.red, stroke: none)
  }
  for (n, tx) in ((-2, [$x_(-2)$]), (-1, [$x_(-1)$]), (1, [$x_1$]), (2, [$x_2$])) {
    line((n * P / 2 * sx, -0.06), (n * P / 2 * sx, 0.06), stroke: st)
    content((n * P / 2 * sx, -0.74), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
    line((n * P / 2 * sx, -0.1), (n * P / 2 * sx, -0.7), stroke: (paint: c.line, thickness: 0.4pt))
  }
  content((-0.1, sy + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$1$])
  line((0.62 * sx, fsq(0.62) * sy), (1.7 * sx, 0.93 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.75 * sx, 0.93 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$f(x) = (sin x \/ x)^2$])
  line((1.97 * sx, fsq(P / 2) * snc(2 * (1.97 - P / 2)) * sy), (2.7 * sx, 0.56 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((2.75 * sx, 0.56 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$n = 1$ の山])
  line((-0.95 * sx, snc(1.9) * sy), (-2.0 * sx, 0.8 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((-2.05 * sx, 0.8 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$n = 0$ の山])
})

// 図2：25 μs ごとの読み取り（赤い点）の上で、30 kHz（橙の破線）と 10 kHz（青）が同じ値になる
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.046
  let sy = 0.9
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (212 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15), (0, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((212 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（μs）])
  fplot(t => calc.cos(2 * calc.pi * 0.03 * t), 0, 203, sx: sx, sy: sy, n: 420, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  fplot(t => calc.cos(2 * calc.pi * 0.01 * t), 0, 203, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  for n in range(0, 9) {
    circle((25 * n * sx, calc.cos(2 * calc.pi * 0.25 * n) * sy), radius: 0.08, fill: c.red, stroke: none)
  }
  for k in (50, 100, 150, 200) {
    line((k * sx, -1.05), (k * sx, -1.15), stroke: st)
    content((k * sx, -1.22), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
})

#solution([3], level: "hatten", title: [とびとびの値から、全体を取り戻す], aim: [限られた範囲だけにある波数の分布を、周期関数とみてフーリエ級数に分けること。とびとびの値だけで足りる条件と、読み取りの間隔が広すぎるときに起こることを説明すること。], fuda: "10-3, 10-4, 10-5, 10-9", back: [第3節の複素フーリエ級数と「$N$ 個の点では区別できない形」、第4節のパーセバルの等式、第5節の逆変換、第9節の四角い山どうしの畳み込み])[
  #plan[
    ふつうは、周期のある $x$ の関数を、とびとびの波数に分けます。ここでは、役を入れかえます。$tilde(f)(k)$ は、長さ $2 K$ の区間だけにある関数です。これを $k$ の側でくり返せば、周期 $2 K$ の関数になり、フーリエ級数に分けられます。

    その係数を求める積分は、逆変換の式と同じ形です。だから係数は、とびとびの点での $f$ の値になります。

    (2) は、この級数の $k = 0$ での値と、パーセバルの等式を読むだけです。(3) は、点 $x_n$ の上では $K x_n = n pi$ となることを使います。
  ]
  #solve[
    #strong[(1)]　$-K <= k <= K$ での $tilde(f)(k)$ を、周期 $2 K$ でくり返した関数を $F(k)$ とします。両端で $tilde(f)(plus.minus K) = 0$ なので、$F$ はつなぎ目でも連続です。$F$ は連続で区分的になめらかなので、複素フーリエ級数は、どの $k$ でも $F(k)$ に等しくなります。

    周期 $2 L$ の $x$ の関数では、波数が $n pi \/ L$ でした。いまは変数が $k$ で、周期が $2 K$ なので、代わりに $n pi \/ K = x_n$ が並びます。係数を $C_n$ とすると
    $ F(k) = sum_(n = -infinity)^infinity C_n upright(e)^(ii x_n k), quad C_n = 1 / (2 K) integral_(-K)^K tilde(f)(k) upright(e)^(-ii x_n k) dif k $
    です。$C_n$ の積分は、逆変換の式で $x$ を $-x_n$ にしたものの $2 pi$ 倍です（$abs(k) >= K$ では $tilde(f) = 0$ なので、積分の範囲は $-K$ から $K$ で足ります）。
    $ C_n = 1 / (2 K) times 2 pi f(-x_n) = pi / K f(-x_n) $

    $x_(-n) = -x_n$ なので、和の番号 $n$ を $-n$ と書きかえると、$abs(k) <= K$ で次の式になります。
    $ tilde(f)(k) = pi / K sum_(n = -infinity)^infinity f(x_n) upright(e)^(-ii k x_n) quad (abs(k) <= K) $
    読み取った値 $f(x_n)$ だけで、$tilde(f)$ がすべて決まりました。$tilde(f)$ が決まれば、逆変換で $f$ も決まります。

    この式を、逆変換の式に入れます。
    $ f(x) = integral_(-K)^K tilde(f)(k) upright(e)^(ii k x) (dif k) / (2 pi) = sum_(n = -infinity)^infinity f(x_n) times 1 / (2 K) integral_(-K)^K upright(e)^(ii k (x - x_n)) dif k $
    和と積分の順番を入れかえてよい理由は、次のとおりです。$F$ は連続で、導関数 $F'$ の係数は $ii x_n C_n$ です。$F'$ にパーセバルの等式を使うと、$x_n^2 abs(C_n)^2$ の和は有限です。0以上の2つの数の積は2乗の和の半分をこえないので、$n != 0$ では
    $ abs(C_n) = abs(x_n C_n) times 1 / abs(x_n) <= 1 / 2 (x_n^2 abs(C_n)^2 + 1 / x_n^2) $
    で、右辺の和が有限なので、$abs(C_n)$ の和も有限です。すると、級数を途中で止めた残りは、どの $k$ でもそろって小さくなり、有限の区間で積分しても0に近づきます。

    残った積分は、$s = x - x_n$ とおくと、四角い山の変換と同じ計算です。
    $ 1 / (2 K) integral_(-K)^K upright(e)^(ii k s) dif k = (upright(e)^(ii K s) - upright(e)^(-ii K s)) / (2 ii K s) = (sin K s) / (K s) $
    （$s = 0$ では1です。）したがって、次の式が成り立ちます。
    $ f(x) = sum_(n = -infinity)^infinity f(x_n) (sin K (x - x_n)) / (K (x - x_n)) $

    $n$ 番目の山は、自分の点 $x_n$ で高さ $f(x_n)$ になり、ほかのすべての読み取りの点で0になります。だから、どの $x_n$ でも値が合います。そのうえ、あいだの値まで正しくつながります（図1）。

    #zu([1], fig1, [$K = 2$ の例。読み取った値（赤い点）だけから、$f(x) = (sin x \/ x)^2$（青）が戻る。それぞれの山は、自分の点以外の読み取りの点では0になる（橙の破線は $n = 0$、緑の点線は $n = plus.minus 1$）。])

    #kotae[$tilde(f)$ を周期 $2 K$ でくり返したフーリエ級数の係数が $f(x_n)$ で決まるので、$f(x)$ もすべて決まる。\
    $f(x) = sum f(x_n) sin K (x - x_n) \/ [K (x - x_n)]$（$n$ はすべての整数）。]

    #strong[(2)]　(1) で求めた $tilde(f)(k)$ の級数で、$k = 0$ とおきます。$tilde(f)(0) = integral f dif x$ なので
    $ integral_(-infinity)^infinity f(x) dif x = pi / K sum_(n = -infinity)^infinity f(x_n) $
    です。長方形の和は、ふつうは積分の近似です。ところが、この場合は誤差が0です。

    2乗の和には、$F$ のパーセバルの等式を使います。$abs(C_n) = (pi \/ K) abs(f(-x_n))$ なので
    $ 1 / (2 K) integral_(-K)^K abs(tilde(f)(k))^2 dif k = sum_(n = -infinity)^infinity abs(C_n)^2 = pi^2 / K^2 sum_(n = -infinity)^infinity abs(f(x_n))^2 $
    です。両辺に $K \/ pi$ をかけると、右辺は長方形の和になります。左辺は $integral abs(tilde(f))^2 dif k \/ 2 pi$ です。

    これは $integral abs(f)^2 dif x$ に等しくなります。$f$ を逆変換の式で書き、積分の順番を入れかえると
    $ integral_(-infinity)^infinity overline(f(x)) f(x) dif x = integral_(-K)^K tilde(f)(k) [integral_(-infinity)^infinity overline(f(x)) upright(e)^(ii k x) dif x] (dif k) / (2 pi) = integral_(-K)^K abs(tilde(f)(k))^2 (dif k) / (2 pi) $
    だからです。かっこの中は、$tilde(f)(k)$ の共役です。2つ目の長方形の和も、誤差は0です。

    次に、$f = (sin x \/ x)^2$ の変換を求めます。$abs(k) < 1$ で1、ほかで0の、$k$ の側の四角い山を $r(k)$ とします。その逆変換は
    $ integral_(-1)^1 upright(e)^(ii k x) (dif k) / (2 pi) = 1 / (2 pi) times (2 sin x) / x = (sin x) / (pi x) $
    です。つまり、$sin x \/ x$ は $pi r(k)$ の逆変換です。$x$ の側で積をとることは、$k$ の側で畳み込みをして $2 pi$ で割ることにあたります（$r$ は有限の区間でだけ0でないので、逆変換の積分の順番は入れかえられます）。だから、$sin x \/ x$ の2乗の変換は
    $ tilde(f)(k) = 1 / (2 pi) (pi r * pi r)(k) = pi / 2 (r * r)(k) $
    です。$r * r$ の値は、幅2の四角い山を $k$ だけずらしたときの、重なりの長さです。$abs(k) < 2$ で $2 - abs(k)$、ほかで0なので
    $ tilde(f)(k) = pi (1 - abs(k) / 2) quad (abs(k) < 2), quad tilde(f)(k) = 0 quad (abs(k) >= 2) $
    です。積分の値は、$k = 0$ での値です。
    $ integral_(-infinity)^infinity ((sin x) / x)^2 dif x = tilde(f)(0) = pi $

    長方形の和で確かめます。この $tilde(f)$ は $abs(k) >= 2$ で0なので、$K = 2$ で、読み取る点は $x_n = n pi \/ 2$ です。$n = 0$ では1です。0でない偶数の $n$ では $sin x_n = 0$ なので0です。奇数の $n$ では $sin^2 x_n = 1$ なので、$1 \/ x_n^2 = 4 \/ (pi^2 n^2)$ です。正と負の奇数を合わせると
    $ pi / 2 [1 + 2 times 4 / pi^2 (1 + 1 / 3^2 + 1 / 5^2 + dots.c)] = pi / 2 (1 + 8 / pi^2 times pi^2 / 8) = pi $
    で、たしかに一致します。

    #kotae[2つとも、ずれは0。$(sin x \/ x)^2$ の変換は、$abs(k) < 2$ で $pi (1 - abs(k) \/ 2)$、ほかで0。積分の値は $pi$。]

    #strong[(3)]　$K x_n = n pi$ なので、$(K plus.minus q) x_n = n pi plus.minus q x_n$ です。$cos$ の中身を $n pi$ ずらすと $(-1)^n$ 倍になるので
    $ cos (K + q) x_n = (-1)^n cos q x_n = cos (K - q) x_n $
    です。波数 $K + q$ の波と $K - q$ の波は、読み取った点の上では、まったく同じ値になります。読み取ったあとでは、どちらだったのかを見分けられません。

    音に読みかえます。波数 $K$ は角振動数に、読み取る点の間隔 $pi \/ K$ は時刻の間隔になります。20 kHz より低い音だけなら、$K = 2 pi times 20 times 10^3$~rad/s ととれます。読み取る間隔は
    $ pi / K = 1 / (2 times 20 times 10^3) "s" = 25 times 10^(-6) "s" $
    で、1秒に4万回です。いちばん高い振動数の、2倍の回数にあたります。

    この装置に 30 kHz の音が混ざると、$30 = 20 + 10$ なので、$q$ にあたる振動数が 10 kHz です。読み取った値は、$20 - 10 = 10$~kHz の音とまったく同じになります（図2）。もとの音になかった 10 kHz の音が、記録に入ってしまいます。

    #zu([2], fig2, [25 μs ごとの読み取り（赤い点）の上では、30 kHz の音（橙の破線）と 10 kHz の音（青）が、同じ値をとる。])

    とびとびの値だけからは、本当に 10 kHz の音があったのかどうかがわかりません。だから、あとから計算で取り除くこともできません。防ぐには、読み取る前に、20 kHz 以上の成分を弱めておくか、もっと細かい間隔で読み取ります。

    #kotae[点 $x_n$ の上では、$cos (K + q) x$ と $cos (K - q) x$ は同じ値。1秒に4万回（25 μs ごと）読み取ればよい。30 kHz の音は 10 kHz の音として記録され、あとからは区別できない。]
  ]
  #verify(
    unit: [$x_n = n pi \/ K$ の単位は $1 \/ ("rad/m")$ で、長さです。$K (x - x_n)$ には単位がないので、(1) の級数の両辺の単位は $f$ と同じです。],
    limit: [$K -> infinity$ とすると、読み取る間隔 $pi \/ K$ が0に近づきます。(2) の等式は、長方形の和が積分に近づくという、いつもの極限になります。],
    number: [2乗の和も、$f = (sin x \/ x)^2$ で確かめます。奇数の $1 \/ n^4$ の和が $pi^4 \/ 96$ であることを使うと
      $ pi / 2 (1 + 2 times 16 / pi^4 times pi^4 / 96) = pi / 2 times 4 / 3 = (2 pi) / 3 $
      です。$k$ の側では、$abs(tilde(f))^2$ の積分を $2 pi$ で割って
      $ 1 / (2 pi) times 2 integral_0^2 pi^2 (1 - k / 2)^2 dif k = pi times 2 / 3 = (2 pi) / 3 $
      で、一致します。],
  )
  #pitfall[
    - 「1つの波に1回」で足りると考え、間隔を $2 pi \/ K$ とする誤り：$f = (sin x \/ x)^2$ では、点が $x = n pi$ になり、0でない値は $f(0) = 1$ だけです。1つ目の長方形の和は $pi times 1 = pi$ で、たまたま正しい値になり、気づけません。2乗の和も $pi$ になりますが、こちらの正しい値は $2 pi \/ 3$ なので、気づけます。
    - (1) で、$C_n$ を $(pi \/ K) f(x_n)$ とする誤り：逆変換の指数は $+ii k x$、係数の式の指数は $-ii x_n k$ なので、読む点は $-x_n$ です。まちがえると、$f(x)$ の代わりに $f(-x)$ が出てきます。$f$ が偶関数だと気づけませんが、左右で形のちがう $f$ を入れ、$x = x_1$ での値を見ると気づけます。
    - (3) で、30 kHz の音は「高すぎて記録されないだけ」とする誤り：読み取った値は0にはならず、10 kHz の音とまったく同じ値になります。図2のように、25 μs ごとの値を実際に書き並べると気づけます。
  ]
  #further[
    記録した値を、計算機で振動数の成分に分けるときは、離散フーリエ変換を使います。値の個数が多くても速く計算できる方法は、第63巻第12節「高速フーリエ変換」で作ります。
  ]
]
