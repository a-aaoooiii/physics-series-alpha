#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：2~準位系のエントロピーS/(N k_B) = s(x)（x = E/(Nε) = n/N）。x = 1/2で最大のln 2。左半分は傾きが正（T > 0）、右半分は負（T < 0）。
#let s-of(x) = if x <= 0 or x >= 1 { 0 } else { -x * calc.ln(x) - (1 - x) * calc.ln(1 - x) }
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.5
  let sy = 4.0
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.9 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash (N epsilon)$])
  content((0.06, 0.92 * sy), anchor: "south-west", lab(size: 8pt)[$S slash (N k_"B")$])
  for (xv, t) in ((0.5, "1/2"), (1, "1")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  line((0, calc.ln(2) * sy), (-0.08, calc.ln(2) * sy), stroke: 0.5pt + c.sub)
  content((-0.12, calc.ln(2) * sy), anchor: "east", lab(size: 8pt)[$ln 2$])
  fplot(x => s-of(x), 0.0005, 0.9995, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  // 接線（傾き = 1/Tをk_B/ε の単位で）
  for (x0, col) in ((0.2, c.orange), (0.8, c.red)) {
    let sl = calc.ln((1 - x0) / x0)
    let y0 = s-of(x0)
    line(((x0 - 0.13) * sx, (y0 - 0.13 * sl) * sy), ((x0 + 0.13) * sx, (y0 + 0.13 * sl) * sy), stroke: 0.9pt + col)
    circle((x0 * sx, y0 * sy), radius: 0.05, fill: col, stroke: none)
  }
  content((0.27 * sx, 0.25 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[傾き$> 0$：$T > 0$])
  content((0.73 * sx, 0.25 * sy), anchor: "north", lab(size: 8pt, fill: c.red)[傾き$< 0$：$T < 0$])
})

// 図8.2：2~準位系の熱容量C/(N k_B) = (βε/2)² / cosh²(βε/2)（横はk_B T/ε）。k_B T ≈ 0.42ε で最大 ≈ 0.44（ショットキーの山）。
#let cap(t) = { let a = 1 / (2 * t); let ch = (calc.exp(a) + calc.exp(-a)) / 2; a * a / (ch * ch) }
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 6.0
  line((0, 0), (3.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (0, 0.56 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.22 * sx, 0), anchor: "west", lab(size: 8pt)[$k_"B" T slash epsilon$])
  content((0.06, 0.57 * sy), anchor: "south-west", lab(size: 8pt)[$C slash (N k_"B")$])
  for (xv, t) in ((1, "1"), (2, "2"), (3, "3")) {
    line((xv * sx, 0), (xv * sx, -0.08), stroke: 0.5pt + c.sub)
    content((xv * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((-0.1, -0.12), anchor: "north-east", lab(size: 8pt)[0])
  for (yv, t) in ((0.2, "0.2"), (0.4, "0.4")) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(t => cap(t), 0.04, 3.1, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  line((0.417 * sx, 0), (0.417 * sx, 0.439 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.5 * sx, 0.46 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$k_"B" T approx 0.42 epsilon$で最大])
})

// 図8.3：1/T（k_B/ε を単位）をE/(Nε)の関数として描く。ln((1 − x)/x)はx = 1/2で0を横切る。下は、温度を「冷たい → 熱い」の順に並べた目盛り。
#let fig83 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.5
  let sy = 0.45
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -4.4 * sy), (0, 4.6 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash (N epsilon)$])
  content((0.06, 4.65 * sy), anchor: "south-west", lab(size: 8pt)[$epsilon slash (k_"B" T)$])
  for (xv, t) in ((0.5, "1/2"), (1, "1")) {
    line((xv * sx, 0), (xv * sx, 0.08), stroke: 0.5pt + c.sub)
    content((xv * sx + 0.06, 0.12), anchor: "south-west", lab(size: 8pt)[#t])
  }
  for (yv, t) in ((2, "2"), (4, "4"), (-2, "−2"), (-4, "−4")) {
    line((0, yv * sy), (-0.08, yv * sy), stroke: 0.5pt + c.sub)
    content((-0.12, yv * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(x => calc.ln((1 - x) / x), 0.015, 0.985, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  content((0.12 * sx, 3.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$T > 0$])
  content((0.88 * sx, -3.0 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$T < 0$])
  // 冷たい → 熱いの並び
  let yb = -5.6 * sy
  line((0, yb), (1.0 * sx, yb), stroke: 0.8pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for (xv, t) in ((0.0, "+0 K"), (0.5, "±∞"), (1.0, "−0 K")) {
    line((xv * sx, yb - 0.07), (xv * sx, yb + 0.07), stroke: 0.6pt + c.sub)
    content((xv * sx, yb - 0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.25 * sx, yb + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[冷たい])
  content((0.82 * sx, yb + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[熱い])
})

#opener(no: 8, title: [2~準位系と負の温度], subtitle: [エネルギーに上限がある系では、温度が負になることがある])

#goals(time: [80〜100分],
  [$N$~個の要素がそれぞれ2~つのエネルギーのどちらかをとる#strong[2~準位系]で、状態数とエントロピーをエネルギーの関数として求められる],
  [温度とエネルギーの関係から、上の準位にいる割合$1 slash (ee^(epsilon slash (k_"B" T)) + 1)$と熱容量を導ける],
  [上の準位にいる数が半分を超えると、エントロピーがエネルギーとともに減り、#strong[負の温度]になることを説明できる],
)

#prereq[第1・4・5節（左右に分かれる分子の状態数、ボルツマンのエントロピー、統計力学的温度）、第32巻第4節（熱容量）、第34巻第6節（スターリングの公式）、第2巻第4・7節（テイラー展開、双曲線関数）]

#part[なぜこれが必要？]

第5・6節で扱った単振動の集まりや気体では、エネルギーを増やすほど状態数が増え、温度はいつも正でした。

ここで考える2~準位系では、すべての要素が上の準位にそろうと、並び方が1~通りになり、エントロピーは0に戻ります。

この節では、いちばん簡単な、エネルギーが2~通りしかない要素の集まりを数えます。結晶に固定された原子の小さな磁石が、磁場と同じ向きと逆向きの2~通りしかとらない場合などが、その例です。

数え方は第1節の左右の分子とまったく同じですが、そこから、熱容量の山や、負の温度という意外な結果が出てきます。

#recall(src: [第1・4・5節、第32巻第4節、第34巻第6節、第2巻第4・7節])[
  - 左右に分かれる分子（第1節）：$N$~個のうち$n$~個が左にいる状態数は$binom(N, n)$で、$x = n slash N$として
    $ ln binom(N, n) approx N s(x), quad s(x) = -x ln x - (1 - x) ln (1 - x), quad s'(x) = ln (1 - x) / x $
    でした。
  - エントロピーと温度（第4・5節）：$S = k_"B" ln W$、$1 slash T = (partial S slash partial E)_(V, N)$です。2~つの系を触れ合わせると、全体のエントロピーが増える向き、つまり$1 slash T$の小さい系から大きい系へ、エネルギーが移ります。
  - 熱容量（第32巻第4節）：入った熱と温度の上がりの比です。仕事をしない系では、入った熱はエネルギーの増加なので、$C = upright(d) E slash upright(d) T$です。
  - スターリングの公式（第34巻第6節）：$ln n! approx n ln n - n$です。
  - 双曲線関数（第2巻第4・7節）：$cosh x=(ee^x+ee^(-x)) slash 2$、$sinh x=(ee^x-ee^(-x)) slash 2$、$tanh x=sinh x slash cosh x$です。$upright(d) cosh x slash upright(d) x=sinh x$で、$x=0$のまわりで2次まで展開すると$cosh x approx 1+x^2 slash 2$です。
]

#part[2~準位系を数える]

#step(1, [2~つのエネルギーをとる要素])[
  $N$~個の要素が、互いに影響し合わずに並んでいます。どの要素も、エネルギー0の下の準位か、エネルギー$epsilon > 0$の上の準位の、どちらかにいます。

  要素の位置は動かず、ほかのエネルギーは考えません。このような系を#strong[2~準位系]（two-level system）と呼びます。

  上の準位にいる要素が$n$~個なら、エネルギーは$E = n epsilon$です。どの$n$~個が上にいるかの選び方が微視状態なので、状態数は
  $ W(n) = binom(N, n) $
  です。第1節で左右の分子を数えたときと同じです。ここではエネルギーに上限$N epsilon$があります。同じエネルギーの配置は等確率とし、各準位の状態は1つとします。
]

#step(2, [エントロピーは山の形])[
  第1節と同じくスターリングの公式を使うと、$x = n slash N = E slash (N epsilon)$として
  $ S(E) = k_"B" ln binom(N, n) approx N k_"B" s(x), quad s(x) = -x ln x - (1 - x) ln (1 - x) $
  です。$S$は、$E = 0$（全部が下）と$E = N epsilon$（全部が上）で0、$E = N epsilon slash 2$で最大の$N k_"B" ln 2$になる山の形です（図8.1）。
]

#zu("8.1", fig81, [2~準位系のエントロピー。最大エネルギーの半分$N epsilon slash 2$までは、エネルギーとともにエントロピーが増え（接線の傾きが正で$T > 0$）、それを超えると減る（傾きが負で$T < 0$）。])

#step(3, [温度と、上にいる割合])[
  $E = n epsilon$なので、$E$の変化は$n$の変化の$epsilon$~倍で、$x$の変化は$n$の変化の$1 slash N$~倍です。温度の定義から
  $ 1 / T = (dif S) / (dif E) = 1 / epsilon (dif S) / (dif n) = (k_"B") / epsilon s'(x) = (k_"B") / epsilon ln (N - n) / n $
  です。$epsilon slash (k_"B" T) = ln ((N - n) slash n)$を$n$について解くと、$(N - n) slash n = ee^(epsilon slash (k_"B" T))$なので
  $ n / N = 1 / (ee^(epsilon slash (k_"B" T)) + 1), quad E = (N epsilon) / (ee^(epsilon slash (k_"B" T)) + 1) $
  です。
]

#readeq[
  - #strong[意味]：低温（$k_"B" T << epsilon$）では$n slash N approx ee^(-epsilon slash (k_"B" T))$で、上の準位にはほとんどいません。高温（$k_"B" T >> epsilon$）では$ee^(epsilon slash (k_"B" T)) -> 1$なので$n slash N -> 1 slash 2$で、半分ずつに近づきます。温度を上げても、上の準位のほうが多くなることはありません。
  - #strong[単位]：$epsilon slash (k_"B" T)$はJ ÷ #box[(J/K × K)]で、単位のない数です。
  - #strong[符号]：$n < N slash 2$なら$(N - n) slash n > 1$で、$T > 0$です。
]

#step(4, [熱容量の山])[
  $beta = 1 slash (k_"B" T)$と書くと、$E = N epsilon slash (ee^(beta epsilon) + 1)$です。この$E$を$T$で微分します。$beta$は$T$の関数で、$dif beta slash upright(d) T = -1 slash (k_"B" T^2)$なので
  $ C = (dif E) / (dif T) = (N epsilon ee^(beta epsilon) epsilon) / (ee^(beta epsilon) + 1)^2 times 1 / (k_"B" T^2) = N k_"B" (beta epsilon)^2 ee^(beta epsilon) / (ee^(beta epsilon) + 1)^2 $
  です。分母を$(ee^(beta epsilon) + 1)^2 = ee^(beta epsilon) (ee^(beta epsilon slash 2) + ee^(-beta epsilon slash 2))^2 = 4 ee^(beta epsilon) cosh^2 (beta epsilon slash 2)$と書きかえると
  $ C = N k_"B" (beta epsilon slash 2)^2 / (cosh^2 (beta epsilon slash 2)) $
  です。低温では$cosh$が指数関数的に大きくなって$C -> 0$、高温では$beta epsilon -> 0$で$C -> 0$なので、その間に山があります（図8.2）。

  山は$k_"B" T approx 0.42 epsilon$にあり、高さは約$0.44 N k_"B"$です（下の「式を読む」の確かめ）。
]

#zu("8.2", fig82, [2~準位系の熱容量。低温でも高温でも0に近づき、$k_"B" T approx 0.42 epsilon$で最大になる。正の高温では平均エネルギーが$N epsilon slash 2$に近づく。])

#readeq[
  - #strong[意味]：低温では上の準位にいる要素がごくわずかです。高温では上下にほぼ半数ずつ分かれ、温度を上げても割合がほとんど変わりません。その間でエネルギーの温度に対する傾き、つまり熱容量が最大になります。
  - #strong[確かめ]：山の位置を求めます。$y = beta epsilon slash 2$とすると$C$は$y^2 slash cosh^2 y$に比例し、$y$で微分すると$(2 y slash cosh^2 y)(1 - y tanh y)$なので、山では$y tanh y = 1$です。数値で解くと$y approx 1.20$です。山の位置は$k_"B" T = epsilon slash (2 y) approx 0.42 epsilon$で、高さは$N k_"B"$を単位に$1.20^2 slash cosh^2 1.20 approx 0.44$です。
]

#part[負の温度]

#step(5, [上の準位のほうが多いと、温度は負])[
  ステップ3の$1 slash T = (k_"B" slash epsilon) ln ((N - n) slash n)$は、$n > N slash 2$では$(N - n) slash n < 1$なので負です（図8.3）。エネルギーを増やすとエントロピーが減るので、$partial S slash partial E < 0$で、温度は負になります。

  $n$を増やしていくと、$1 slash T$は正の大きな値から減っていき、$n = N slash 2$で0を通って、負の大きな値へ移ります。

  半数に近づくとき、温度は下からなら$+infinity$へ、上からなら$-infinity$へ向かいます。ちょうど半数では$1 slash T=0$で、有限の温度は定まりません。熱が移る向きは、温度の逆数を比べれば分かります。

  実際、負の温度$T_1 < 0$の系を、正の温度$T_2 > 0$の系と触れ合わせると、系1から系2へエネルギー$dif E > 0$が移るときの全体のエントロピーの変化は
  $ dif S = (1 / T_2 - 1 / T_1) dif E > 0 $
  です（$1 slash T_1 < 0 < 1 slash T_2$）。エネルギーは、負の温度の系から正の温度の系へ移ります。
]

#zu("8.3", fig83, [2~準位系の$epsilon slash (k_"B" T)$（$1 slash T$に比例）。エネルギーが$N epsilon slash 2$を超えると負になる。下の目盛りは、冷たいほうから熱いほうへの並び（$+0$~K、$+infinity$と$-infinity$、$-0$~Kの順）。])

#definition(title: [定義　負の温度])[
  $(partial S slash partial E)_(V, N) < 0$となる系の温度は負です。これを#strong[負の温度]（negative temperature）と呼びます。

  この系では上の準位に半数を超える要素がいると、エネルギーを増やすほど状態数が減ります。ここで数えるのはそのエネルギーでの状態数です。$E$以下の累積状態数は減らないので、第3節の近似に置き換えることはできません。
]

#example("read-9",split:false,title: [同じエントロピーで、温度の符号が逆])[
  $epsilon slash k_"B" = 1.0$~Kの2~準位系が、温度$T = 0.50$~Kで平衡にあります。上の準位にいる割合は
  $ n / N = 1 / (ee^(1.0 slash 0.50) + 1) = 1 / (ee^2 + 1) approx 0.12 $
  です。ここで、何らかの方法で、全部の要素の上下をいっせいに入れかえると、上にいる割合は$0.88$になります。

  入れかえても並び方の数は変わらない（$binom(N, n) = binom(N, N - n)$）ので、エントロピーは同じです。けれども、$ln ((N - n) slash n) = ln (0.12 slash 0.88) approx -2.0$なので、温度は$T = epsilon slash (k_"B" times (-2.0)) = -0.50$~Kです。
]

#stuck[
  #qa(
    [負の温度とは、絶対零度よりも冷たいということですか。],
    [いいえ。負の温度は、どんな正の温度より熱い状態です。温度より、$1 slash T$（あるいは$beta = 1 slash (k_"B" T)$）で考えると分かりやすくなります。$beta$は、いちばん冷たい$+infinity$から0を通って、いちばん熱い$-infinity$へと、なめらかにつながっています。],
  )
  #qa(
    [気体では、負の温度にならないのですか。],
    [なりません。気体の運動エネルギーには上限がなく、状態数はエネルギーとともにいつまでも増えるので、$partial S slash partial E > 0$です。負の温度が現れるのは、2~準位系のようにエネルギーに上限がある部分が、ほかの部分（原子の振動など）から切り離されているときだけです。],
  )
]

