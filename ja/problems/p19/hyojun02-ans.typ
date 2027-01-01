#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：届く高さ h/d と B/Bc
#let fig-height = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.45, 2.3)
  xy-axes(x1: 3, y1: 1, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [$B \/ B_upright(c)$], yl: [$h \/ d$], pad: 0.3)
  line((sx, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, sy), (sx, sy), stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(t => 1 / (t * t), 1, 3, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.5 * sx, sy - 0.1), anchor: "north", lab(size: 8pt)[届く])
  content((1.75 * sx, 0.62 * sy), anchor: "west", lab(size: 8pt)[$(B_upright(c) \/ B)^2$])
})
// 図2(b)：B = Bc のときの、速さの2乗（実線、直線）と、磁束で決まる v_x の2乗（3通り）。縦軸は 2eV/m を単位
#let fig-energy = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.0, 2.3)
  xy-axes(x1: 1, y1: 1, sx: sx, sy: sy, xt: (0.5, 1), yt: (0.5, 1), xl: [$y \/ d$], yl: [速さの2乗], pad: 0.3)
  fplot(u => u, 0, 1, sx: sx, sy: sy, n: 2, stroke: (paint: c.ink, thickness: 1.4pt))
  fplot(u => u * u, 0, 1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.1pt))
  fplot(u => if u < 0.5 { 0 } else { calc.pow(2 * u - 1, 2) }, 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  fplot(u => calc.min(4 * u * u, 1), 0, 1, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.1pt, dash: "dash-dotted"))
  circle((0.25 * sx, 0.25 * sy), radius: 0.06, fill: c.red, stroke: none)
  content((0.36 * sx, 0.84 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[(c)])
  content((0.60 * sx, 0.30 * sy), anchor: "west", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.green)[(a)]))
  content((0.80 * sx, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[(b)])
  content((0.70 * sx, 0.80 * sy), anchor: "center", lab(size: 8pt)[$v^2$])
})

