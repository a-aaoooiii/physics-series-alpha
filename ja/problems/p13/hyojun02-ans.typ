#import "/template/companion.typ": *

#solution([2], level: "hyojun", title: [抵抗のある振動に、変わらない量を作る], aim: [ラグランジアンが時刻をじかに含む系でも、変換をうまく選べば保存量が作れると知ること。その保存量を使って、減っていくエネルギーを近似なしではさむこと。], fuda: "13-2, 13-3, 3-8", back: [第2節の、時間微分の項があるときのネーターの定理、第3節のエネルギー関数、第3巻第8節の減衰振動])[
  #plan[
    $L$ には $upright(e)^(gamma t)$ がかかっているので、時刻をずらすだけでは $L$ の形が変わり、エネルギー関数は一定になりません。けれども、時刻を $epsilon$ ずらして変わる $upright(e)^(gamma epsilon)$ 倍は、$x$ を $upright(e)^(gamma epsilon \/ 2)$ 倍にすれば打ち消せます（$L$ は $x$ と $dot(x)$ の2次だからです）。(2) の $xi$ は、この2つを組にした変換です。

    (3) では、$Q$ の中の、符号の決まらない項 $x dot(x)$ を、$E$ と比べてはさみます。
  ]
  #solve[
    #strong[(1)]　$p = partial L \/ partial dot(x) = upright(e)^(gamma t) m dot(x)$、$partial L \/ partial x = -upright(e)^(gamma t) m omega_0^2 x$ です。$p$ を時刻で微分するときは、$upright(e)^(gamma t)$ も微分するので、ラグランジュ方程式 $dot(p) = partial L \/ partial x$ は
    $ upright(e)^(gamma t) (m dot.double(x) + m gamma dot(x)) = -upright(e)^(gamma t) m omega_0^2 x $
    です。両辺を $m upright(e)^(gamma t)$ で割って移項すると、$dot.double(x) + gamma dot(x) + omega_0^2 x = 0$ です。

    エネルギー関数は
    $ h = dot(x) p - L = upright(e)^(gamma t) (m dot(x)^2 - 1 / 2 m dot(x)^2 + 1 / 2 m omega_0^2 x^2) = upright(e)^(gamma t) E $
    です。$L$ は時刻をじかに含み、$partial L \/ partial t = gamma L$ なので
    $ dot(h) = -(partial L) / (partial t) = -gamma L $
    です。$L$ は動きにつれて正にも負にもなり、一般には0でないので、$h$ は一定ではありません。
    #kotae[$h = upright(e)^(gamma t) E$。$dot(h) = -gamma L$ なので、一定ではない。]

    #strong[(2)]　$dot(xi) = dot.double(x) + (gamma \/ 2) dot(x)$ です。1次の変わり方は
    $ delta L & = epsilon ((partial L) / (partial x) xi + (partial L) / (partial dot(x)) dot(xi)) \
      & = epsilon upright(e)^(gamma t) (-m omega_0^2 x (dot(x) + gamma / 2 x) + m dot(x) (dot.double(x) + gamma / 2 dot(x))) $
    です。かっこの中を、$gamma$ のある項とない項に分けて並べかえると
    $ delta L = epsilon upright(e)^(gamma t) (m dot(x) dot.double(x) - m omega_0^2 x dot(x)) + epsilon gamma upright(e)^(gamma t) (1 / 2 m dot(x)^2 - 1 / 2 m omega_0^2 x^2) $
    です。右辺の1つめは $L$ のかっこの中を時刻で微分した分、2つめは $upright(e)^(gamma t)$ を微分した分なので、合わせて $epsilon dif L \/ upright(d) t$ です。運動方程式は使っていないので、どんな動きに対しても成り立ちます。

    時間微分の項は $Lambda = L$ なので、保存量は $Q = p xi - L$ です。
    $ Q & = upright(e)^(gamma t) (m dot(x)^2 + 1 / 2 m gamma x dot(x)) - upright(e)^(gamma t) (1 / 2 m dot(x)^2 - 1 / 2 m omega_0^2 x^2) \
      & = upright(e)^(gamma t) (1 / 2 m dot(x)^2 + 1 / 2 m gamma x dot(x) + 1 / 2 m omega_0^2 x^2) $

    一定であることを確かめます。$Q$ を時刻で微分し、$upright(e)^(gamma t)$ を微分した分と、かっこの中を微分した分を書くと
    $ upright(e)^(-gamma t) dot(Q) = & 1 / 2 m gamma dot(x)^2 + 1 / 2 m gamma^2 x dot(x) + 1 / 2 m gamma omega_0^2 x^2 \
      & + m dot(x) dot.double(x) + 1 / 2 m gamma (dot(x)^2 + x dot.double(x)) + m omega_0^2 x dot(x) $
    です。運動方程式から $dot.double(x) = -gamma dot(x) - omega_0^2 x$ を2か所に入れ、同じ種類の項を集めます。
    - $dot(x)^2$ の係数：$(1 \/ 2) m gamma - m gamma + (1 \/ 2) m gamma = 0$
    - $x dot(x)$ の係数：$(1 \/ 2) m gamma^2 - m omega_0^2 - (1 \/ 2) m gamma^2 + m omega_0^2 = 0$
    - $x^2$ の係数：$(1 \/ 2) m gamma omega_0^2 - (1 \/ 2) m gamma omega_0^2 = 0$
    すべて0になり、$dot(Q) = 0$ です。
    #kotae[$Q = upright(e)^(gamma t) ((1 \/ 2) m dot(x)^2 + (1 \/ 2) m gamma x dot(x) + (1 \/ 2) m omega_0^2 x^2) = upright(e)^(gamma t) (E + (1 \/ 2) m gamma x dot(x))$]

    #strong[(3)]　$(abs(dot(x)) - omega_0 abs(x))^2 >= 0$ を展開すると、$omega_0 abs(x) abs(dot(x)) <= (1 \/ 2)(dot(x)^2 + omega_0^2 x^2)$ です。両辺に $m gamma \/ (2 omega_0)$ をかけると、右辺のかっこが $E$ にまとまり、示したい式になります。
    $ 1 / 2 m gamma abs(x dot(x)) <= gamma / (2 omega_0) (1 / 2 m dot(x)^2 + 1 / 2 m omega_0^2 x^2) = gamma / (2 omega_0) E $

    (2) から $Q upright(e)^(-gamma t) = E + (1 \/ 2) m gamma x dot(x)$ です。右辺の2つめの項は、$-(gamma \/ (2 omega_0)) E$ と $+(gamma \/ (2 omega_0)) E$ のあいだにあるので
    $ (1 - gamma / (2 omega_0)) E <= Q upright(e)^(-gamma t) <= (1 + gamma / (2 omega_0)) E $
    です。$gamma < 2 omega_0$ なら左のかっこも正なので、それぞれ割って、$E$ についての式に直せます。
    $ (Q upright(e)^(-gamma t)) / (1 + gamma \/ (2 omega_0)) <= E <= (Q upright(e)^(-gamma t)) / (1 - gamma \/ (2 omega_0)) $

    $gamma = 0.20 omega_0$ では $gamma \/ (2 omega_0) = 0.10$ なので、$E$ は $Q upright(e)^(-gamma t)$ の $1 \/ 1.1$ 倍と $1 \/ 0.9$ 倍のあいだにあります。抵抗が弱いときの「エネルギーは、ならすと $upright(e)^(-gamma t)$ で減る」という近似が、いつでも成り立つ不等式になりました。
    #kotae[$Q upright(e)^(-gamma t) \/ (1 + gamma \/ (2 omega_0)) <= E <= Q upright(e)^(-gamma t) \/ (1 - gamma \/ (2 omega_0))$。\ $gamma = 0.20 omega_0$ なら $1 \/ 1.1 approx 0.91$ 倍と $1 \/ 0.9 approx 1.11$ 倍のあいだ。]

    #strong[(4)]　$Q upright(e)^(-gamma t)$ を、$dot(x)$ について平方完成すると
    $ Q upright(e)^(-gamma t) = 1 / 2 m (dot(x) + gamma / 2 x)^2 + 1 / 2 m (omega_0^2 - gamma^2 / 4) x^2 $
    です。この2次形式が正定値なのは、2つめの係数が正のとき、つまり $gamma < 2 omega_0$ のときだけです。

    $gamma >= 2 omega_0$ では、$x != 0$ で $dot(x) = -(gamma \/ 2) x$ の瞬間に、この値が0以下になります。ところが、そのとき $E$ は正です。「$E$ は、$Q upright(e)^(-gamma t)$ に正の数をかけたもの以下」という形の式は、この瞬間に成り立ちません。なお、下からはさむ式は、$gamma$ がどんなに大きくても成り立ちます。

    3つの場合と結びつけると、次のとおりです。
    - 減衰振動（$gamma < 2 omega_0$）：正定値です。$E upright(e)^(gamma t)$ は、上下の一定の値のあいだで揺れ続けます。
    - 臨界減衰（$gamma = 2 omega_0$）：正定値でなくなる境目です。$x = (C_1 + C_2 t) upright(e)^(-omega_0 t)$ では、$E upright(e)^(gamma t)$ が、$C_2 != 0$ なら $t^2$ のように増えていきます。
    - 過減衰（$gamma > 2 omega_0$）：最後まで残る項は $upright(e)^(-lambda_1 t)$、$lambda_1 = gamma \/ 2 - sqrt(gamma^2 \/ 4 - omega_0^2)$ です。エネルギーは $upright(e)^(-2 lambda_1 t)$ で減り、$2 lambda_1 < gamma$ なので、$upright(e)^(-gamma t)$ よりゆっくりです。
    上からはさめないことは、強い抵抗のもとでは、物体がゆっくりとしかもどらず、エネルギーがなかなか減らないことの表れです。
    #kotae[$gamma >= 2 omega_0$ では、$Q$ の2次形式が正定値でなく、$E > 0$ でも $Q <= 0$ になれるから。\ 正定値なのは減衰振動のときだけで、臨界減衰はその境目、過減衰はその外にあたる。]
  ]
  #verify(
    unit: [$xi$ の2つの項は、$dot(x)$ が m/s、$gamma x$ が（1/s）× m で、どちらも m/s です。$Q$ の3つの項は、どれも kg·m²/s² = J です。],
    limit: [抵抗をなくす（$gamma -> 0$）と、$xi -> dot(x)$ で、時刻だけをずらす変換にもどります。$Q -> E$ となり、はさむ式の両端も $E$ に近づいて、エネルギーの保存になります。],
    number: [減衰振動では、1周期 $T$ のあとに、$x$ も $dot(x)$ もちょうど $upright(e)^(-gamma T \/ 2)$ 倍になります。$E$ は $upright(e)^(-gamma T)$ 倍になり、$Q$ が変わらないことと合います。$gamma = 0.20 omega_0$ なら、$T approx 6.31 \/ omega_0$ で、$E$ は1周期ごとに約 0.28 倍です。],
  )
  #pitfall[
    #slip([$h = upright(e)^(gamma t) E$ が一定だとして、「$E$ はちょうど $upright(e)^(-gamma t)$ で減る」とする], [$L$ が $upright(e)^(gamma t)$ を通して時刻をじかに含むので、$dot(h) = -gamma L$ です。], [運動方程式から $dot(E) = -m gamma dot(x)^2$ です。折り返し点では $dot(x) = 0$ なので、その瞬間 $E$ は減りません。いつも同じ割合で減る $upright(e)^(-gamma t)$ とは合いません。])
    #slip([(2) で、$dif L \/ upright(d) t$ を計算するとき、$upright(e)^(gamma t)$ の微分を忘れる], [$L$ の値は、$x$ と $dot(x)$ が変わる分のほかに、係数が増える分でも変わります。], [忘れた式は、$xi = dot(x)$ だけのときの $delta L$ と一致し、$(gamma \/ 2) x$ が要らないように見えます。すると保存量が $h$ になり、(1) と食いちがいます。])
    #slip([(3) で、$E$ は $Q upright(e)^(-gamma t)$ の 0.9 倍と 1.1 倍のあいだ、とする], [$0.9 E <= Q upright(e)^(-gamma t) <= 1.1 E$ は、$Q upright(e)^(-gamma t)$ をはさむ式です。$E$ をはさむには割ります。], [$dot(x) = -omega_0 x$ の瞬間を入れると、$Q upright(e)^(-gamma t) = 0.9 E$ です。$E$ は $1 \/ 0.9 approx 1.11$ 倍で、1.1 倍をこえます。])
  ]
  #further[
    $Q$ の正体は、抵抗のない別の振動子の力学的エネルギーです。$y = upright(e)^(gamma t \/ 2) x$ とおくと、(4) の平方完成の式が、次の形になるからです。
    $ Q = 1 / 2 m dot(y)^2 + 1 / 2 m (omega_0^2 - gamma^2 / 4) y^2 $
    ばね定数にあたる係数が正なら $y$ は振動し、負なら2つの指数関数の和になります。減衰振動と過減衰の違いです。
  ]
]