#misread[
  「温度を上げ続ければ、いつか上の準位にいる要素のほうが多くなる」は誤りです。ステップ3のとおり、正の温度を限りなく高くしても、上にいる割合は$1 slash 2$に近づくだけです。

  上のほうが多い状態（負の温度）は、#study-ref("read-9")[解説例「同じエントロピーで、温度の符号が逆」]のように上下をいっせいに入れかえるなど、熱を加える以外の方法で作ります。
]

#summary[2~準位系では、上にいる割合は$1 slash (ee^(epsilon slash (k_"B" T)) + 1)$で、熱容量に山があります。\ 上のほうが多いと$partial S slash partial E < 0$で温度は負になり、どの正の温度より熱い状態です。]

#exercise("E8-0", [上の準位と下の準位を入れ替える],kind:[例題])[
同じ2つの準位を持つ独立な要素が多数あり、各準位には1つずつ状態があります。準位差を$epsilon$、ボルツマン定数を$k_"B"$として$epsilon slash k_"B"=3.0$~Kです。

上の準位にいる割合は初め0.20です。外から一斉に上下を入れ替えたとき、前後の温度とエントロピーの変化を求めてください。各配置は同じエネルギーのもとで等確率とします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  4~個の要素の2~準位系を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$E = 0, epsilon, 2 epsilon, 3 epsilon, 4 epsilon$のそれぞれの状態数とエントロピー（$k_"B"$を単位）を求めなさい。],
    [(2)　エントロピーが同じになるエネルギーの組をすべて答えなさい。],
  )
]

