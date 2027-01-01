#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S-E グラフ（横 E/(Nε) = x、縦 S/(N k_B) = s(x)）。はじめ x = 0.90、熱源なしの終わり x = 0.10、
// 熱源 k_B T = ε の接線（傾き 1、接点 x_T = 1/(e + 1) = 0.269）。S = s(0.90) の高さで、接線は x = x_T − (s(x_T) − s(0.90)) = 0.012
#let sx-of(x) = if x <= 0 or x >= 1 { 0 } else { -x * calc.ln(x) - (1 - x) * calc.ln(1 - x) }
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.4
  let sy = 5.4
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let xT = 1 / (calc.exp(1) + 1)
  let yT = sx-of(xT)
  let y0 = sx-of(0.9)
  let xl = xT - (yT - y0)
  line((-0.2, 0), (1.07 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 0.86 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.075 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$E \/ (N epsilon)$])
  content((0, 0.87 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$S \/ (N k_upright(B))$])
  for (x, t) in ((0.1, [0.10]), (xT, [0.269]), (0.9, [0.90]), (1, [1])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.13), anchor: "north", lab(size: 8.5pt, fill: c.sub, t))
  }
  line((xT * sx, 0), (xT * sx, yT * sy), stroke: dot)
  line((0.1 * sx, 0), (0.1 * sx, y0 * sy), stroke: dot)
  line((0.9 * sx, 0), (0.9 * sx, y0 * sy), stroke: dot)
  fplot(x => sx-of(x), 0.0005, 0.9995, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  // 接線
  let xa = -0.03
  let xb = 0.5
  line((xl * sx, y0 * sy), (xb * sx, (yT + (xb - xT)) * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((xb * sx + 0.08, (yT + (xb - xT)) * sy - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.orange)[傾き $1 \/ T$ の接線])
  // w(T)
  line((xl * sx, y0 * sy), (0.9 * sx, y0 * sy), stroke: (paint: c.red, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.45))
  content((0.6 * sx, y0 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.red)[$w(T) = 0.888 thin N epsilon$])
  // 熱源なし
  line((0.1 * sx, 0.17 * sy), (0.9 * sx, 0.17 * sy), stroke: (paint: c.green, thickness: 1.0pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.4))
  content((0.5 * sx, 0.17 * sy - 0.06), anchor: "north", lab(size: 8.5pt, fill: c.green)[熱源なし：$0.80 thin N epsilon$])
  circle((0.9 * sx, y0 * sy), radius: 0.075, fill: c.ink, stroke: none)
  content((0.9 * sx + 0.14, y0 * sy + 0.06), anchor: "west", lab(size: 8.5pt)[はじめ])
  circle((xT * sx, yT * sy), radius: 0.075, fill: c.orange, stroke: none)
  circle((0.1 * sx, y0 * sy), radius: 0.065, fill: c.green, stroke: none)
})

// 図2：2つの熱源と仕事。T_H = −1.0 K から 1.0 J、T_L = 0.50 K から 0.5 J、仕事 1.5 J
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (3.1, 0.95), fill: c.red-l, stroke: 0.8pt + c.red, radius: 0.08)
  content((1.55, 0.475), lab(size: 8.5pt, fill: c.red)[$T_"H" = -1.0$~K の熱源])
  rect((8.3, 0), (11.4, 0.95), fill: c.blue-l, stroke: 0.8pt + c.blue, radius: 0.08)
  content((9.85, 0.475), lab(size: 8.5pt, fill: c.blue)[$T_"L" = 0.50$~K の熱源])
  circle((5.7, 0.475), radius: 0.62, fill: c.gray-l, stroke: 0.8pt + c.sub)
  content((5.7, 0.475), lab(size: 8.5pt)[熱機関])
  arr((3.2, 0.475), (5.0, 0.475), color: c.red, w: 1.6pt)
  content((4.1, 0.6), anchor: "south", lab(size: 8.5pt, fill: c.red)[1.0 J])
  arr((8.2, 0.475), (6.4, 0.475), color: c.blue, w: 1.1pt)
  content((7.3, 0.6), anchor: "south", lab(size: 8.5pt, fill: c.blue)[0.5 J])
  arr((5.7, -0.2), (5.7, -1.15), color: c.green, w: 2pt)
  content((5.86, -0.75), anchor: "west", lab(size: 8.5pt, fill: c.green)[仕事 1.5 J])
})