#solution([2], level: "hyojun", title: [向かいの極板に届かない電子], aim: [磁場の中の速度の変化を、通りすぎた磁束で表すこと。エネルギーの式と組み合わせて、軌道を解かずに、どこまで行けるかを決めること。], fuda: "19-2, 19-9, 17-7", back: [第2節の磁場の中の運動方程式と「磁場の力は仕事をしない」、第9節の磁束、第17巻第7節の静電ポテンシャルの差])[
  #plan[
    知りたいのは「どの高さまで行けるか」だけなので、軌道の形は求めません。運動方程式の $x$ 成分からは、横向きの速さ $v_x$ が、通りすぎた磁束だけで決まることがわかります。エネルギーの式からは、速さが高さだけで決まることがわかります。

    2つを合わせると、上向きの速さの2乗 $v_y^2$ が高さの関数になります。これが正なら電子はさらに進み、0になるところで折り返します。
  ]
  #solve[
    #strong[(1)]　$bold(v) = (v_x, v_y, 0)$、$bold(B) = (0, 0, B)$ なので、$bold(v) times bold(B) = (v_y B, -v_x B, 0)$ です。電場は、ポテンシャルの高い正の極板から負の極板への向き（$-y$ の向き）で、$x$ 成分はありません。したがって、運動方程式の $x$ 成分は
    $ m (dif v_x) / (dif t) = -e v_y B(y) = -e B(y) (dif y) / (dif t) $
    です。右辺を $t$ で積分します。時間 $dif t$ のあいだに高さは $dif y = v_y dif t$ だけ変わるので、$t$ についての積分は $y$ についての積分になります。はじめは $y = 0$ で $v_x = 0$ なので、示したい式が得られます。
    $ m v_x = -e integral_0^y B(y') dif y' $

    右辺の積分は、高さ $0$ から $y$ まで、$x$ の向きの幅 1 m の長方形を通る磁束です。以下、これを $Phi(y)$ と書きます。電子がどんな道を通っても、横向きの速さは、通りすぎた磁束だけで決まります。
    #kotae[運動方程式の $x$ 成分を $t$ で積分すると出る。積分は、電子が通りすぎた磁束（$x$ の向きの幅 1 m あたり）。]

    #strong[(2)]　磁場の力は仕事をしないので、運動エネルギーは電場のする仕事だけで増えます。電場は一様なので、高さ $y$ まで来た電子は、ポテンシャルの差 $V y \/ d$ のぶんのエネルギーを受け取っています。
    $ 1 / 2 m (v_x^2 + v_y^2) = (e V y) / d $
    磁場が一様なら $Phi(y) = B y$ なので、(1) から $v_x = -e B y \/ m$ です。これを入れて、$v_y^2$ について解きます。
    $ v_y^2 = (2 e V) / m y / d - ((e B y) / m)^2 $

    見やすくするため、$u = y \/ d$ とおき、右辺を $2 e V \/ m$ でくくります。
    $ v_y^2 = (2 e V) / m (u - beta^2 u^2), quad beta^2 = (e B^2 d^2) / (2 m V) $
    かっこの中は $u (1 - beta^2 u)$ と書けるので、$u = 1 \/ beta^2$ で0になり、その先では負です。電子が正の極板に届くには、極板に着くまで $v_y^2$ が正でなければなりません。0になる場所が極板より手前（$1 \/ beta^2 < 1$）にあれば届かず、$1 \/ beta^2 >= 1$ なら届きます。

    境目は $beta = 1$ のときなので
    $ B_upright(c) = 1 / d sqrt((2 m V) / e) $
    です。数を入れると、$2 m V \/ e = 2 times 9.1 times 10^(-31) times 320 \/ (1.6 times 10^(-19)) = 36.4 times 10^(-10)$ で、平方根は $6.03 times 10^(-5)$ です。$d$ で割ると、値が出ます。
    $ B_upright(c) = (6.03 times 10^(-5)) / (5.0 times 10^(-3)) approx 1.2 times 10^(-2) "T" $
    #kotae[$B_upright(c) = (1 \/ d) sqrt(2 m V \/ e) approx 1.2 times 10^(-2)$~T。]

    #strong[(3)]　$beta^2$ の式と $B_upright(c)$ の式を見比べると、$beta = B \/ B_upright(c)$ です。$B > B_upright(c)$ のとき、電子は $v_y = 0$ となる高さ $u = 1 \/ beta^2$ まで上がり、そこから先へは行けません（$u > 1 \/ beta^2$ では $v_y^2 < 0$ になってしまいます）。したがって
    $ h = (B_upright(c) / B)^2 d $
    です。グラフは、$B \/ B_upright(c) <= 1$ では $h \/ d = 1$ の水平な線、そこから先は2乗に反比例して下がる曲線です（図2(a)）。磁場を2倍にすると、届く高さは4分の1になります。
    #kotae[$h = d (B_upright(c) \/ B)^2$。グラフは図2(a)。]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + bottom,
        fig-height, fig-energy,
        [(a) 届く高さ], [(b) $B = B_upright(c)$ のときの、速さの内わけ],
      )
    }, [(a) 一様な磁場で電子が達する高さ。(b) 黒の直線は、エネルギーで決まる速さの2乗 $v^2$（$2 e V \/ m$ を単位とする）。ほかの線は、磁束で決まる $v_x^2$ で、記号は図1の3通りの磁場。$v_x^2$ が黒の直線をこえるところへは、電子は行けない。(c) では $y = d \/ 4$（赤の点）で折り返す。])

    #strong[(4)]　(2) と同じように、$v_y^2 = (2 e V \/ m)(u - beta^2 w^2)$ と書きます。$w$ は、通りすぎた磁束 $Phi(y)$ を $B d$ で割ったもので、一様な磁場では $w = u$ でした。

    #strong[正の極板の側に集めたとき]：下の半分では $w = 0$ で、上の半分では $Phi = 2 B (y - d \/ 2)$ なので $w = 2 u - 1$ です。正の極板（$u = 1$）では $w = 1$ で、$v_y^2 >= 0$ となる条件は $beta <= 1$ です。途中で先に折り返さないかも確かめます。$beta = 1$ のとき、$1 \/ 2 <= u <= 1$ で
    $ u - (2 u - 1)^2 = -4 u^2 + 5 u - 1 = (4 u - 1)(1 - u) >= 0 $
    なので、途中では折り返しません。境目は $B_upright(c)$ のままです。

    #strong[負の極板の側に集めたとき]：下の半分では $Phi = 2 B y$ なので $w = 2 u$、上の半分では磁束が増えないので $w = 1$ のままです。下の半分で $v_y^2$ が0になるのは
    $ u - 4 beta^2 u^2 = 0 quad "つまり" quad u = 1 / (4 beta^2) $
    のところです。これが $u = 1 \/ 2$ より手前にあれば、電子はそこで折り返します。条件は $1 \/ (4 beta^2) < 1 \/ 2$、つまり $beta^2 > 1 \/ 2$ です。$beta^2 <= 1 \/ 2$ なら、上の半分でも $u - beta^2 >= u - 1 \/ 2 >= 0$ なので、そのまま届きます。境目は $B = B_upright(c) \/ sqrt(2) approx 0.71 B_upright(c)$ です。

    #strong[違いの理由]：全部の磁束を通りすぎたときの横向きの速さは、どちらも同じです。違うのは、それがどの高さで起こるかです。負の極板の側に集めると、まだ半分の高さで、電場から $e V \/ 2$ しか受け取っていないうちに、全部の磁束を通りすぎます。遅いうちに横へ曲げられるので、弱い磁場でも、上へ進む速さが先になくなります（図2(b)）。
    #kotae[正の極板の側では1倍、負の極板の側では $1 \/ sqrt(2) approx 0.71$ 倍。\ 遅いうちに磁束を通りすぎるほど、上へ進む速さが先に尽きるから。]
  ]
  #verify(
    unit: [$m V \/ e$ の単位は $"kg" dot "V/C"$ です。$"V" = "J/C" = "kg" dot "m"^2\/("s"^2 dot "C")$ なので $"kg"^2 dot "m"^2\/("C"^2 dot "s"^2)$ となり、平方根を $d$ で割ると $"kg/(C" dot "s)" = "T"$ です。],
    limit: [$B -> infinity$ では $h -> 0$ で、電子は負の極板からほとんど離れられません。$V -> 0$ では $B_upright(c) -> 0$ で、ゆっくりした電子は、弱い磁場でも引き返します。],
    number: [$B = B_upright(c)$ で極板に着くとき、横向きの速さは $e B_upright(c) d \/ m approx 1.06 times 10^7$~m/s です。運動エネルギーは $5.1 times 10^(-17)$~J、つまり 320 eV で、電場から受け取ったエネルギーをちょうど使い切っています。],
  )
  #pitfall[
    #slip([「磁場の力は仕事をしないから、届くかどうかには関係しない」と考える], [磁場は速さを変えませんが、向きを変えます。上向きの速さが横向きの速さに移るので、上へは進めなくなります。], [$v_x$ は高さとともに大きくなります。エネルギーの式で、$v_y$ に残る分が減ることを見ます。])
    #slip([(2) を、極板に着く速さ $v = sqrt(2 e V \/ m)$ での円運動の半径 $m v \/ (e B)$ を $d$ とおいて解く], [電子は加速されながら曲がるので、円は描きません。], [この誤りは、(2) では正しい式と一致するので、気づけません。(3) で同じ考えを使うと、$B = 1.5 B_upright(c)$ の高さが $0.67 d$ となり、正しい $0.44 d$ と食い違います。])
    #slip([(4) で、「正の極板での条件は同じだから、どちらも境目は $B_upright(c)$」とする], [正の極板での条件だけでは足りません。途中の高さでも $v_y^2 >= 0$ でなければなりません。], [負の極板の側に集めて $B = B_upright(c)$ とすると、$y = d \/ 2$ で横向きの運動だけに $e V$ のエネルギーが要ります。電場から受け取ったのは $e V \/ 2$ なので、足りません。])
  ]
  #further[
    (1) は、$A_x = -Phi(y)$ というベクトルポテンシャルを使うと「$m v_x - e A_x$ が変わらない」と読めます。運動量と、電荷×ベクトルポテンシャルの組が保存するのです。この組は、第41巻第9節「磁場中の荷電粒子」で、量子力学の式の中心になります。
  ]
]
