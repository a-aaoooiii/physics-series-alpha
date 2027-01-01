#import "/template/companion.typ": *

#solution([6], level: "hyojun", title: [空中のひねりは、どこから来るのか], aim: [角運動量の向きを座標軸に選び、トルクのない回転を空間から見た動きとして書くこと。角運動量が変わらなくても、体の向きを変えれば回り方が変わると説明すること。], fuda: "13-6, 13-7, 13-8", back: [第6節のオイラー角による角速度、第7節の主軸での角運動量、第8節の対称な物体の自由な回転])[
  #plan[
    空間の中で変わらないのは $bold(L)$ なので、その向きを $z$ 軸に選びます。$bold(L)$ を物体の軸の成分に分ける方法は2つあります。$L_0 bold(e)_z$ の成分を書く方法と、主慣性モーメントと角速度で $(I_1 omega_1, I_1 omega_2, I_3 omega_3)$ と書く方法です。この2つを成分ごとに比べると、微分方程式を解かなくても、3つの角の変わり方が決まります。

    (3) は、$phi$ の1周のあいだに $psi$ が何周するか、つまり $dot(psi) \/ dot(phi)$ を求める問題です。
  ]
  #solve[
    #strong[(1)]　2通りに書いた成分を等しいとおきます。
    $ I_1 (dot(phi) sin theta sin psi + dot(theta) cos psi) & = L_0 sin theta sin psi \
      I_1 (dot(phi) sin theta cos psi - dot(theta) sin psi) & = L_0 sin theta cos psi \
      I_3 omega_3 & = L_0 cos theta $
    $dot(theta)$ だけを残すために、1つめに $cos psi$ を、2つめに $sin psi$ をかけて引きます。$dot(phi)$ の項も右辺も打ち消し合い、$cos^2 psi + sin^2 psi = 1$ から
    $ I_1 dot(theta) = 0 $
    です。傾き $theta$ は一定です。次に、1つめに $sin psi$ を、2つめに $cos psi$ をかけて足すと、$I_1 dot(phi) sin theta = L_0 sin theta$ です。$sin theta != 0$ で割って
    $ dot(phi) = L_0 / I_1 $
    です。最後に、3つめの式の $omega_3 = L_0 cos theta \/ I_3$ と、$omega_3 = dot(phi) cos theta + dot(psi)$ から
    $ dot(psi) = omega_3 - dot(phi) cos theta = L_0 cos theta (1 / I_3 - 1 / I_1) $
    です。どちらも一定なので、軸は $bold(L)$ のまわりを一定の速さで回り、物体は自分の軸のまわりに一定の速さで回ります。
    #kotae[$dot(theta) = 0$、$dot(phi) = L_0 \/ I_1$、$dot(psi) = L_0 cos theta (1 \/ I_3 - 1 \/ I_1)$]

    #strong[(2)]　3つめの式から $L_0 = I_3 omega_3 \/ cos theta$ です。傾きが小さいので、$theta$ の1次までの近似で $cos theta approx 1$ とすると
    $ dot(phi) = L_0 / I_1 approx (I_3 omega_3) / I_1 = 2 omega_3 $
    です。円板の軸は、円板が1回まわるあいだに、およそ2回ふらつきます。

    $dot(psi)$ は、$L_0 cos theta = I_3 omega_3$ を使うと、近似なしに
    $ dot(psi) = I_3 omega_3 (1 / I_3 - 1 / I_1) = -(I_3 - I_1) / I_1 omega_3 = -Omega_upright(b) $
    です。円板では $dot(psi) = -omega_3$ です。

    符号が逆になるわけは、次のとおりです。物体から見た $bold(L)$ の向き（$bold(e)_z$）の、軸に垂直な成分は $(sin theta sin psi, sin theta cos psi)$ です。これは $bold(e)_1$ から測って $90 degree - psi$ の向きなので、物体から見ると、$bold(L)$ は軸のまわりを $-dot(psi)$ で回ります。

    角速度ベクトルの軸に垂直な成分 $(omega_1, omega_2)$ は、$bold(L)$ の垂直な成分を $I_1$ で割ったもので、$bold(L)$ と同じ向きです。だから、角速度ベクトルも $-dot(psi)$ で回り、それが $Omega_upright(b)$ です。
    #kotae[およそ2倍。$dot(psi) = -Omega_upright(b)$ で、同じ動きを、空間から見た角と、物体から見た角で数えている。]

    #strong[(3)]　軸が $bold(L)$ の側へ $delta$ だけ傾いたので、$theta = 90 degree - delta$ で、$cos theta = sin delta$ です。$dot(phi)$ と $dot(psi)$ はどちらも一定なので、$phi$ が1周するあいだに $psi$ が何周するかは、2つの比です。
    $ dot(psi) / dot(phi) = (L_0 sin delta (1 \/ I_3 - 1 \/ I_1)) / (L_0 \/ I_1) = sin delta (I_1 / I_3 - 1) $
    $delta$ が小さいので $sin delta approx delta = 0.10$ とすると、$0.10 times (16 - 1) = 1.5$ です。
    #kotae[宙返り1回ごとに、およそ1.5回ひねる。]

    #strong[(4)]　(1) の3つめの式は、体の軸のまわりの角運動量が $I_3 omega_3 = L_0 cos theta$ だと言っています。これは、$bold(L)$ を体の軸へ投影した成分です。

    体の軸が $bold(L)$ に垂直なら、この成分は0で、ひねりはありません。軸を $delta$ 傾けると、$bold(L)$ は同じままでも、軸の向きの成分が $L_0 sin delta$ になります。体が軸のまわりに回らないと、つじつまが合いません。軸のまわりの慣性モーメント $I_3$ はとても小さいので、わずかな成分でも速いひねりになります。

    体を傾けたのは、選手の筋肉の力です。腕を反時計回りに動かすと、角運動量の和を変えないように、胴体が時計回りに回って傾きます。これは体の中の力なので、$bold(L)$ は変わりません。

    ひねりを止めるには、腕を逆に動かして、体の軸を $bold(L)$ に垂直な向きへもどします。体がちょうど1回ひねり終わるたびに、腕を動かした直後と同じ姿勢になるので、そのときに腕を元へもどせば、傾きも元へもどります。$cos theta = 0$ になれば $dot(psi) = 0$ で、宙返りだけが残ります。
    #kotae[軸を傾けると、変わらない $bold(L)$ が体の軸の向きの成分 $L_0 sin delta$ をもつので、軸のまわりに回る。\ 腕を逆に動かして、体の軸を $bold(L)$ に垂直にもどせば止まる。]
  ]
  #verify(
    unit: [$L_0 \/ I_1$ は（kg·m²/s）÷（kg·m²）で 1/s、つまり rad/s です。(3) の答えは、同じ単位どうしの比なので、単位のない回数です。],
    limit: [$delta -> 0$ では、ひねりも0に近づきます。また、$I_1 = I_3$ なら $dot(psi) = 0$ です。このとき $bold(omega)$ は $bold(L)$ と同じ向きで、物体は $bold(L)$ のまわりを、ただ一定の速さで回るだけだからです。],
    number: [宙返り1回に 1.0 s かかる場合を考えます。$dot(phi) approx 6.28$~rad/s なので、体の軸のまわりの角速度は $omega_3 = L_0 sin delta \/ I_3 = 16 dot(phi) sin delta approx 10.0$~rad/s です。ここから宙返りの分を引くと $dot(psi) = omega_3 - dot(phi) sin delta approx 9.4$~rad/s で、1秒に約1.5回です。],
  )
  #pitfall[
    #slip([ひねりの速さを $omega_3$ とし、(3) の答えを $16 sin delta approx 1.6$ 回とする], [$omega_3 = dot(phi) cos theta + dot(psi)$ には、宙返りの回転の、体の軸の向きの成分も入っています。体の向きのひねりは $psi$ で数えます。], [$I_1 = I_3$ の場合を考えます。物体は $bold(L)$ のまわりを回るだけで、ひねりはないはずですが、この数え方では $sin delta$ 回が残ります。])
    #slip([(3) で、$cos theta$ に $cos delta$ を入れて、約15回とする], [$theta$ は $bold(L)$ から測った角です。$delta$ は、$bold(L)$ に垂直な向きからの傾きです。], [$delta = 0$ でも15回ひねることになります。傾ける前は、ひねっていませんでした。])
    #slip([「腕の動きが、体の軸のまわりの角運動量をつくり出した」とする], [腕と胴体のあいだの力は体の中の力なので、角運動量の和を変えません。], [$dot(psi)$ は $L_0$ に比例します。宙返りをしていなければ（$L_0 = 0$）、腕を動かして体を傾けても、ひねりは続きません。])
  ]
  #further[
    回転の運動エネルギーは $(L_0^2 \/ 2) (sin^2 theta \/ I_1 + cos^2 theta \/ I_3)$ です。(3) では、傾けることで $1 + 15 sin^2 delta approx 1.15$ 倍になります。角運動量は変わらないのに増えた約15%は、腕を動かした筋肉の仕事です。
  ]
]