#exercise("s8.2", [8.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$k_"B" T = epsilon$、$2 epsilon$のときの、上の準位にいる割合$n slash N$を求めなさい。],
    [(2)　上にいる割合が$0.25$になる温度と、$0.75$になる温度を、$epsilon slash k_"B"$を単位として求めなさい。],
  )
]

#exercise("s8.3", [8.3])[
  この問では$beta=1 slash (k_"B" T)$です。2~準位系の熱容量$C = N k_"B" (beta epsilon slash 2)^2 slash cosh^2 (beta epsilon slash 2)$について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$k_"B" T = epsilon$と$k_"B" T = 2 epsilon$のときの$C slash (N k_"B")$を求めなさい。],
    [(2)　高温（$beta epsilon << 1$）では、$C$がおよそ$N k_"B" (epsilon slash (2 k_"B" T))^2$と、温度の2乗に反比例して小さくなることを示しなさい。],
  )
]

#deepdive[
  1951年、パーセルとパウンドは、結晶の中の原子核の小さな磁石の集まりで、磁場の向きを急に反転させ、負の温度の状態を作りました。

  原子核の向きは、結晶の原子の振動とはゆっくりとしかエネルギーをやりとりしないので、しばらくのあいだ、それだけで平衡になったのです。

  上の準位のほうが多い状態は、レーザーで光を強めるしくみにも使われます（第55巻第8節「レーザー」）。

  磁場の中の小さな磁石の集まりが、温度とともにどれだけそろうかは、第37巻第2節「常磁性」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2~準位系の状態数とエントロピーを、エネルギーの関数として求められる], [ステップ1・2、図8.1、確認問題8.1]),
  ([上の準位にいる割合と熱容量を導ける], [ステップ3・4、式を読む、図8.2、第2巻#box[第4・7節]、確認問題8.2・8.3]),
  ([上の準位のほうが多いと温度が負になることを説明できる], [ステップ5、図8.3、定義、#study-ref("read-9")[解説例「同じエントロピーで、温度の符号が逆」]、よくある誤解、確認問題8.1・8.2]),
)

#nextsec([第36巻　統計力学Ⅱ])[
  エネルギーを熱浴とやりとりする系の確率（カノニカル分布）を導き、分配関数ひとつから、自由エネルギーや理想気体の性質をまとめて計算します。
]
]
