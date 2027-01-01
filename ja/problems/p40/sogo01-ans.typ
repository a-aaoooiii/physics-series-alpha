#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：α = 2（A = 2√2 ℓ）の確率密度（1/ℓ を単位）。X = A cosωt、P = A sinωt（ℏ/ℓ を単位）として
// [e^{−(x−X)²} + e^{−(x+X)²} + 2e^{−(x²+X²)}cos(2Px)] / (2√π(1 + e^{−8}))。t = 0、T/8、T/4。
// T/4 の破線は、時刻0に「右」が出たあとの分布 e^{−x²}/√π（縞なし）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 2.0
  let a0 = 2 * calc.sqrt(2)
  let nn = 2 * calc.sqrt(calc.pi) * (1 + calc.exp(-8))
  let st = (paint: c.sub, thickness: 0.5pt)
  let den(th) = x => {
    let q = a0 * calc.cos(th)
    let p = a0 * calc.sin(th)
    (calc.exp(-calc.pow(x - q, 2)) + calc.exp(-calc.pow(x + q, 2)) + 2 * calc.exp(-(x * x + q * q)) * calc.cos(2 * p * x)) / nn
  }
  for (k, th, name) in ((0, 0deg, [(a) 時刻 $0$]), (1, 45deg, [(b) 時刻 $T \/ 8$]), (2, 90deg, [(c) 時刻 $T \/ 4$])) {
    let ox = k * 4.55
    line((ox - 4.6 * sx, 0), (ox + 4.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.75 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x \/ ell$])
    line((ox, 0), (ox, 1.28 * sy), stroke: st)
    for v in (-3, 3) {
      line((ox + v * sx, -0.05), (ox + v * sx, 0.05), stroke: st)
      content((ox + v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
    }
    if k == 2 {
      curve(x => (ox + x * sx, sy * calc.exp(-x * x) / calc.sqrt(calc.pi)), -4.3, 4.3, n: 120, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    }
    curve(x => (ox + x * sx, sy * den(th)(x)), -4.3, 4.3, n: 344, stroke: (paint: c.blue, thickness: 1.2pt))
    content((ox, -0.5), anchor: "north", lab(size: 8pt, name))
  }
  let ox = 2 * 4.55
  content((ox + 0.6 * sx, 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[測らない])
  line((ox + 0.72 * sx, 0.345 * sy), (ox + 1.95 * sx, 0.5 * sy), stroke: 0.4pt + c.orange)
  content((ox + 2.0 * sx, 0.52 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[「右」のあと])
})

#solution([1], level: "sogo", title: [右にも左にもいる振動], aim: [1つの重ね合わせの状態を、パリティ・時間発展・運動量表示・測定・行列で順に調べ、「どちらにもいる」ことが、どの測定で、どう見えるかを言えるようにすること。], fuda: "40", back: [第10節のコヒーレント状態、第1節のエルミート演算子、第2・5節の測定と射影演算子、第4節の行列表示、第6節の運動量表示、第7・8節の交換子とハイゼンベルク描像、第9節の生成消滅演算子])[
  #plan[
    (1)〜(3) は、$hat(a)$ をかけると $lr(|plus.minus alpha chevron.r)$ が $plus.minus alpha$ 倍になることと、左右を入れかえると2つの項が入れかわることを使います。(4) は、4分の1周期で位置と運動量の役が入れかわるので、はじめの運動量の分布を求める計算になります。

    (5) から先は、「右か左か」を測ると何が失われるかを調べます。(6) は同じことを2行2列の行列で見直し、(7) と (8) は、それまでの結果を使って、実験で何がわかるかを答えます。
  ]
  #solve[
    #strong[(1)]　$chevron.l -alpha|$ の係数は $ee^(-alpha^2 \/ 2) (-alpha)^n \/ sqrt(n!)$ で、$|n chevron.r$ は正規直交です。同じ $n$ どうしの積を足すと、指数関数の級数になります。
    $ chevron.l -alpha|alpha chevron.r = ee^(-alpha^2) sum_n (-alpha^2)^n / n! = ee^(-alpha^2) ee^(-alpha^2) = ee^(-2 alpha^2) $
    この値は実数なので、$chevron.l alpha|class("unary", -) alpha chevron.r$ も同じです。$|C chevron.r$ の大きさの2乗は、4つの項の和です。
    $ chevron.l C|C chevron.r = cal(N)^2 (1 + 1 + 2 ee^(-2 alpha^2)) = 1 $
    これを $cal(N)^2$ について解きます。

    #kotae[$n$ ごとの積の和が指数関数になり、$chevron.l -alpha|alpha chevron.r = ee^(-2 alpha^2)$。規格化から $cal(N)^2 = 1 \/ (2 (1 + ee^(-2 alpha^2)))$。]

    #strong[(2)]　#strong[エルミートであること]　積分の変数を $x$ から $-x$ に変えます。
    $ chevron.l f, hat(P) g chevron.r = integral f(x)^* g(-x) dif x = integral f(-x)^* g(x) dif x = chevron.l hat(P) f, g chevron.r $

    #strong[2つの山が入れかわる]　$|alpha chevron.r$ の波動関数の $x$ を $-x$ に変えると、$(-x - A)^2 = (x + A)^2$ なので、$lr(|-alpha chevron.r)$ の波動関数になります。したがって $hat(P) |alpha chevron.r = lr(|-alpha chevron.r)$ で、もう1回かけると $hat(P) lr(|-alpha chevron.r) = |alpha chevron.r$ です。
    $ hat(P) |C chevron.r = cal(N) (lr(|-alpha chevron.r) + |alpha chevron.r) = |C chevron.r $
    $|C chevron.r$ は、固有値 $+1$ の固有状態です。だから、パリティを測ると必ず $+1$ が出ます。

    #strong[$n$ の分布]　$|n chevron.r$ の係数は $cal(N) ee^(-alpha^2 \/ 2) (alpha^n + (-alpha)^n) \/ sqrt(n!)$ です。奇数の $n$ では0、偶数の $n$ では $2 alpha^n$ が残ります。2乗して (1) の $cal(N)^2$ を入れると、偶数の $n$ が出る確率は次のとおりです。
    $ P(n) = 4 cal(N)^2 ee^(-alpha^2) alpha^(2 n) / n! = (2 ee^(-alpha^2)) / (1 + ee^(-2 alpha^2)) dot alpha^(2 n) / n! $
    $alpha = 2$ では、前の数は $0.0366$ です。$4^n \/ n!$ は、$n = 0$、2、4、6 で $1$、$8$、$10.7$、$5.69$ なので、確率は $0.037$、$0.29$、$0.39$、$0.21$ です。

    #kotae[$hat(P) |C chevron.r = |C chevron.r$ なので、パリティは必ず $+1$。奇数の $n$ の係数は打ち消し合って0。\ $n = 0$、2、4、6 の確率は 0.037、0.29、0.39、0.21。]

    #strong[(3)]　#strong[パリティは変わらない]　$hat(x)$ も $hat(p)$ も、$hat(P)$ と順番を入れかえると符号が変わります。$hat(x)^2$ と $hat(p)^2$ では符号が2回変わって元に戻るので、$hat(H) = hat(p)^2 \/ (2 m) + m omega^2 hat(x)^2 \/ 2$ は $hat(P)$ と交換します。$[hat(H), hat(P)] = 0$ なら、$hat(U)(t) = ee^(-ii hat(H) t \/ ℏ)$ も $hat(P)$ と交換します。
    $ hat(P) hat(U) |C chevron.r = hat(U) hat(P) |C chevron.r = hat(U) |C chevron.r $
    時刻 $t$ の状態も固有値 $+1$ の固有状態です。確率密度はいつも左右対称なので、$chevron.l x chevron.r_t = 0$ です。

    #strong[$hat(x)^2$ の期待値]　$hat(a)_"H" (t) = hat(a) ee^(-ii omega t)$ と $hat(x) = ell (hat(a) + hat(a)^dagger) \/ sqrt(2)$ から、$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1$ も使って展開します。
    $ hat(x)_"H" (t)^2 = ell^2 / 2 (hat(a)^2 ee^(-2 ii omega t) + (hat(a)^dagger)^2 ee^(2 ii omega t) + 2 hat(a)^dagger hat(a) + 1) $
    $hat(a)$ を2回かけると、$lr(|plus.minus alpha chevron.r)$ はどちらも $alpha^2$ 倍になります。だから $hat(a)^2 |C chevron.r = alpha^2 |C chevron.r$ で、$chevron.l hat(a)^2 chevron.r = chevron.l (hat(a)^dagger)^2 chevron.r = alpha^2$ です。

    $hat(a)$ を1回だけかけると、間の符号が変わって $hat(a) |C chevron.r = alpha cal(N) (|alpha chevron.r - lr(|-alpha chevron.r))$ です。その大きさの2乗が $chevron.l hat(a)^dagger hat(a) chevron.r$ です。
    $ chevron.l hat(a)^dagger hat(a) chevron.r = alpha^2 cal(N)^2 (2 - 2 ee^(-2 alpha^2)) = alpha^2 (1 - ee^(-2 alpha^2)) / (1 + ee^(-2 alpha^2)) = alpha^2 tanh alpha^2 $
    これらを入れると、示したい式になります。
    $ chevron.l x^2 chevron.r_t = ell^2 / 2 (1 + 2 alpha^2 tanh alpha^2 + 2 alpha^2 cos 2 omega t) $

    平均の位置だけを見ると、止まっているように見えます。しかし、2つの山は反対向きに往復していて、1周期に2回、まんなかで重なります。広がりが角振動数 $2 omega$ で変わるのは、そのためです。

    #kotae[$[hat(H), hat(P)] = 0$ なので、パリティは $+1$ のままで、$chevron.l x chevron.r_t = 0$。\ $chevron.l hat(a)^2 chevron.r = alpha^2$ と $chevron.l hat(a)^dagger hat(a) chevron.r = alpha^2 tanh alpha^2$ から、$chevron.l x^2 chevron.r_t$ の式が出る。]

    #strong[(4)]　#strong[運動量の分布になる]　$hat(x)_"H" (t) = hat(x) cos omega t + (hat(p) \/ (m omega)) sin omega t$ に $omega t = pi \/ 2$ を入れると、$hat(x)_"H" = hat(p) \/ (m omega)$ です。時刻 $T \/ 4$ の位置を測ることは、時刻0の運動量を測って $m omega$ で割ることと同じ分布を与えます。

    #strong[運動量表示]　$chevron.l p|psi chevron.r = (2 pi ℏ)^(-1 \/ 2) integral ee^(-ii p x \/ ℏ) psi(x) dif x$ です。まんなかにあるガウス型 $phi_0$ の運動量表示を $g(p)$ とします。$phi_0$ は、位置の標準偏差が $ell \/ sqrt(2)$ の最小の波束なので、運動量の標準偏差は $ℏ \/ (sqrt(2) ell)$ です。
    $ g(p)^2 = ell / (sqrt(pi) ℏ) ee^(-ell^2 p^2 \/ ℏ^2) $
    波動関数を右へ $A$ ずらすと、積分の変数を取りかえて、$ee^(-ii p A \/ ℏ)$ がかかります。左へずらせば $ee^(ii p A \/ ℏ)$ です。2つを足すと、$cos$ になります。
    $ chevron.l p|C chevron.r = cal(N) g(p) (ee^(-ii p A \/ ℏ) + ee^(ii p A \/ ℏ)) = 2 cal(N) g(p) cos (p A) / ℏ $
    $2 cos^2 u = 1 + cos 2 u$ を使って2乗します。
    $ abs(chevron.l p|C chevron.r)^2 = 2 cal(N)^2 g(p)^2 (1 + cos (2 p A) / ℏ) $

    #strong[位置に直す]　$p = m omega x = ℏ x \/ ell^2$ なので、$cos$ の中は $2 p A \/ ℏ = 2 A x \/ ell^2$ です。確率に直すための $dif p$ も、$dif x$ に直します。
    $ g(p)^2 dif p = ell / (sqrt(pi) ℏ) ee^(-x^2 \/ ell^2) dot ℏ / ell^2 dif x = ee^(-x^2 \/ ell^2) / (sqrt(pi) ell) dif x $
    これに、$2 cal(N)^2 = 1 \/ (1 + ee^(-2 alpha^2))$ と $1 + cos (2 A x \/ ell^2)$ をかけると、示したい式になります。

    縞の間隔は、$2 A x \/ ell^2$ が $2 pi$ 増える長さです。
    $ (pi ell^2) / A = (pi ℏ) / (m omega A) = (pi ell) / (sqrt(2) alpha) $
    $alpha = 2$ では $1.1 ell$ です。

    #strong[グラフ]　時刻0では、$x = plus.minus 2.8 ell$ に山が1つずつあります。時刻 $T \/ 8$ では、中心が $plus.minus A cos 45 degree = plus.minus 2 ell$ まで近づきます。山どうしはまだほとんど重ならず、まんなかの谷が、山の高さの0.07倍ほどまで上がるだけで、縞は見えません。時刻 $T \/ 4$ では、2つの山が $x = 0$ で完全に重なり、縞ができます（図1）。

    #zu([1], fig1, [$alpha = 2$ の確率密度（縦の目盛りは3つの図で共通）。(a) と (b) は、左右に分かれた2つの山。(c) では、2つの山が重なって干渉し、間隔 $1.1 ell$ の縞ができる（青）。橙の破線は、(5) で「右」が出たあとの分布で、縞がない。])

    #kotae[$hat(x)_"H" (T \/ 4) = hat(p) \/ (m omega)$ なので、はじめの運動量の分布がそのまま位置の分布になる。縞の間隔は $pi ell^2 \/ A = pi ℏ \/ (m omega A)$ で、$alpha = 2$ では $1.1 ell$。グラフは図1。]

    #strong[(5)]　「右」に対応する射影演算子は $hat(Q) = integral_0^infinity |x chevron.r chevron.l x| dif x$ です。$|C chevron.r$ の確率密度は左右対称なので、右が出る確率 $chevron.l C|hat(Q)|C chevron.r$ は、ちょうど $1 \/ 2$ です。直後の状態は、取り出した部分を規格化したものです。
    $ (hat(Q) |C chevron.r) / sqrt(1 \/ 2) = sqrt(2) cal(N) (hat(Q) |alpha chevron.r + hat(Q) lr(|-alpha chevron.r)) $
    $hat(Q) lr(|-alpha chevron.r)$ の大きさの2乗は $3 times 10^(-5)$ で、ほとんど0です。左右を入れかえれば、$|alpha chevron.r$ が $x < 0$ に見つかる確率も $3 times 10^(-5)$ なので、$hat(Q) |alpha chevron.r$ は $|alpha chevron.r$ とほとんど同じです。前の係数 $sqrt(2) cal(N) = 1 \/ sqrt(1 + ee^(-8))$ も、ほぼ1です。だから、直後の状態は $|alpha chevron.r$ とみてかまいません。

    #strong[$T \/ 4$ 後の位置]　1つのコヒーレント状態は、ガウス型のまま動きます。$T \/ 4$ 後には中心が $x = 0$ に来て、分布は $ee^(-x^2 \/ ell^2) \/ (sqrt(pi) ell)$ です。重なる相手の山がないので、縞は出ません（図1の (c) の破線）。

    #strong[パリティ]　$|alpha chevron.r$ でのパリティの期待値は $chevron.l alpha|hat(P)|alpha chevron.r = chevron.l alpha|class("unary", -) alpha chevron.r = ee^(-8)$ で、ほぼ0です。値は $plus.minus 1$ しかないので、$+1$ と $-1$ がほぼ半々で出ます。測らなければ、必ず $+1$ でした。

    #kotae[右が出る確率は $1 \/ 2$、直後の状態は $sqrt(2) hat(Q) |C chevron.r approx |alpha chevron.r$（$hat(Q) = integral_0^infinity |x chevron.r chevron.l x| dif x$）。\ $T \/ 4$ 後の縞は消えてガウス型の山1つになり、パリティは必ず $+1$ から、$plus.minus 1$ の半々に変わる。]

    #strong[(6)]　$hat(P) |C' chevron.r = -|C' chevron.r$ なので、2つの基底はパリティ $+1$ と $-1$ の固有状態で、直交します。$hat(P)$ の行列は対角で、成分は $1$ と $-1$ です。

    #strong[$hat(x)$ の対角成分]　$|C chevron.r$ も $|C' chevron.r$ も、確率密度が左右対称なので、$hat(x)$ の期待値は0です。

    #strong[$hat(x)$ の対角でない成分]　$ee^(-2 alpha^2)$ を無視すると、$cal(N) = cal(N)' = 1 \/ sqrt(2)$ です。(3) の計算から $hat(a) |C chevron.r = alpha |C' chevron.r$、同じように $hat(a) |C' chevron.r = alpha |C chevron.r$ です。
    $ chevron.l C'|hat(x)|C chevron.r = ell / sqrt(2) (chevron.l C'|hat(a)|C chevron.r + chevron.l C|hat(a)|C' chevron.r^*) = ell / sqrt(2) (alpha + alpha) = A $
    行列は次のとおりです（順番は $|C chevron.r$、$|C' chevron.r$）。
    $ X = mat(0, A; A, 0), quad P = mat(1, 0; 0, -1), quad X P = mat(0, -A; A, 0), quad P X = mat(0, A; -A, 0) $
    $X P != P X$ なので、位置とパリティには、共通の固有ケットの組がありません。

    #strong[(5) の説明]　$X$ の固有値は $plus.minus A$、固有ケットは $(|C chevron.r plus.minus |C' chevron.r) \/ sqrt(2)$ で、これは $lr(|plus.minus alpha chevron.r)$ です。「右」が出ると、状態は $+A$ の固有ケット $|alpha chevron.r = (|C chevron.r + |C' chevron.r) \/ sqrt(2)$ に移ります。ここには、パリティ $+1$ の $|C chevron.r$ と $-1$ の $|C' chevron.r$ が半分ずつ入っています。だから、パリティが半々になります。2つの井戸で、左右の決まった状態が、エネルギーの決まった2つの状態を半分ずつ重ねたものだったのと、同じ形です。

    #kotae[$hat(x)$ は対角が0、対角でない成分が $A$。$hat(P)$ は対角に $1$、$-1$。\ 交換しないので、「右」と決まった $|alpha chevron.r = (|C chevron.r + |C' chevron.r) \/ sqrt(2)$ では、パリティは半々になる。]

    #strong[(7)]　でたらめな集まりでは、どの粒子も $|alpha chevron.r$ か $lr(|-alpha chevron.r)$ のどちらか1つなので、分布は、2つの分布を半分ずつ足したものです。

    - #strong[時刻0の位置]：どちらの集まりも、$plus.minus A$ に半分ずつの山です。$|C chevron.r$ には2つの波動関数の積の項も加わりますが、いちばん大きい $x = 0$ でも、山の高さの $2 ee^(-8) approx 7 times 10^(-4)$ 倍です。見分けられません。
    - #strong[時刻 $T \/ 4$ の位置]：$|C chevron.r$ の集まりには縞が出ます。でたらめな集まりでは、$|alpha chevron.r$ も $lr(|-alpha chevron.r)$ も同じ縞のない山になるので、足しても縞は出ません。見分けられます。
    - #strong[$n$]：$|C chevron.r$ の集まりでは偶数だけが出ます。でたらめな集まりでは、どちらの状態も平均 $alpha^2$ のポアソン分布で、奇数も合わせて $(1 - ee^(-2 alpha^2)) \/ 2 approx 0.50$ の確率で出ます。見分けられます。

    #kotae[見分けられるのは、$T \/ 4$ の位置（$|C chevron.r$ だけに縞が出る）と、$n$（$|C chevron.r$ は偶数だけ、でたらめな集まりは奇数も半分出る）。時刻0の位置では、どちらも左右に半分ずつの山で、見分けられない。]

    #strong[(8)]　$omega = 2 pi times 1.0$~rad/s です。(4) の式に入れます。
    $ (pi ℏ) / (m omega A) = (3.14 times 1.055 times 10^(-34)) / (1.0 times 10^(-3) times 6.28 times 1.0 times 10^(-2)) "m" approx 5.3 times 10^(-30) "m" $

    #strong[縞の間隔から]　原子核の大きさ（$10^(-15)$~m くらい）より、さらに14けたも小さい値です。位置をこの細かさで測る方法はなく、縞は、ならされて一様な山に見えます。

    #strong[(5) の結果から]　縞が残るのは、$T \/ 4 = 0.25$~s のあいだ、右か左かが、どこからもわからないときだけです。右と左は 2.0 cm も離れているので、どちらにいるかは、当たった光やまわりの空気の動きにも表れてしまいます。右か左かがわかる跡が残れば、(5) と同じように縞は消えます。縞が見えなければ、(7) のでたらめな集まりと区別がつきません。つまり、「右にも左にもいる」のではなく、「右か左のどちらかにいる」としか見えないのです。

    #kotae[縞の間隔は $5.3 times 10^(-30)$~m。細かすぎて測れないうえ、光や空気から右か左かがわかるだけで縞が消えるので、「右か左のどちらか」にいる場合と区別できない。]
  ]
  #verify(
    unit: [$pi ℏ \/ (m omega A)$ は J·s ÷ (kg·m/s) = m で、長さです。(4) の確率密度は、$1 \/ ell$ の単位（1/m）をもち、$x$ で積分すると単位のない数になります。],
    limit: [$alpha -> 0$ では、2つの山が重なって1つになり、$cal(N)^2 -> 1 \/ 4$、$|C chevron.r -> |0 chevron.r$ です。(3) は $chevron.l x^2 chevron.r = ell^2 \/ 2$、(4) は $ee^(-x^2 \/ ell^2) \/ (sqrt(pi) ell)$ となり、どちらも基底状態の値に戻ります。],
    number: [(2) の4つの確率の和は 0.93 で、$n = 8$ の 0.06 などを足すと1になります。(3) は $alpha = 2$ で、時刻0には $8.5 ell^2$ です。$x = plus.minus A$ にある、標準偏差 $ell \/ sqrt(2)$ の2つの山から計算した $A^2 + ell^2 \/ 2 = 8.5 ell^2$ と一致します。時刻 $T \/ 4$ には $0.50 ell^2$ まで小さくなります。],
  )
  #pitfall[
    #slip([(4) で、$|alpha chevron.r$ と $lr(|-alpha chevron.r)$ の確率密度を半分ずつ足す], [重ね合わせの状態では、波動関数を足してから2乗します。確率を足すのは、(7) のでたらめな集まりのときです。], [縞が消えます。$alpha = 2$ の $x = 0$ での値は $0.56 \/ ell$ で、正しい $1.13 \/ ell$ の半分になります。(7) で、2つの集まりを見分ける方法がなくなることでも気づけます。])
    #slip([(5) で、「もともと右にいたことがわかっただけで、状態は変わらない」とする], [もともと右か左のどちらかにいたのなら、それは (7) のでたらめな集まりです。測る前の $|C chevron.r$ は、$T \/ 4$ 後に縞を作ります。], [測ったあとの粒子で $n$ を測ると、奇数が 0.50 の確率で出ます。測る前は、決して出ませんでした。])
    #slip([(1) で、2つの山が離れているからと、いつも $cal(N) = 1 \/ sqrt(2)$ とする], [$lr(|plus.minus alpha chevron.r)$ は直交しません。$ee^(-2 alpha^2)$ を無視できるのは、$alpha$ が大きいときだけです。], [$alpha = 2$ では差が 0.02% で、数値では気づけません。$alpha = 0.5$ では、正しい $cal(N)^2$ は 0.31 で、$0.5$ とは大きく違います。$alpha -> 0$ で $|0 chevron.r$ に戻るかを見ると気づけます。])
  ]
  #further[
    まわりとのやりとりで「右か左か」が外にもれ、縞が消えていくしくみは、第62巻第10節「デコヒーレンス」で計算します。(7) のような、でたらめな集まりを1つの演算子で表す方法は、第62巻第4節「密度行列」で作ります。
  ]
]
