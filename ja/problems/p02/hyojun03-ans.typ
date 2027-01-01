#import "/template/companion.typ": *

#solution([3], level: "hyojun", title: [地球に巻いたひもを、1か所で引き上げる], aim: [1次の項どうしが打ち消し合う場面を見分け、次に残る次数まで展開を進めること。残った次数から、2つの量のあいだの比例のしかたを読むこと。], fuda: "2-4, 2-8", back: [第4節のテイラー展開、第8節の小角近似と、そのずれの見積もり])[
  #plan[
    ひもの長さを、「地面に沿う部分」と「まっすぐな部分」に分けて数えると、余り $delta$ は $tan theta$ と $theta$ の差で決まります。$theta$ が小さいと、この2つはほとんど同じ大きさです。差をとると1次の項が消えるので、小角近似では足りません。次に残る項はどれかを、展開で調べます。

    高さ $h$ のほうは、$theta$ の2次の項から始まります。$delta$ と $h$ で、残る次数が違うことが、(4) の答えになります。
  ]
  #solve[
    #strong[(1)]　ひもの円の半径を $R + d$ とします（$d$ が地面からの高さ）。長さは $2 pi (R + d)$ で、これが $2 pi R + delta$ に等しいので、$2 pi d = delta$ です。
    $ d = delta / (2 pi) = 1 / 6.28 approx 0.16 "m" $
    式に $R$ が残らないので、地球の半径が2倍でも高さは変わりません。
    #kotae[約 0.16 m。地球の半径によらず、変わらない。]

    #strong[(2)]　AP は A で地面に接する線なので、半径 OA と垂直です。三角形 OAP は、A が直角の直角三角形で、$"OA" = R$、O での角が $theta$ です。
    $ "AP" = R tan theta, quad "OP" = R / (cos theta) $

    ひもの長さを数えます。まっすぐな部分は、両側で $2 R tan theta$ です。そのかわり、地面に沿う部分は、角 $2 theta$ の弧の分だけ短くなって、$2 pi R - 2 R theta$ です。合計がひもの長さ $2 pi R + delta$ なので
    $ 2 pi R - 2 R theta + 2 R tan theta = 2 pi R + delta quad "つまり" quad 2 R (tan theta - theta) = delta $
    となります。頂点の高さは、OP から地球の半径を引いたものです。
    $ h = "OP" - R = R (1 / (cos theta) - 1) $
    #kotae[まっすぐな部分 $2 R tan theta$ と、減った弧 $2 R theta$ の差が $delta$。$h = R (1 \/ cos theta - 1)$。]

    #strong[(3)]　$tan theta approx theta$ とすると、(2) の左辺は0になり、「$0 = delta$」というありえない式になります。$theta$ が決まらないのは、小角近似では $theta$ の1次の項までしか見ていないのに、その1次の項がちょうど打ち消し合うからです。そこで、次の3次の項まで残します。
    $ 2 R (theta + theta^3 / 3 - theta) = delta quad "つまり" quad theta^3 = (3 delta) / (2 R) $

    高さは、$cos theta approx 1 - theta^2 \/ 2$ と、1次の近似 $1 \/ (1 - x) approx 1 + x$ を使うと
    $ h approx R (1 + theta^2 / 2 - 1) = (R theta^2) / 2 $
    です。こちらは2次の項が最初に残ります。$theta = (3 delta \/ (2 R))^(1 \/ 3)$ を入れ、$R$ を $(R^3)^(1 \/ 3)$ と見て3乗根の中に入れます。
    $ h approx R / 2 ((3 delta) / (2 R))^(2 \/ 3) = 1 / 2 (R^3 dot (9 delta^2) / (4 R^2))^(1 \/ 3) = 1 / 2 ((9 R delta^2) / 4)^(1 \/ 3) $

    数を入れます。$9 R delta^2 \/ 4 = 1.44 times 10^7$ で、$243^3 approx 1.43 times 10^7$ なので、3乗根は約 243 m です。
    $ h approx 243 / 2 approx 1.2 times 10^2 "m" $
    $theta$ は、$h approx R theta^2 \/ 2$ を逆に解くと求めやすくなります。
    $ theta approx sqrt((2 h) / R) = sqrt(243 / (6.4 times 10^6)) approx sqrt(38 times 10^(-6)) approx 6.2 times 10^(-3) $
    点 A までの距離は、弧の長さ $R theta$ です。丸めた $6.2 times 10^(-3)$ をかけると2けた目がずれるので、$theta approx sqrt(2 h \/ R)$ のまま $R$ をかけます。$R sqrt(2 h \/ R) = sqrt(2 h R)$ です。
    $ R theta approx sqrt(2 h R) = sqrt(243 times 6.4 times 10^6) approx 3.9 times 10^4 "m" $

    たった 1 m の余りで、ひもは 39 km 先まで地面を離れ、高いビルほどの高さまで上がります。なお、展開で捨てた項は、残した項の $theta^2 tilde 4 times 10^(-5)$ 倍の程度なので、この桁数では差が出ません。
    #kotae[$tan theta approx theta$ では、$0 = delta$ となって決まらない。\ $h approx 1.2 times 10^2$~m、$theta approx 6.2 times 10^(-3)$、点 A までは約 39 km。]

    #strong[(4)]　(3) の式の3乗根の中には $delta^2$ があるので、$h$ は $delta^(2 \/ 3)$ に比例します。8の3乗根は2なので、$delta$ が8倍なら、$h$ は $2^2 = 4$ 倍です。$delta$ が 1 mm、つまり 1 m の $10^(-3)$ 倍なら、3乗根は $10^(-1)$ なので、$h$ は $10^(-2)$ 倍の約 1.2 m です。余りが 1 mm しかなくても、下をくぐれるほど上がります。

    (1) では、浮かせた高さ $d$ と余り $delta$ が、どちらも1次でつながっていました（$delta = 2 pi d$）。(2) では、$delta$ のほうは1次の項が打ち消し合って3次の項が残り、$h$ のほうは2次の項が残ります。
    $ delta approx (2 R) / 3 theta^3, quad h approx R / 2 theta^2 $
    $theta$ は $delta^(1 \/ 3)$ に比例し、$h$ は $theta^2$ に比例するので、$h$ は $delta^(2 \/ 3)$ に比例します。小さい $theta$ では、$theta^3$ は $theta^2$ よりずっと小さいので、ほんの少しの余りから、大きな高さが生まれるのです。
    #kotae[8倍で4倍。$delta = 1$~mm なら約 1.2 m。\ 余りは $theta$ の3次、高さは $theta$ の2次の項で決まり、$h$ は $delta^(2 \/ 3)$ に比例するから。]
  ]
  #verify(
    unit: [$9 R delta^2 \/ 4$ は m×m² で m³ なので、その3乗根の $h$ は m です。$3 delta \/ (2 R)$ は m を m で割った数で、角 $theta$ に単位がないことと合います。],
    limit: [余り $delta$ を0に近づけると、$h$ も $theta$ も0に近づき、ひもは地面にぴったり沿った形に戻ります。],
    number: [求めた $theta approx 6.2 times 10^(-3)$ を、$2 R theta^3 \/ 3$ に入れ直します。$6.2^3 approx 238$ なので、$(2 \/ 3) times 6.4 times 10^6 times 238 times 10^(-9) approx 1.0$~m となり、余り $delta = 1$~m に戻ります。],
  )
  #pitfall[
    - (2) で、まっすぐな部分 $2 R tan theta$ だけを余りと考え、地面に沿う部分が短くなることを忘れる誤りです。$2 R tan theta = delta$ とすると、$theta approx 7.8 times 10^(-8)$、$h approx 2 times 10^(-8)$~m になります。(1) の 0.16 m よりずっと低く、1か所だけを引き上げたのにおかしい、と気づけます。
    - (3) で、「$0 = delta$ だから、ひもは引き上げられない」と結論してしまう誤りです。左辺は0ではなく、「1次の範囲では0に見えるほど小さい」だけです。打ち消し合いが起きたら、次に残る次数まで展開します。
    - (4) で、(1) と同じように $h$ が $delta$ に比例すると考える誤りです。$delta = 1$~mm での高さが 0.12 m となり、本当の 1.2 m の10分の1になってしまいます。
  ]
  #further[
    2つの量の「1次どうし」が打ち消し合い、次の次数が主役になることは、物理でよく起こります。たとえば、月が海の水を引く力は、地球のどこでもほとんど同じで、わずかな違いだけが潮の満ち引きを起こします。何が打ち消し合うのかを先に見つけておくと、何次まで展開すればよいかが、計算の前にわかります。
  ]
]
