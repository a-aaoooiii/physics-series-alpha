#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：角 α = 14° だけ反時計回りに傾けた断面。G は断面の中心（重心）、B は水面より下の部分の重心。
// 断面に固定した座標で、水面は Y = −X tan α。X_B = −tan α·a²/(6h)、Y_B = −h/4 + tan² α·a²/(12h)
#let tilt(a, h) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 14deg
  let t = calc.tan(al)
  let ca = calc.cos(al)
  let sa = calc.sin(al)
  let L(X, Y) = (X * ca - Y * sa, X * sa + Y * ca)
  let W = 2.45
  rect((-W, -1.75), (W, 0), fill: c.blue-l, stroke: none)
  line(L(-a / 2, -h / 2), L(a / 2, -h / 2), L(a / 2, h / 2), L(-a / 2, h / 2), close: true, fill: c.orange-l, stroke: none)
  // 水面より下の部分を濃くする
  line(L(-a / 2, -h / 2), L(a / 2, -h / 2), L(a / 2, -t * a / 2), L(-a / 2, t * a / 2), close: true, fill: c.orange.lighten(55%), stroke: none)
  line(L(-a / 2, -h / 2), L(a / 2, -h / 2), L(a / 2, h / 2), L(-a / 2, h / 2), close: true, stroke: (paint: c.ink, thickness: 1.1pt))
  line((-W, 0), (W, 0), stroke: (paint: c.blue, thickness: 0.9pt))
  // 断面の中心線（もとの鉛直）
  line(L(0, -h / 2 - 0.1), L(0, h / 2 + 0.3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), (0, h / 2 + 0.42), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.17, h / 2 + 0.36), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$alpha$])
  let B = L(-t * a * a / (6 * h), -h / 4 + t * t * a * a / (12 * h))
  // 力
  arr((0, 0), (0, -1.5), color: c.red, w: 1.3pt)
  content((if B.at(0) > 0 { -0.1 } else { 0.1 }, -1.47), anchor: if B.at(0) > 0 { "north-east" } else { "north-west" }, lab(fill: c.red)[$W$])
  arr(B, (B.at(0), B.at(1) + 1.5), color: c.blue, w: 1.3pt)
  content((B.at(0) + if B.at(0) > 0 { 0.1 } else { -0.1 }, B.at(1) + 1.1), anchor: if B.at(0) > 0 { "west" } else { "east" }, lab(fill: c.blue)[$W$])
  circle((0, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((if B.at(0) > 0 { -0.08 } else { 0.08 }, 0.05), anchor: if B.at(0) > 0 { "south-east" } else { "south-west" }, lab(size: 8.5pt)[G])
  circle(B, radius: 0.055, fill: c.blue, stroke: none)
  content((B.at(0) + if B.at(0) > 0 { 0.12 } else { -0.1 }, B.at(1) - 0.05), anchor: if B.at(0) > 0 { "west" } else { "east" }, lab(size: 8.5pt, fill: c.blue)[B])
})

