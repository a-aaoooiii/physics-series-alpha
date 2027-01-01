#import "/template/companion.typ": *

#solution([8], level: "kihon", title: [同じ電場を、場所で書くか、時刻で書くか], aim: [ゲージを選び分けて2つの保存量を見つけ、それを組み合わせて運動を積分なしで解くこと。], fuda: "31-7, 13-3", back: [第31巻第7節の荷電粒子のラグランジアンとゲージ変換、第13巻第3節のエネルギー関数])[
  #plan[ラグランジアンに2通りのポテンシャルを入れて、何が含まれていないかを見ます。時刻が見えなければエネルギー関数が、$x$ が見えなければ一般化運動量が一定です。(3) では、この2つの一定な量から、$gamma$ と $gamma v$ がすぐに書けます。$gamma^2 - (gamma v \/ c)^2 = 1$ が、$x$ と $t$ を結びます。]
  #solve[
    #strong[(1)]　2通りのポテンシャルを入れると
    $ L_a = 1 / 2 m v^2 + q E x, quad L_b = 1 / 2 m v^2 - q E t v $
    です。差は $L_b - L_a = -q E (t dot(x) + x)$ です。積の微分 $upright(d)(x t) \/ upright(d) t = dot(x) t + x$ と見比べると、$chi$ が次のように決まります。
    $ L_b - L_a = q (dif) / (dif t) (-E x t), quad chi = -E x t $

    $L_a$ では、$partial L_a \/ partial dot(x) = m dot(x)$、$partial L_a \/ partial x = q E$ なので $m dot.double(x) = q E$ です。$L_b$ では、$partial L_b \/ partial dot(x) = m dot(x) - q E t$、$partial L_b \/ partial x = 0$ なので、$upright(d)(m dot(x) - q E t) \/ upright(d) t = 0$ で、やはり $m dot.double(x) = q E$ です。
    #kotae[$L_a = m v^2 \/ 2 + q E x$、$L_b = m v^2 \/ 2 - q E t v$、$chi = -E x t$（定数を足してもよい）。\ どちらも $m dot.double(x) = q E$。]

    #strong[(2)]　$L_a$ は時刻をじかに含まないので、エネルギー関数 $h = dot(x) partial L_a \/ partial dot(x) - L_a$ が一定です。$L_b$ は $x$ を含まない（$x$ が循環座標）ので、一般化運動量 $partial L_b \/ partial dot(x)$ が一定です。
    $ h_a = 1 / 2 m v^2 - q E x, quad p_b = m v - q E t $

    どちらも、同じ運動 $m dot.double(x) = q E$ について、いつも一定です。(a) で書いたときも、$m v - q E t$ は一定のままです。ただ、$L_a$ には $x$ が入っているので、一般化運動量 $m v$ は一定ではなく、$m v - q E t$ が一定であることは、ラグランジアンを見ただけではわかりません。

    一様で時間によらない電場は、時刻をずらしても、場所をずらしても同じです。ところが、ポテンシャルを決めると、(a) では場所を、(b) では時刻をずらしたときに、式が変わって見えます。だから、ずらしても式が変わらないほうの保存量だけが、すぐに見つかるのです。
    #kotae[(a) から $m v^2 \/ 2 - q E x$、(b) から $m v - q E t$ が一定。\ 電場はどちらのずらしでも同じなのに、ポテンシャルの書き方が片方を隠すから。]

    #strong[(3)]　(a) では $phi = -E x$ なので、エネルギー関数 $gamma m c^2 - q E x$ が一定です。$t = 0$ では $gamma = 1$、$x = 0$ なので、その値は $m c^2$ です。(b) では $A_x = -E t$ なので、$gamma m v - q E t$ が一定で、その値は0です。$m c^2$ と $m c$ で割ると
    $ gamma = 1 + (a x) / c^2, quad (gamma v) / c = (a t) / c $
    です。$gamma^2 - (gamma v \/ c)^2 = gamma^2 (1 - v^2 \/ c^2) = 1$ に入れると
    $ (1 + (a x) / c^2)^2 = 1 + ((a t) / c)^2 $
    です。$gamma >= 1$ なので、正の平方根をとって $x$ について解くと、次のようになります。
    $ x = c^2 / a (sqrt(1 + ((a t) / c)^2) - 1) $
    #kotae[$gamma = 1 + a x \/ c^2$、$gamma v \/ c = a t \/ c$、$x = (c^2 \/ a)(sqrt(1 + (a t \/ c)^2) - 1)$。]

    #strong[(4)]　$a = 1.6 times 10^(-13) \/ (9.1 times 10^(-31)) approx 1.76 times 10^17 space "m/s"^2$ です。$a t \/ c = 3 \/ 4$ となる時刻は
    $ t = 3 / 4 times (3.0 times 10^8) / (1.76 times 10^17) "s" approx 1.3 times 10^(-9) "s" $
    です。このとき $gamma = sqrt(1 + 9 \/ 16) = 5 \/ 4$ で、$gamma v \/ c = 3 \/ 4$ なので、$v \/ c = (3 \/ 4) \/ (5 \/ 4) = 0.60$ です。進んだ距離は、$gamma - 1 = 1 \/ 4$ から次のようになります。
    $ x = c^2 / a (gamma - 1) = (9.0 times 10^16) / (1.76 times 10^17) times 1 / 4 "m" approx 0.13 "m" $
    #kotae[$1.3 times 10^(-9)$~s 後。速さは $0.60 c$、進んだ距離は 0.13 m。]
  ]
  #verify(
    limit: [$a t \/ c$ が小さいときは、$sqrt(1 + epsilon) approx 1 + epsilon \/ 2$ から $x approx a t^2 \/ 2$ で、ふつうの等加速度運動に戻ります。$a t \/ c$ が大きいときは $x approx c t - c^2 \/ a$ で、速さは $c$ に近づき、こえることはありません。],
    number: [電子のエネルギーで確かめます。電場がした仕事 $q E x$ と、運動エネルギー $(gamma - 1) m c^2$ は
      $ 1.6 times 10^(-13) times 0.128 "J" approx 2.0 times 10^(-14) "J", quad 1 / 4 times 8.19 times 10^(-14) "J" approx 2.0 times 10^(-14) "J" $
      で、一致します。],
  )
  #pitfall[
    #slip([(b) で「$x$ が循環座標だから、$m v$ が一定」とする], [一定なのは一般化運動量 $m v + q A_x$ です。$A_x = -E t$ が時刻とともに変わるので、$m v$ のほうも変わります。], [$m v$ が一定なら、粒子に力がはたらいていないことになり、(1) の $m dot.double(x) = q E$ と合いません。])
    #slip([(4) で、$v = a t$ から $0.75 c$ とする], [$a t$ に等しいのは、$v$ ではなく $gamma v$ です。], [同じ式だと、2倍の時刻には $1.5 c$ となり、光の速さをこえてしまいます。正しい式では、そのとき $gamma = sqrt(1 + 9 \/ 4) approx 1.80$ で、$v = 1.5 c \/ 1.80 approx 0.83 c$ です。])
  ]
  #further[(3) の道すじは、時空図の上では双曲線 $(x + c^2 \/ a)^2 - (c t)^2 = (c^2 \/ a)^2$ です。磁場の中の粒子でも、ゲージを選ぶと、どの保存量が見えやすいかが変わります。量子力学でも同じ選び方が役に立つことは、第41巻第9節「磁場中の荷電粒子」で見ます。]
]