#solution([4], level: "hatten", title: [負の温度から、仕事を取り出す], aim: [仕事の上限を「全体のエントロピーは減らない」だけから決め、負の温度の熱源で、熱力学のどこが変わり、どこが変わらないかを見分けること。], fuda: "35-4, 35-5, 35-8, 32-6", back: [第4節のエントロピー増大則、第5節の統計力学的温度、第8節の2準位系と負の温度、第32巻のトムソンの原理])[
  #plan[
    仕事を受け取るおもりのエントロピーは変わりません。ですから、上限を決めるのは「2準位系と熱源のエントロピーの和が減らない」という条件だけです。どんな操作をするかは、知らなくても済みます。

    (1) は2準位系だけ、(2) は熱源を足した条件で、終わりの割合 $x$ をいろいろに動かして、いちばん大きな仕事を探します。(3) では、負の温度の熱源は、熱を出すとエントロピーが増えることに注目します。
  ]
  #solve[
    #strong[(1)]　熱のやりとりがないので、2準位系のエントロピーは減れません。終わりの割合を $x$ とすると、条件は $s(x) >= s(0.90)$ です。$s(x)$ は $x = 1 \/ 2$ で最大の、左右対称な山の形なので、$s(0.10) = s(0.90)$ で、条件を満たすのは $0.10 <= x <= 0.90$ です。

    取り出した仕事は、エネルギーの減り $N epsilon (0.90 - x)$ です。いちばん大きいのは $x = 0.10$ のときです。
    $ w = N epsilon (0.90 - 0.10) = 0.80 N epsilon $
    全部の要素の上下をいっせいに入れかえると、$x$ は $0.90$ から $0.10$ になるので、この上限に届きます。

    1 mol では $N k_upright(B) = R$ なので、$N epsilon = R times (epsilon \/ k_upright(B)) = 8.314 times 2.0 = 16.6$~J です。$0.80$ 倍して 13.3 J です。

    #kotae[上限は $0.80 N epsilon$。1 mol で 13.3 J。]

    #strong[(2)]　#strong[条件を書く]　熱源から2準位系へ入る熱を $Q$ とします。熱源のエントロピーの変化は $-Q \/ T$ です。全体のエントロピーは減らないので、次の不等式が成り立ちます。
    $ N k_upright(B) [s(x) - s(x_0)] - Q / T >= 0, quad "つまり" quad Q <= N k_upright(B) T [s(x) - s(x_0)] $
    仕事は、2準位系のエネルギーの減りと、熱源から入った熱の和です。
    $ w = N epsilon (x_0 - x) + Q <= N epsilon (x_0 - x) + N k_upright(B) T [s(x) - s(x_0)] $

    #strong[$x$ を選ぶ]　右辺を $x$ で微分して0とおきます。$s'(x) = ln ((1 - x) \/ x)$ です。
    $ - epsilon + k_upright(B) T ln (1 - x) / x = 0, quad "つまり" quad x_T = 1 / (ee^(epsilon \/ (k_upright(B) T)) + 1) $
    $s(x)$ は上に凸なので、ここで最大です。$x_T$ は、温度 $T$ でつり合ったときの割合です。2準位系を、熱源とつり合うところまで使いきると、仕事がいちばん多くなります。
    $ w(T) = N epsilon (x_0 - x_T) + N k_upright(B) T [s(x_T) - s(x_0)] $
    この上限には、いくらでも近づけます。上下を入れかえて $x = 0.10$ にし、熱を入れずに準位の差をゆっくり変えて、熱源と同じ温度にします。そのあと熱源に触れさせたまま、準位の差をゆっくり $epsilon$ にもどします。

    #strong[$k_upright(B) T = epsilon$ の値]　$x_T = 1 \/ (2.72 + 1) = 0.269$ です。
    $ w = N epsilon (0.90 - 0.269) + N epsilon (0.582 - 0.325) = (0.631 + 0.257) N epsilon = 0.888 N epsilon $
    1つ目が2準位系のエネルギーの減り、2つ目が熱源からもらった熱です。

    #strong[いちばん小さくなる温度]　$w(T)$ は、右辺を $x$ について最大にした値です。どの $x$ での値よりも大きいか、等しくなります。そこで $x = 0.10$ を入れてみます。$s(0.10) = s(0.90)$ なので、熱の項が消えます。
    $ w(T) >= N epsilon (0.90 - 0.10) + 0 = 0.80 N epsilon $
    この不等式は、どの温度でも成り立ちます。等しくなるのは、最大になる場所 $x_T$ がちょうど $0.10$ のときだけです。$ee^(epsilon \/ (k_upright(B) T)) = 0.90 \/ 0.10 = 9$ から、$k_upright(B) T = epsilon \/ ln 9 approx 0.455 epsilon$ です。

    このとき $Q = 0$ で、熱源は使われません。上下を入れかえただけで、はじめから熱源と同じ温度になるからです。これより高温の熱源からは熱をもらえて、低温の熱源には熱を捨てられます。どちらでも、仕事は $0.80 N epsilon$ より多くなります。

    #strong[グラフで読む]　熱源の温度 $T$ は、傾き $1 \/ T$ の直線で表せます。グラフの接線のうち、この傾きのものは、$x_T$ の点で接します（図1）。接線の上で、高さが、はじめの $S_0$ と同じになる点のエネルギーを $E'$ とします。接点のエネルギーを $E_T$、エントロピーを $S_T$ とすると、$S_0 = S_T + (E' - E_T) \/ T$ です。
    $ E_0 - E' = (E_0 - E_T) + T (S_T - S_0) = w(T) $
    $w(T)$ は、はじめの点から接線までの、横の距離です。

    #zu([1], fig1, [2準位系の $S$-$E$ グラフ。破線は $k_upright(B) T = epsilon$ の熱源の傾きをもつ接線。はじめの点から接線まで、真横に測った長さ（赤）が $w(T)$。熱源を使わないと、山の反対側の同じ高さの点までの長さ（緑）になる。])

    #kotae[$w(T) = N epsilon (x_0 - x_T) + N k_upright(B) T [s(x_T) - s(x_0)]$、$x_T = 1 \/ (ee^(epsilon \/ (k_upright(B) T)) + 1)$。\
    $k_upright(B) T = epsilon$ では $0.888 N epsilon$（2準位系から $0.631 N epsilon$、熱源から $0.257 N epsilon$）。\
    最小は $k_upright(B) T = epsilon \/ ln 9 = 0.455 epsilon$ のときの $0.80 N epsilon$ で、熱源との熱のやりとりが0。グラフでは、はじめの点から接線までの横の長さ。]

    #strong[(3)]　#strong[負の温度の熱源だけのとき]　くり返しが落ち着くと、$M$ 個の要素は、熱源に触れるたびに割合 $0.90$ になり、入れかえるたびに $0.10$ になります。触れているあいだに、割合が $0.10$ から $0.90$ へ増えるので、もらう熱は $0.80 M epsilon$ です。入れかえでは、同じ $0.80 M epsilon$ が仕事として出てきます。もらった熱が、全部、仕事になりました。

    エントロピーを数えます。$M$ 個の要素は、1回まわるともとにもどるので、変化は0です。熱源の温度は、割合 $0.90$ の2準位系の温度です。
    $ 1 / T_"H" = k_upright(B) / epsilon ln (0.10 / 0.90) = - (k_upright(B) ln 9) / epsilon $
    熱源は熱 $0.80 M epsilon$ を失うので、エントロピーの変化は次のようになります。
    $ Delta S = - (0.80 M epsilon) / T_"H" = 0.80 ln 9 thin M k_upright(B) approx 1.76 M k_upright(B) > 0 $
    負の温度の系では、エネルギーが減ると状態数が増えます。熱を全部仕事に変えても、全体のエントロピーは増えるので、増大則と食いちがいません。

    #strong[正の温度の熱源も使うとき]　1サイクルで、負の温度の熱源から熱 $Q_"H"$、正の温度の熱源から熱 $Q_"L"$ をもらうとします。熱機関はもとにもどるので、仕事は $w = Q_"H" + Q_"L"$ です。2つの熱源のエントロピーの和は減りません。
    $ - Q_"H" / T_"H" - Q_"L" / T_"L" >= 0, quad "つまり" quad Q_"L" <= - T_"L" / T_"H" Q_"H" = T_"L" / abs(T_"H") Q_"H" $
    $T_"H" < 0$ なので、右辺は正です。正の温度の熱源からも、熱をもらえます。
    $ w <= (1 + T_"L" / abs(T_"H")) Q_"H" $

    $T_"H" = -1.0$~K、$T_"L" = 0.50$~K では、$1 + 0.50 = 1.5$ です。1 J もらうごとに、仕事は 1.5 J までです（図2）。余分の 0.5 J は $T_"L"$ の熱源から来るので、エネルギーの保存とは食いちがいません。

    #zu([2], fig2, [負の温度の熱源と正の温度の熱源のあいだで動く熱機関の、上限のとき。どちらの熱源からも熱をもらう。エントロピーは、$T_"H"$ の熱源が 1.0 J/K 増え、$T_"L"$ の熱源が 1.0 J/K 減る。])

    #strong[トムソンの原理]　原理のもとにあるのは、「1つの熱源のエントロピーを減らすだけで、ほかに変化を残さないことはできない」ということです。正の温度の熱源は、熱を失うとエントロピーが減ります。だから、熱をすべて仕事に変えられません。負の温度の熱源は、熱をもらうとエントロピーが減ります。できないことの向きが、逆になります。

    #kotae[もらう熱も仕事も $0.80 M epsilon$。熱源のエントロピーが $1.76 M k_upright(B)$ 増えるので、増大則と食いちがわない。\
    $T_"L"$ の熱源も使うと、1 J につき 1.5 J まで。\
    言いかえ：「仕事をすべて熱に変えて、負の温度の1つの熱源に渡し、ほかに変化を残さないことはできない」。]
  ]
  #verify(
    unit: [$N k_upright(B) T s$ は (J/K)·K = J で、$N epsilon$ と同じ単位です。$T_"L" \/ T_"H"$ には単位がありません。],
    limit: [$T -> 0$ では $x_T -> 0$ で、$w(T) -> 0.90 N epsilon$ です。温度0に近い熱源には、ほとんど熱を渡さずにエントロピーを捨てられるので、はじめのエネルギーが全部、仕事になります。$T_"L" -> 0$ では、(3) の上限は1に近づき、負の温度の熱源だけのときの値にもどります。],
    number: [図1の接線の式で、(2) の値を確かめます。$k_upright(B) T = epsilon$ なら、この図での傾きは1です。接点 $(0.269, 0.582)$ から高さ $0.325$ まで下がるには、横に $0.257$ だけ左へ動くので、$0.269 - 0.257 = 0.012$ です。はじめの点からの距離は $0.90 - 0.012 = 0.888$ で、一致します。],
  )
  #pitfall[
    #slip([(1) で、全部の要素を下へ落とせば $0.90 N epsilon$ を取り出せるとする], [終わりの状態は並び方が1通りで、エントロピーが0です。捨てる先がないのに、エントロピーが減っています。], [はじめの $s(0.90) = 0.325$ と、終わりの $s(0) = 0$ を比べると気づけます。この値に近づけるのは、とても冷たい熱源があるときだけです。])
    #slip([(2) の答えを、2準位系のエネルギーの減り $0.631 N epsilon$ だけとする], [割合が $x_T$ に近づくあいだに、熱源から熱をもらえることを忘れています。], [熱源のない (1) の $0.80 N epsilon$ より小さくなります。使えるものが増えたのに、上限が下がるはずはありません。])
    #slip([(3) の効率の上限を $1 - T_"L" \/ abs(T_"H") = 0.5$ とする], [負の温度の符号を落としています。], [熱源 $T_"H"$ は、1 J を失うとエントロピーが 1.0 J/K 増えます。熱を捨てる必要がないので、上限が1より小さくなるのは、おかしいと気づけます。])
  ]
  #further[
    (2) の $w(T)$ は、熱源の温度 $T$ で作ったヘルムホルツの自由エネルギー $E - T S$ の減りです。上の準位にいるもののほうが多い状態から、光としてエネルギーを取り出すしくみは、第55巻第8節「レーザー」で学びます。
  ]
]
