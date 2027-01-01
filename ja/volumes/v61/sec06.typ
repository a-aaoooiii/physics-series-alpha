#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図6.1・図6.2 のデータは checks/fig_lyap.py でつくる。
#let ly = json("lyap.json")

// ── 図 ─────────────────────────────────────────────
// 図6.1：r = 4 のロジスティック写像。(a) x₀ = 0.3（青）と x₀ = 0.3 + 10⁻¹⁰（橙）からの x_n。30 回ほどで別の列になる。
// (b) 差の大きさ |ξ_n| の常用対数。灰の線は、1回ごとに2倍（傾き log₁₀ 2 ≈ 0.30）の直線。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tx = 0.115
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  rect((0, 0), (50 * tx, sy), stroke: (paint: c.sub, thickness: 0.4pt))
  for (seq, col) in ((ly.a, c.blue), (ly.b, c.orange)) {
    line(..seq.enumerate().map(((i, v)) => (i * tx, v * sy)), stroke: (paint: col, thickness: 0.6pt))
  }
  for (v, t) in ((0, [$0$]), (25, [$25$]), (50, [$50$])) {
    content((v * tx, -0.08), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
  for (v, t) in ((0, [$0$]), (1, [$1$])) {
    content((-0.08, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub, t))
  }
  content((25 * tx, -0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[$n$])
  content((-0.4, sy / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$x_n$])
  content((25 * tx, -0.95), anchor: "north", lab(size: 8pt)[(a) 2つの列])
  // (b)
  let ox = 7.6
  let ly0 = -11.0
  let ly1 = 0.5
  let yy(v) = (v - ly0) / (ly1 - ly0) * sy
  rect((ox, 0), (ox + 50 * tx, sy), stroke: (paint: c.sub, thickness: 0.4pt))
  line((ox, yy(-10)), (ox + (10 / calc.log(2, base: 10)) * tx, yy(0)), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  let pts = ()
  for (i, v) in ly.logdelta.enumerate() { if v != none { pts.push((ox + i * tx, yy(v))) } }
  line(..pts, stroke: (paint: c.red, thickness: 0.8pt))
  for p in pts { circle(p, radius: 0.03, fill: c.red, stroke: none) }
  for (v, t) in ((0, [$0$]), (25, [$25$]), (50, [$50$])) {
    content((ox + v * tx, -0.08), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
  for (v, t) in ((-10, [$10^(-10)$]), (-5, [$10^(-5)$]), (0, [$1$])) {
    line((ox, yy(v)), (ox + 0.08, yy(v)), stroke: st)
    content((ox - 0.08, yy(v)), anchor: "east", lab(size: 7.5pt, fill: c.sub, t))
  }
  content((ox + 25 * tx, -0.45), anchor: "north", lab(size: 8pt, fill: c.sub)[$n$])
  content((ox + 25 * tx, -0.95), anchor: "north", lab(size: 8pt)[(b) 差の大きさ$abs(xi_n)$])
})

// 図6.2：ロジスティック写像のリアプノフ指数 λ(r)（2.8 ≤ r ≤ 4。−2.5 より下は切ってある）。
// 周期軌道のところで負、周期倍分岐の点で 0、カオスのところで正。r = 4 で ln 2 ≈ 0.693。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 11.0
  let H = 3.6
  let l0 = -2.5
  let l1 = 1.0
  let rx(r) = (r - 2.8) / 1.2 * W
  let yy(l) = (calc.max(l, l0) - l0) / (l1 - l0) * H
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, 0), (W, H), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0, yy(0)), (W, yy(0)), stroke: (paint: c.sub, thickness: 0.6pt))
  line(..ly.lam.map(p => (rx(p.at(0)), yy(p.at(1)))), stroke: (paint: c.blue, thickness: 0.6pt))
  for (r, t) in ((3.0, [$3$]), (3.4, [$3.4$]), (3.8, [$3.8$]), (4.0, [$4$])) {
    line((rx(r), 0), (rx(r), 0.1), stroke: st)
    content((rx(r), -0.08), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
  for (v, t) in ((-2, [$-2$]), (-1, [$-1$]), (0, [$0$]), (1, [$1$])) {
    line((0, yy(v)), (0.1, yy(v)), stroke: st)
    content((-0.08, yy(v)), anchor: "east", lab(size: 7.5pt, fill: c.sub, t))
  }
  content((W / 2, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$r$])
  content((-0.55, H / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$lambda$])
  content((rx(3.12), yy(0.25)), anchor: "south", lab(size: 8pt, fill: c.sub)[周期軌道（$lambda < 0$）])
  content((rx(3.83), yy(0.6)), anchor: "south-east", lab(size: 8pt, fill: c.sub)[カオス（$lambda > 0$）])
})

#opener(no: 6, title: [カオス], subtitle: [初めのわずかなちがいが指数関数で広がる、くり返さない運動])

#goals(time: [70〜90分],
  [#strong[カオス]を、決まった規則にしたがうのに、初めの状態のわずかなちがいが指数関数で広がり、くり返さない運動として説明できる],
  [#strong[リアプノフ指数]を定義し、1~次元の写像で計算して、その符号から周期軌道とカオスを見分けられる],
  [$r = 4$のロジスティック写像を変数の変換で2~倍の写像に直してリアプノフ指数$ln 2$を導き、予測できる回数を見積もれる],
)

#prereq[#box[第61巻第5節]のロジスティック写像と固定点の安定性]

#part[なぜこれが必要？]

1961~年、気象学者のローレンツは、大気の簡単な模型を計算機で解きなおすとき、計算機の中では6~けたで持っていた途中の数値を、印刷された3~けたの値で入れなおしました。

差はごくわずかでしたが、しばらくすると、計算の結果はまったく別の天気になりました。式には偶然の要素はなく、同じ初めの状態からは必ず同じ結果が出ます。

それでも、初めの状態のわずかなちがいが大きく育つなら、遠い先は予測できません。この節では、この性質をロジスティック写像で調べ、ちがいの育つ速さを測る量（リアプノフ指数）を定義します。

#recall(src: [#box[第61巻第5節]])[
  - ロジスティック写像（#box[第5節]）：$0 <= r <= 4$で$x_(n + 1) = r x_n (1 - x_n)$とくり返す写像です。$f(x) = r x (1 - x)$の傾きは$f'(x) = r (1 - 2 x)$です。$r$を上げると周期倍分岐がくり返し、$r_infinity approx 3.5699$をこえると、多くの$r$で$x_n$はくり返さなくなりました。
  - 写像の固定点の安定性（#box[第5節]）：$x_n = x^* + xi_n$のずれは1~回ごとに$f'(x^*)$~倍になり、#h(1.2pt)$abs(f'(x^*)) < 1$なら安定でした。周期$k$の軌道では、$k$~回続けた写像の傾き（軌道の上の$f'$の積）で決まりました。
]

#part[初めの状態へのするどい依存]

#step(1, [2~つの列を比べる])[
  $r = 4$のロジスティック写像を、2~つの初めの状態$x_0 = 0.3$と$x_0 = 0.3 + 10^(-10)$から計算します（図6.1(a)）。

  はじめの30~回ほどは、2~つの列は見分けがつきません。ところが、2~つの列の差$xi_n$の大きさ$abs(xi_n)$は1~回ごとにほぼ2~倍になり（図6.1(b)）、31~回目で0.1をこえて、そのあとは2~つはまったく別の列になります。

  $x_n$は0と1のあいだにとどまり、同じ値をくり返しません。
]