#solution([5], level: "hatten", title: [木の角材は、まっすぐ浮いていられるか], aim: [積の微分の公式とガウスの定理から新しい積分の式を作り、面にはたらく力のトルクを、体積の重心の話に直すこと。その結果で、浮かび方の安定を判定すること。], fuda: "16-2, 16-7, 15-4", back: [第7節の積の微分の公式（外積の発散、関数をかけた場の回転）、第2節の回転、第15巻第4節のガウスの定理。トルクは第5巻第4節、重心は第5巻第3節])[
  #plan[
    (1) の両辺はベクトルです。ガウスの定理はスカラーの式なので、勝手な定ベクトル $bold(c)$ との内積をとり、$bold(G) times bold(c)$ という場の流束に直します。最後に、$bold(c)$ が何でもよいことを使って外します。

    (2) のトルクは $bold(r) times (-p hat(bold(n)))$ を面の上で足したものです。外積の順を入れかえると、(1) で $bold(G) = p bold(r)$ とおいた形になります。

    (3) は、傾けると、水面より下の部分の重心が断面の中のどこへ動くかを求め、それが重心より右にくるか左にくるかを見ます。
  ]
  #solve[
    #strong[(1)]　$bold(c)$ を、場所によらない勝手なベクトルとします。場 $bold(G) times bold(c)$ の発散は、外積の発散の公式 $op("div") (bold(E) times bold(F)) = bold(F) dot op("rot") bold(E) - bold(E) dot op("rot") bold(F)$ で計算できます。$op("rot") bold(c) = bold(0)$ なので、残るのは1項だけです。
    $ op("div") (bold(G) times bold(c)) = bold(c) dot op("rot") bold(G) $

    面の上では、外へ出ていく成分が要ります。スカラー三重積は、3つのベクトルを順に回しても変わりません。
    $ (bold(G) times bold(c)) dot hat(bold(n)) = bold(c) dot (hat(bold(n)) times bold(G)) $
    この2つを、場 $bold(G) times bold(c)$ についてのガウスの定理に入れます。$bold(c)$ は定ベクトルなので、積分の外に出せます。
    $ bold(c) dot integral.surf_S hat(bold(n)) times bold(G) dif S = bold(c) dot integral_V op("rot") bold(G) dif V $
    これは、どんな $bold(c)$ でも成り立ちます。$bold(c)$ を $bold(e)_x$、$bold(e)_y$、$bold(e)_z$ にとると、2つの積分の $x$、$y$、$z$ 成分がそれぞれ等しいことがわかり、求める式が得られます。

    #kotae[$bold(G) times bold(c)$（$bold(c)$ は定ベクトル）にガウスの定理を使う。$bold(c)$ が何でもよいので、ベクトルとして等しい。]

    #strong[(2)]　#strong[トルクを面積分で書く]。位置 $bold(r)$ の小さな面にはたらく力のトルクは $bold(r) times (-p hat(bold(n)) dif S)$ です。外積は順を入れかえると符号が変わるので、$hat(bold(n)) times (p bold(r)) dif S$ と書けます。

    水面より下の部分の領域を $V$ とします（体積と同じ文字を使います）。$V$ を囲む閉じた面は、水に触れている表面と、物体を水面の高さで切った断面からできています。この断面は深さ $d = 0$ で $p = 0$ なので、積分に加えても値は変わりません。

    物体の中に水はありませんが、$p = rho g d$ は位置の関数として、$V$ の中でも決まるなめらかな関数です。そこで、(1) を $bold(G) = p bold(r)$ として使えます。
    $ bold(N) = integral.surf hat(bold(n)) times (p bold(r)) dif S = integral_V op("rot") (p bold(r)) dif V $

    #strong[回転を計算する]。関数をかけた場の回転の公式を使います。位置ベクトルの回転は0なので、残るのは1項です。
    $ op("rot") (p bold(r)) = p op("rot") bold(r) + nabla p times bold(r) = nabla p times bold(r) $
    $z$ 軸を鉛直上向きにとると、上へ行くほど浅くなるので $nabla p = -rho g bold(e)_z$ で、これは定ベクトルです。積分の外に出せます。
    $ bold(N) = -rho g bold(e)_z times integral_V bold(r) dif V $

    $integral_V bold(r) dif V$ を体積 $V$ で割ったものは、領域 $V$ を一様な物質で満たしたときの重心の位置 $bold(r)_upright(B)$ です。$integral_V bold(r) dif V = V bold(r)_upright(B)$ を入れ、外積の順をもう1回入れかえます。
    $ bold(N) = -rho g V bold(e)_z times bold(r)_upright(B) = bold(r)_upright(B) times (rho g V bold(e)_z) $
    右辺は、上向きで大きさ $rho g V$ の力が、点 $bold(r)_upright(B)$ にはたらくときのトルクです。

    #kotae[$bold(N) = bold(r)_upright(B) times (rho g V bold(e)_z)$。はたらく点は、水面より下の部分を一様な物質で満たしたときの重心 B。物体の重心ではない。]

    #strong[(3)]　#strong[水面の位置]。角材は一様なので、重心 G は断面の中心です。角材の重さを $W$ とすると、つり合いから、浮力の大きさも $W$ です。密度が水の半分なので、断面の面積のちょうど半分が、水面より下にあります。

    長方形は、中心を通る直線なら、どの向きの直線でも、面積が半分に分かれます。だから、傾けても、水面は断面の中心 G を通ります。

    #strong[断面に固定した座標]。G を原点とし、幅の向きに $X$、高さの向きに $Y$ をとった座標を、断面に固定します。断面を反時計回りに $alpha$ だけ傾けると、断面から見た水面は、逆に時計回りに $alpha$ だけ傾きます。水面の式は $Y = -X tan alpha approx -alpha X$ です。

    水面より下の部分は、$-a \/ 2 <= X <= a \/ 2$ で、$Y = -h \/ 2$ から $Y = -alpha X$ までの台形です。位置 $X$ での縦の長さは $h \/ 2 - alpha X$、面積は $a h \/ 2$ です。重心の $X$ 座標は、$X$ に縦の長さをかけて積分し、面積で割ったものです。
    $ X_upright(B) = 2 / (a h) integral_(-a\/2)^(a\/2) X (h / 2 - alpha X) dif X = 2 / (a h) dot (-(alpha a^3) / 12) = -(a^2 alpha) / (6 h) $
    B は、沈んだ左側へ $a^2 alpha \/ (6 h)$ だけずれます。$Y$ 座標も同じように求めます。位置 $X$ の縦の線分のまん中は、高さ $(1 \/ 2)(-h \/ 2 - alpha X)$ にあります。これに縦の長さをかけて積分します。
    $ Y_upright(B) = 2 / (a h) integral_(-a\/2)^(a\/2) 1 / 2 (alpha^2 X^2 - h^2 / 4) dif X approx -h / 4 $
    $alpha$ の1次の項はないので、傾ける前と同じ $-h \/ 4$ です。

    #strong[水平な位置に直す]。断面を反時計回りに $alpha$ 傾けると、断面の点 $(X, Y)$ の水平な位置（右向きを正）は $X cos alpha - Y sin alpha approx X - alpha Y$ です。B の水平な位置は
    $ x_upright(B) = X_upright(B) - alpha Y_upright(B) = -alpha (a^2 / (6 h) - h / 4) $
    です。かっこの中の1つめは、水面より下の部分の形が変わって、B が沈んだ側へ寄る効果です。2つめは、G より下にある B が、断面といっしょに反対側へ振れる効果です。

    #strong[トルクの向き]。G のまわりでは、G にはたらく重力のトルクは0です。(2) から、水の力のトルクは、上向きの力 $W$ が B にはたらくときと同じで、反時計回りを正として
    $ N = W x_upright(B) = -W alpha (a^2 / (6 h) - h / 4) $
    です。$alpha > 0$ のとき、もとに戻す向きは時計回り（$N < 0$）です。条件は $a^2 \/ (6 h) > h \/ 4$、つまり $a^2 \/ h^2 > 3 \/ 2$ なので
    $ a / h > sqrt(3 / 2) approx 1.22 $
    です。幅が高さの約1.22倍より広ければ、まっすぐ浮いていられます（図2(a)）。

    正方形では $a \/ h = 1$ で、この条件を満たしません。$N = +W a alpha \/ 12$ となって、傾きを増す向きに回されます（図2(b)）。少しでも傾くと、そのまま倒れていきます。

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
        tilt(3.42, 1.9), tilt(2.3, 2.3),
        [(a) $a \/ h = 1.8$（もとに戻る）], [(b) $a \/ h = 1$（さらに傾く）],
      )
    }, [角材を反時計回りに傾けたところ（角は大きめに描いた）。重力（赤）は G に、浮力（青）は、水面より下の部分の重心 B にはたらく。(a) では B が G の左にあり、時計回りに戻される。(b) では B が G の右にあり、さらに反時計回りに回される。])

    #kotae[$a \/ h > sqrt(3 \/ 2) approx 1.22$。正方形の断面では、少し傾くとトルクが傾きを増す向きになり、まっすぐのままではいられない。]
  ]
  #verify(
    unit: [(1) の左辺は、場に面積をかけたものです。右辺は、回転（場の単位 ÷ m）に体積（m³）をかけたもので、どちらも場の単位に m² をかけた単位です。(3) の $a^2 \/ h$ と $h$ はどちらも長さで、力 $W$ をかけてトルクの単位 N·m になります。],
    limit: [$a$ が $h$ よりずっと大きい（平たい板）と、$a^2 \/ (6 h)$ がとても大きくなり、強くもとに戻されます。$a$ が $h$ よりずっと小さい（立てた薄い板）と、B は水平な位置 $alpha h \/ 4$ にあり、倒れます。どちらも、水に浮かべた板のふるまいと合います。],
    number: [(1) を、半径 $R$ の球と、回る場 $bold(G) = (-y, x, 0)$ で確かめます。回転は $2 bold(e)_z$ なので、右辺の $z$ 成分は、体積 $4 pi R^3 \/ 3$ をかけて $8 pi R^3 \/ 3$ です。左辺では、$hat(bold(n)) times bold(G)$ の $z$ 成分が $(x^2 + y^2) \/ R = R sin^2 theta$ です。球面の上で積分すると
      $ integral_0^(2 pi) integral_0^pi R sin^2 theta dot R^2 sin theta dif theta dif phi = 2 pi R^3 dot 4 / 3 = (8 pi R^3) / 3 $
      となり、一致します。],
  )
  #pitfall[
    #slip([(3) で、B が断面の中で動くことを忘れる], [傾くと、沈んだ側の水面より下の部分が増え、B はそちらへ寄ります。], [$x_upright(B) = alpha h \/ 4$ だけになり、どんなに幅の広い板も倒れることになります。水に浮かべた板が平らに浮くことと合わないので気づけます。])
    #slip([(3) で、断面の中の $X_upright(B)$ を、そのまま水平な位置とする], [断面が傾いているので、G より $h \/ 4$ 低い B は、水平にも $alpha h \/ 4$ だけ動きます。], [$x_upright(B) = -a^2 alpha \/ (6 h)$ となり、どんなに薄い板でも立ったまま浮くことになって、気づけます。])
    #slip([浮力は、物体の重心にはたらくとする], [(2) のとおり、水面より下の部分の重心にはたらきます。], [G に重力も浮力もはたらくなら、トルクはいつも0で、どんな向きでもつり合うことになります。])
  ]
  #further[
    正方形の角材は、どこで止まるでしょうか。$45 degree$ 傾いて、対角線の1本が水面に重なる向きです。B の深さは、まっすぐなときは $a \/ 4 = 0.250 a$ ですが、この向きでは直角二等辺三角形の重心なので $a \/ (3 sqrt(2)) approx 0.236 a$ と、浅くなります。水面の高さは変わらないので、角材と、押しのけた水とを合わせたポテンシャルエネルギーは「$W times$ B の深さ」に定数を足したもので、この向きで最小になります。
  ]
]
