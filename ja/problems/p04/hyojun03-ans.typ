#import "/template/companion.typ": *

#solution([3], level: "hyojun", title: [弱い空気の抵抗で、飛距離はどれだけ縮むか], aim: [小さい量の次数をそろえて展開し、大きな項が打ち消し合ったあとに残る変化を、もれなく拾うこと。], fuda: "4-5, 2-4", back: [第5節の「抵抗力を受ける運動」と放物運動の到達距離、第2巻第4節の $upright(e)^x$ の展開])[
  #plan[
    落ちる時刻は $z = 0$ から決まりますが、$upright(e)^(-t \/ tau)$ と $t$ が混ざった式なので、そのままでは解けません。抵抗が弱いと、飛んでいる時間は $tau$ よりずっと短いので、$s = t \/ tau$ は小さい量です。そこで $upright(e)^(-s)$ を展開し、「まず粗く求め、その値を小さい項に入れて直す」という順で、$epsilon$ の次数を1つずつ上げます。

    気をつけるのは、どの項まで残すかです。落ちる時刻では大きな項どうしが打ち消し合うので、残った項の大きさを見くらべて決めます。(4) では、(2) の式を $alpha$ の関数とみて微分します。
  ]
  #solve[
    #strong[(1)]　$z = 0$ の式の両辺を $v_t tau$ で割ります。$(v_0 sin alpha + v_t) \/ v_t = 1 + epsilon$、$t \/ tau = s$ なので
    $ (1 + epsilon) (1 - upright(e)^(-s)) - s = 0 $
    となり、示したい式になります。次に、$upright(e)^(-s) approx 1 - s + s^2 \/ 2 - s^3 \/ 6$ を入れると
    $ (1 + epsilon) (s - s^2 / 2 + s^3 / 6) approx s $
    です。$s = 0$ は投げた瞬間なので、落ちる時刻では $s != 0$ です。両辺を $s$ で割ると
    $ (1 + epsilon) (1 - s / 2 + s^2 / 6) approx 1 $
    です。両辺を $1 + epsilon$ で割り、$1 \/ (1 + epsilon) approx 1 - epsilon + epsilon^2$ を使うと、右辺は $1 - epsilon + epsilon^2$ です。両辺から1を引いて、符号を入れかえると、次の式になります。
    $ s / 2 - s^2 / 6 approx epsilon - epsilon^2 $

    まず1次だけを見ます。$s^2$ と $epsilon^2$ を落とすと、$s \/ 2 = epsilon$ なので $s approx 2 epsilon$ です。次に、この値を小さい項 $s^2 \/ 6$ に入れます。$s^2 \/ 6 approx 4 epsilon^2 \/ 6 = 2 epsilon^2 \/ 3$ なので
    $ s / 2 approx epsilon - epsilon^2 + 2 / 3 epsilon^2 = epsilon - 1 / 3 epsilon^2 $
    です。両辺を2倍すると、$s approx 2 epsilon (1 - epsilon \/ 3)$ になります。
    #kotae[$z = 0$ を $v_t tau$ で割ると $(1 + epsilon) (1 - upright(e)^(-s)) = s$。\ $s$ の3次の項まで残して解くと $s approx 2 epsilon (1 - epsilon \/ 3)$。]

    #strong[(2)]　飛距離は、落ちる時刻での $x$ です。(1) の式から $1 - upright(e)^(-s) = s \/ (1 + epsilon)$ なので、もう1回展開しなくても
    $ R = v_0 cos alpha dot tau (1 - upright(e)^(-s)) = v_0 cos alpha dot tau times s / (1 + epsilon) $
    と書けます。$s approx 2 epsilon (1 - epsilon \/ 3)$ と $1 \/ (1 + epsilon) approx 1 - epsilon$ を入れて、かっこの中の $epsilon^2$ を落とすと
    $ R approx v_0 cos alpha dot tau times 2 epsilon (1 - epsilon / 3) (1 - epsilon) approx 2 v_0 tau epsilon cos alpha (1 - 4 / 3 epsilon) $
    です。前の因子は、$epsilon = v_0 sin alpha \/ (g tau)$ を入れると $2 v_0^2 sin alpha cos alpha \/ g = v_0^2 sin 2 alpha \/ g = R_0$ です。したがって、飛距離は次のように縮みます。
    $ R approx R_0 (1 - 4 / 3 epsilon) $

    次に、$s^3 \/ 6$ を落としてやり直します。(1) の式は $(1 + epsilon) (1 - s \/ 2) = 1$ になり、$s \/ 2 = epsilon - epsilon^2$、つまり $s approx 2 epsilon (1 - epsilon)$ です。$x$ のほうも $1 - upright(e)^(-s) approx s - s^2 \/ 2$ とすると
    $ s - s^2 / 2 approx 2 epsilon - 2 epsilon^2 - 2 epsilon^2 = 2 epsilon (1 - 2 epsilon) $
    で、$R approx R_0 (1 - 2 epsilon)$ です。縮む割合 $1 - R \/ R_0$ の $epsilon$ の係数は、$4 \/ 3$ ではなく2になります。

    理由は、落ちる時刻での項の大きさにあります。(1) の3次までの式から右辺の $s$ を引き、かっこを外して、$epsilon^4$ の大きさの項 $epsilon s^3 \/ 6$ を落とすと
    $ epsilon s - s^2 / 2 - (epsilon s^2) / 2 + s^3 / 6 approx 0 $
    です。$s approx 2 epsilon$ では、はじめの2つは $2 epsilon^2$ と $-2 epsilon^2$ で、打ち消し合います（重力だけの放物運動に当たる部分です）。抵抗による変化を決めるのは、残りの $-epsilon s^2 \/ 2 approx -2 epsilon^3$ と $s^3 \/ 6 approx 4 epsilon^3 \/ 3$ です。この2つは同じ大きさなので、$s^3$ の項だけを落とすことはできません。
    #kotae[$R approx R_0 (1 - 4 epsilon \/ 3)$。$s^2$ の項までで止めると係数は2になる。\ 大きな項が打ち消し合ったあとでは、$s^3$ の項が $epsilon s^2$ の項と同じ大きさだから。]

    #strong[(3)]　$v_t = g tau = 9.8 times 20 = 196$~m/s、$v_0 sin 45 degree = 20 \/ 1.41 approx 14.2$~m/s なので
    $ epsilon = 14.2 / 196 approx 0.072, quad 4 / 3 epsilon approx 0.096 $
    です。抵抗がないときの飛距離は $R_0 = 20^2 times 1 \/ 9.8 approx 40.8$~m なので
    $ R approx 40.8 times (1 - 0.096) approx 36.9 "m" $
    です。近似をせずに数値で解いた 37.2 m との差は 0.3 m で、$R_0$ の1%に届きません。(2) で落とした $epsilon^2$ の項は、$epsilon^2 approx 0.005$、つまり1%より小さい程度の量なので、見合ったずれです。
    #kotae[約 36.9 m。37.2 m との差は 0.3 m で、落とした $epsilon^2$ の項と同じくらいの小ささ。]

    #strong[(4)]　$delta = v_0 \/ v_t$ とおくと、$epsilon = delta sin alpha$ です。$delta$ は $alpha$ によらない小さい数です。(2) の $R$ を $v_0^2 \/ g$ で割った量を $f(alpha)$ とすると
    $ f(alpha) = sin 2 alpha - 4 / 3 delta sin alpha sin 2 alpha $
    です。いちばん遠くへ飛ぶ角では $f'(alpha) = 0$ なので、積の微分を使って
    $ 2 cos 2 alpha - 4 / 3 delta (cos alpha sin 2 alpha + 2 sin alpha cos 2 alpha) = 0 $
    です。$delta = 0$ なら $cos 2 alpha = 0$ で、$alpha = 45 degree$ です。そこで $alpha = 45 degree - eta$ とおき、小さいずれ $eta$（rad）を $delta$ の1次まで求めます。

    1つ目の項では、$cos 2 alpha = cos (90 degree - 2 eta) = sin 2 eta approx 2 eta$ です。2つ目の項には、小さい $delta$ がすでにかかっています。だから、かっこの中は、$alpha = 45 degree$ での値で足ります。そこでは $sin 2 alpha = 1$、$cos 2 alpha = 0$ なので、値は $cos 45 degree = 1 \/ sqrt(2)$ です。したがって
    $ 4 eta = 4 / 3 delta times 1 / sqrt(2) quad "より" quad eta = delta / (3 sqrt(2)) = v_0 / (3 sqrt(2) v_t) $
    です。$eta > 0$ なので、$45 degree$ より低い角です。(2) で落とした項は $delta^2$ の大きさなので、$eta$ の $delta$ の1次の部分には現れません。

    (3) の数値では $delta = 20 \/ 196 approx 0.102$ なので、$eta approx 0.102 \/ (3 times 1.41) approx 0.024$~rad、角度では $0.024 times 57.3 approx 1.4 degree$ です。
    #kotae[$45 degree$ より $v_0 \/ (3 sqrt(2) v_t)$（rad）だけ低い。(3) の数値では約 0.024 rad、つまり約 $1.4 degree$ 低い。]
  ]
  #verify(
    unit: [$epsilon$ と $delta$ は速さどうしの比、$s$ は時間どうしの比で、どれも単位のない数です。だから、1と足し引きしたり、次数ごとに分けたりできます。$R$ の単位は $R_0$ と同じ m です。],
    limit: [抵抗をなくす（$tau -> infinity$、$v_t -> infinity$）と、$epsilon -> 0$ で $R -> R_0$、いちばん遠くへ飛ぶ角は $45 degree$ に戻ります。落ちる時刻も $t = s tau -> 2 epsilon tau = 2 v_0 sin alpha \/ g$ で、放物運動の値です。],
    number: [#set par(justify: false);(2) の係数を、$x$ の式の展開からも出します。$1 - upright(e)^(-s) approx s - s^2 \/ 2$ に $s approx 2 epsilon - 2 epsilon^2 \/ 3$ を入れると、$2 epsilon - 2 epsilon^2 \/ 3 - 2 epsilon^2 = 2 epsilon (1 - 4 epsilon \/ 3)$ で、同じ $4 \/ 3$ になります。また、(4) の角を近似せずに数値で求めると約 $43.7 degree$ で、$45 degree$ より約 $1.3 degree$ 低く、見積もりと合います。],
  )
  #pitfall[
    - 「抵抗が弱いから、展開は $t^2$ の項までで十分」とする誤りです。(2) で見たとおり係数が2になり、(3) では約 34.9 m と、37.2 m より 2 m 以上短くなります。式を $z = 0$ のように「大きな項が打ち消し合うところ」で使うときは、打ち消し合ったあとに残る項どうしで、大きさを比べます。
    - (2) に、粗い値 $s approx 2 epsilon$ をそのまま入れる誤りです。$1 - upright(e)^(-s) approx 2 epsilon - 2 epsilon^2$ となり、係数は1、(3) の飛距離は約 37.9 m です。37.2 m との差 0.7 m は $R_0$ の約 1.7% です。1次まで正しければ、残るずれは $epsilon^2 approx 0.005$、つまり約 0.5% くらいのはずなのに、その3倍ほどあるので気づけます。
    - (4) で、$alpha = 45 degree$ を (2) の式に入れてから微分しようとする誤りです。$epsilon$ の中にも $alpha$ が入っているので、先に $epsilon = delta sin alpha$ と書き直します。$epsilon$ を定数だと思うと、答えは $45 degree$ のままで、ずれが出ません。
  ]
  #further[
    角を $1.3 degree$ 下げても、(3) の飛距離は約 4 cm しか伸びません。最大のところでは、角を少し変えても飛距離がほとんど変わらないからです。角が下がる理由は、言葉でも言えます。高く上げると長く飛び、そのあいだ抵抗を受け続けるので、少し低く投げたほうが得になるのです。
  ]
]