#zu("6.1", fig61, [$r = 4$のロジスティック写像。(a) $x_0 = 0.3$（青）と$0.3 + 10^(-10)$（橙）から出発した列。30~回ほどで別の列になる。(b)差の大きさ（縦は対数目盛り）。灰の破線は毎回2~倍になる場合。])

#step(2, [ずれの育ち方を1#sym.wj;次まで書く])[
  わずかにずれた2~つの列$x_n$と$x_n + xi_n$では、1#sym.wj;次まで書くと$xi_(n + 1) approx f'(x_n) xi_n$です。くり返すと
  $ xi_N approx f'(x_(N - 1)) dots.c f'(x_1) f'(x_0) xi_0 $
  です。ずれの倍率は、軌道上の各点での傾きの積です。$abs(xi_N) approx abs(xi_0) ee^(lambda N)$と書くと、$lambda$はずれの大きさの対数が1~回あたりに増える量の平均です。

  初めのずれをいくらでも小さくとれば、この1#sym.wj;次の式は$N$が大きくても使えます。両辺の対数をとって$N$でわり、$N$を大きくすると
  $ lambda = lim_(N -> infinity) 1 / N sum_(n = 0)^(N - 1) ln abs(f'(x_n)) $
  です。
]

#definition(title: [定義　リアプノフ指数])[
  写像$x_(n + 1) = f(x_n)$の軌道$x_0, x_1, dots$について
  $ lambda = lim_(N -> infinity) 1 / N sum_(n = 0)^(N - 1) ln abs(f'(x_n)) $
  を、#strong[リアプノフ指数]（Lyapunov exponent）と呼びます。近くの2~つの軌道の差は、ならして1~回ごとに$ee^lambda$~倍になります。

  流れでは、1~回の代わりに単位時間あたりで同じように定義します。
]

