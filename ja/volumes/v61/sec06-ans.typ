#import "/template/physics.typ": *

#ans-chapter([第6節　カオス])

#answer("s6.1", [6.1], aim: [安定な固定点・周期軌道のリアプノフ指数を、傾きや傾きの積から求め、符号の意味を説明できること。], back: [#box[第6節]ステップ2・6の傾きの積と対数])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　固定点は$x^* = 1 - 1 slash 2.8$で、$f'(x^*) = 2 - r = -0.8$です。軌道はこの点に落ち着くので、和のほとんどの項が$ln 0.8$になり
  $ lambda = ln abs(-0.8) approx -0.223 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　2~周期の軌道$p$、$q$では、2~回ごとにずれが$f'(p) f'(q) = -r^2 + 2 r + 4 = 0.16$~倍になります。1~回あたりにならすと
  $ lambda = 1 / 2 ln 0.16 approx -0.916 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　どちらも$lambda<0$です。ずれの大きさは1~回あたり平均で$ee^lambda$~倍に縮みます。（1）では0.8~倍、（2）では0.4~倍です。どちらの軌道でも初めの小さな誤差は消えていきます。
  ]
]

#answer("s6.2", [6.2], aim: [対称性と倍角の公式を使って$ln sin$の積分を求め、リアプノフ指数の計算に使えること。], back: [#box[第6節]ステップ4の積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$ln sin x$は$x -> 0$で$-infinity$になりますが、$sin x approx x$で、$x ln x - x$を微分すると$ln x$、$x -> 0$で$x ln x -> 0$なので、端の近くの積分は0に近づき、積分は有限の値です。$x = pi slash 2 - y$とおくと$cos x = sin y$、$dif x = -upright(d) y$で、$x = 0$のとき$y = pi slash 2$、$x = pi slash 2$のとき$y = 0$なので
  $ integral_0^(pi slash 2) ln cos x dif x = integral_(pi slash 2)^0 ln sin y (-upright(d) y) = integral_0^(pi slash 2) ln sin y dif y = I $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　（1）から
  $ 2 I = integral_0^(pi slash 2) ln (sin x cos x) dif x = integral_0^(pi slash 2) ln sin 2 x dif x - pi / 2 ln 2 $
  です。$u = 2 x$とおくと、#h(1.2pt)$integral_0^(pi slash 2) ln sin 2 x dif x = (1 slash 2) integral_0^pi ln sin u dif u$で、$sin u$は$u = pi slash 2$について対称なので、#h(1.2pt)$integral_0^pi ln sin u dif u = 2 I$です。したがって$2 I = I - (pi slash 2) ln 2$、つまり$I = -(pi slash 2) ln 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　区間$0 <= phi <= 2 pi$を長さ$pi slash 2$ずつに分けます。（1）と同じ変数の置きかえと余弦の対称性を使うと、どの区間でも$ln abs(cos phi)$の積分は$I$です。したがって
  $ 1 / (2 pi) integral_0^(2 pi) ln abs(cos phi) dif phi = (4 I) / (2 pi) = 1 / (2 pi) times 4 times (-pi / 2 ln 2) = -ln 2 $
  です。
  ]
]

#answer("s6.3", [6.3], aim: [傾きの大きさが一定の写像でリアプノフ指数を求め、予測できる回数を見積もって、精度を上げても対数でしか延びないことを確かめられること。カオスを、決まった規則にしたがうのに初めのちがいが指数関数で広がる運動として、でたらめな運動と区別して説明できること。], back: [#box[第6節]ステップ2〜5の誤差の広がり])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = 1 slash 2$のほかでは$abs(T'(x)) = 2$なので、和のどの項も$ln 2$で、$lambda = ln 2 approx 0.693$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n approx (1 slash lambda) ln (0.1 slash 10^(-16)) = ln (10^15) slash ln 2 approx 34.5 slash 0.693 approx 50$~回です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　誤差が$10^(-16)$~倍になるので、$ln (10^16) slash ln 2 approx 36.8 slash 0.693 approx 53$~回ふえるだけです。誤差を$10^(16)$分の1（1京分の1）にしても、予測できる回数は50~回から103~回ほどへと、2~倍ほどにしかなりません。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　テント写像の式に偶然の要素はなく、同じ初めの状態からは必ず同じ列が出るので、短い先なら予測できます。けれども（1）のとおり、初めのちがいは1~回ごとに2~倍（$ee^lambda = 2$）になるので、初めの状態を有限のけたしか知らなければ、（2）のように50~回ほど先で予測が外れ、（3）のように精度を上げても、予測できる回数は対数でしかふえません。予測できないのは、初めの状態を完全には知りえないからで、規則がないからではありません。次の値が前の値から決まらない、でたらめな列とは、ここがちがいます。
  ]
]