#readeq[
  - #strong[符号]：$lambda < 0$なら近くの軌道は近づき（安定な固定点や周期軌道）、$lambda > 0$なら指数関数で離れます。
  - #strong[固定点]：固定点$x^*$上では$lambda=ln abs(f'(x^*))$です。傾きの絶対値が1より小さければ指数は負です。周期$k$の軌道では、$k$~回続けた写像の傾きの絶対値をとり、その自然対数を$k$で割ります。
  - #strong[単位]：写像では「1~回あたり」、流れでは時間の逆数の単位です。
  - #strong[確かめ]：図6.1(b)の傾きは、1~回あたり$log_10 2 approx 0.30$~けたで、$lambda approx ln 2$にあたります。
]

#definition(title: [定義　カオス])[
  この巻では、決まった規則に従い、有界な範囲で周期的にくり返すことなく動き続け、最大リアプノフ指数が正になる運動を#strong[カオス]（chaos）と呼びます。
]

#part[$r = 4$のロジスティック写像を解く]

#step(3, [2~倍の写像に直す])[
  $r = 4$では、$x_n = sin^2 theta_n$とおくと、倍角の公式で式が解けます。
  $ x_(n + 1) = 4 sin^2 theta_n (1 - sin^2 theta_n) = 4 sin^2 theta_n cos^2 theta_n = sin^2 2 theta_n $
  なので、$theta_(n + 1) = 2 theta_n$ととれます（$sin^2$は周期$pi$なので、$theta$は$pi$の整数倍の差を同じとみます）。つまり
  $ theta_n = 2^n theta_0 quad (pi "の整数倍の差を除いて") $
  です。$theta$のずれは1~回ごとにちょうど2~倍になります。$theta_0 slash pi$を2進法で書くと、2~倍は小数点を1~けた右へずらすことなので、$n$~回のあとの$x_n$は、$theta_0 slash pi$の2進法の$n + 1$~けた目から先だけで決まります。

  初めの状態を有限のけたしか知らなければ、その先は予測できません。
]

#step(4, [リアプノフ指数は$ln 2$])[
  $f'(x) = 4 (1 - 2 x) = 4 (1 - 2 sin^2 theta) = 4 cos 2 theta$です。$theta_0 slash pi$の2進法のけたがでたらめに並ぶ、ほとんどの$theta_0$では、$theta_n$は0から$pi$のあいだに一様に散らばり、長さ$ell$の区間に入る回数の割合が$ell slash pi$になります（この巻では証明しません）。

  そのため、和の平均は$theta$についての平均におきかえられ
  $ lambda = 1 / pi integral_0^pi ln abs(4 cos 2 theta) dif theta = ln 4 + 1 / pi integral_0^pi ln abs(cos 2 theta) dif theta = ln 4 - ln 2 = ln 2 $
  です。最後の積分は、$phi = 2 theta$とおくと$(1 slash (2 pi)) integral_0^(2 pi) ln abs(cos phi) dif phi = -ln 2$になります（確認問題6.2）。$theta$のずれが毎回2~倍になることと合っていて、図6.2の数値計算（$r = 4$で$lambda approx 0.693$）とも一致します。
]

#step(5, [予測できる回数])[
  初めの状態のずれが$xi_0$で、ずれが$Delta$をこえたら予測が外れたとみなすと、予測できる回数は$abs(xi_0) ee^(lambda n) = Delta$から
  $ n approx 1 / lambda ln (Delta / abs(xi_0)) $
  です。$r = 4$で$xi_0 = 10^(-10)$、$Delta = 0.1$なら、$n approx ln (10^9) slash ln 2 approx 30$~回で、図6.1と合います。初めの状態を100#sym.wj;万倍正確に知っても、予測できる回数は$ln (10^6) slash ln 2 approx 20$~回ふえるだけです。

  精度を上げても、予測の限界は対数でしか延びません。天気の予報に、2週間ほどの限界があると考えられているのは、このためです。
]

#part[リアプノフ指数で見る分岐図]

#step(6, [$r$を変えたリアプノフ指数])[
  図6.2は、ロジスティック写像のリアプノフ指数を数値計算した結果です。$r<r_infinity$で安定な周期軌道に落ち着くと、分岐点を除いて$lambda<0$です。

  周期倍分岐の点では傾きの積が$-1$になり、$lambda=0$です。周期軌道が$x=1 slash 2$を通ると、そこで$f'(x)=0$となるため、$lambda$は負の無限大になります。図では縦軸の下限で切っています。

  $r_infinity$をこえると$lambda > 0$の$r$が多くなり、その中に、3~周期の窓などの$lambda < 0$のすきまがはさまります。$r = 4$では$ln 2$です。
]

#zu("6.2", fig62, [ロジスティック写像のリアプノフ指数$lambda(r)$（数値。#h(1.2pt)$-2.5$より下は切ってある）。周期軌道のところで負、周期倍分岐の点で0、カオスのところで正になる。])

#misread[
  「カオスは、でたらめ（ランダム）な運動」は誤りです。カオスの式に偶然の要素はなく、同じ初めの状態からは何度計算しても同じ列が出て、短い先なら予測もできます（図6.1の30~回）。

  遠い先を予測できないのは、初めの状態を完全には知りえないからで、規則がないからではありません。
]

#stuck[
  #qa(
    [計算機の計算には丸めの誤差があります。計算機で求めたカオスの列は、信じてよいのですか。],
    [1~つ1~つの列は、ふつうの精度（16~けた）でも50~回ほど先では、本当に出る列とは別物です。それでも多くの系で、計算した列のすぐ近くに、少しちがう初めの状態からの本当の列があることが示されています（この巻では示しません）。リアプノフ指数のような平均の量も、計算で正しく求められます。],
  )
]

#summary[カオスは、決まった規則のもとで初めのちがいが指数関数で広がる運動です。\ 広がる速さはリアプノフ指数で測り、$r = 4$のロジスティック写像では$ln 2$です。]

#exercise("E6-0", [測定精度と予測時間],kind:[例題])[
2つの軌道の距離が予測の限界まで3~秒ごとに2~倍になるとします。距離は初めに0.25~mmで、8~mmに達すると予測を打ち切ります。

何秒先まで予測できますか。初めの距離だけを8#sym.wj;分の1にすると、予測時間は何秒延びますか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  安定な周期軌道のリアプノフ指数を求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$r = 2.8$のロジスティック写像で、軌道が固定点に落ち着くときの$lambda$を求めなさい。],
    [(2)　$r = 3.2$では、軌道は2~周期の軌道に落ち着きます。#box[第5節]ステップ6の結果を使って、$lambda$を求めなさい。],
    [(3)　(1)・（2）の$lambda$の符号は、近くの軌道について何を表していますか。],
  )
]

#exercise("s6.2", [6.2])[
  ステップ4の積分を求めます。$I = integral_0^(pi slash 2) ln sin x dif x$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$x = pi slash 2 - y$とおいて、#h(1.2pt)$integral_0^(pi slash 2) ln cos x dif x = I$を示しなさい。],
    [(2)　$2 I = integral_0^(pi slash 2) ln (sin x cos x) dif x$と$sin x cos x = (sin 2 x) slash 2$を使い、$I = -(pi slash 2) ln 2$を示しなさい。],
    [(3)　$(1 slash (2 pi)) integral_0^(2 pi) ln abs(cos phi) dif phi = -ln 2$を示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  テント写像$T(x) = 2 x$（$0 <= x <= 1 slash 2$）、$T(x) = 2 - 2 x$（$1 slash 2 < x <= 1$）を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　テント写像のリアプノフ指数を求めなさい（$x = 1 slash 2$を通らない軌道とします）。],
    [(2)　倍精度の計算（10進法で16~けたほど。初めの状態の誤差$10^(-16)$ほど）で、誤差が0.1をこえるまでの回数を見積もりなさい。],
    [(3)　初めの状態の誤差を$10^(-32)$にすると、予測できる回数はいくつふえますか。],
    [(4)　(1)〜（3）をもとに、テント写像の列が、決まった規則にしたがうのに遠い先は予測できない理由と、でたらめな列とのちがいを説明しなさい。],
  )
]

#deepdive[
  ローレンツは、この発見をもとに、1963~年に3~つの変数の簡単な式（ローレンツ方程式）を発表しました（#box[第7節]）。

  「ブラジルでの蝶のはばたきが、テキサスで竜巻を起こすか」という1972~年の講演の題から、初めの状態へのするどい依存は「バタフライ効果」とも呼ばれます。

  多次元の流れでは、微小なずれの向きによって伸び方が異なります。最も速く伸びる方向に注目したのが最大リアプノフ指数です。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([カオスを、初めのちがいが指数関数で広がる、くり返さない運動として説明できる], [ステップ1、図6.1、定義（カオス）、よくある誤解、手が止まりやすいところ、確認問題6.3(4)]),
  ([リアプノフ指数を定義し、計算して、符号から周期軌道とカオスを見分けられる], [ステップ2・6、定義（リアプノフ指数）、式を読む、図6.2、確認問題6.1・6.3(1)]),
  ([$r = 4$で$lambda = ln 2$を導き、予測できる回数を見積もれる], [ステップ3〜5、確認問題6.2・6.3(2)(3)]),
)

#nextsec([第7節　ストレンジアトラクタ])[
  カオスの軌道は、状態の空間のどこを動くのでしょうか。次の節では、3~次元の流れのローレンツ方程式と、2~次元の写像のエノン写像で、軌道が引きこまれる、整数でない次元をもつ集合（ストレンジアトラクタ）を調べます。
]
]
