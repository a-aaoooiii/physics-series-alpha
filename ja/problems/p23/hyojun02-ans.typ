#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：面のすぐ近くの場を「面の小さな部分がつくる場」と「ほかの源がつくる場」に分ける。
// 縦軸の目盛り：磁場なら μ0K、電場なら σ/ε0 を1とする。左の部分（z < 0）が外、右（z > 0）が中
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.35
  let W = 1.2
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(ox, lo, hi, col, dash, title) = {
    rect((ox, -0.95), (ox + W, 1.65), fill: c.gray-l, stroke: none)
    line((ox - W - 0.1, 0), (ox + W + 0.15, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.95), (ox, 1.65), stroke: st)
    content((ox + W + 0.2, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
    line((ox - W, lo * H), (ox, lo * H), stroke: (paint: col, thickness: 1.6pt, dash: dash))
    line((ox, hi * H), (ox + W, hi * H), stroke: (paint: col, thickness: 1.6pt, dash: dash))
    content((ox, 1.75), anchor: "south", lab(size: 8.5pt, fill: col)[#title])
    content((ox - W / 2, -1.02), anchor: "north", lab(size: 8pt, fill: c.sub)[外])
    content((ox + W / 2, -1.02), anchor: "north", lab(size: 8pt, fill: c.sub)[中])
  }
  panel(0, 0.5, -0.5, c.green, "solid", [その部分がつくる場])
  panel(4.0, 0.5, 0.5, c.blue, "dashed", [ほかの源がつくる場])
  panel(8.0, 1, 0, c.ink, "solid", [足した場])
  content((2.0, 0.35), anchor: "center", lab(size: 12pt)[$+$])
  content((6.0, 0.35), anchor: "center", lab(size: 12pt)[$=$])
  content((-W - 0.12, 0.5 * H), anchor: "east", lab(size: 8pt)[$1 \/ 2$])
  content((W + 0.12, -0.5 * H), anchor: "west", lab(size: 8pt)[$-1 \/ 2$])
  content((4.0 - W - 0.12, 0.5 * H), anchor: "east", lab(size: 8pt)[$1 \/ 2$])
  content((8.0 - W - 0.12, H), anchor: "east", lab(size: 8pt)[1])
  content((8.0 + W / 2, 0.1), anchor: "south", lab(size: 8pt)[0])
})

#solution([2], level: "hyojun", title: [鏡を押しているのは何か：圧力と、すぐ外のエネルギー], display: [鏡を押しているのは何か：\ 圧力と、すぐ外のエネルギー], aim: [はね返る光の圧力を、運動量の出入り、すぐ外のエネルギー密度、面電流が受ける力の3つの見方で求め、同じになることを確かめること。], fuda: "23-2, 23-4", back: [第2節の平面電磁波の磁場、第4節の運動量の流れと放射圧、第18巻第4節の導体の表面にはたらく力、第19巻第8節の面電流])[
  #plan[
    入ってくる光とはね返る光の磁場を、それぞれの進む向きから作って足します。$S_z$ と $u$ は、足した場から計算します。

    圧力は、まず運動量の出入りで求めます。次に、鏡の中で実際に力を受けている面電流を求め、磁場から受ける力を計算します。2つの答えが合えば、「光が押す」とは、鏡の電流が磁場から受ける力のことだとわかります。
  ]
  #solve[
    #strong[(1)]　平面電磁波の磁場は、進む向きの単位ベクトル $hat(bold(k))$ を使って $hat(bold(k)) times bold(E) \/ c$ です。入ってくる光では $hat(bold(k)) = bold(e)_z$、はね返る光では $hat(bold(k)) = -bold(e)_z$ で、$bold(e)_z times bold(e)_x = bold(e)_y$ なので
    $ bold(B)_1 = E_0 / c cos(k z - omega t) thin bold(e)_y, quad bold(B)_2 = (r E_0) / c cos(k z + omega t) thin bold(e)_y $
    です。はね返る光では、電場の負の符号と、進む向きの負の符号が打ち消し合います。

    $C_1 = cos(k z - omega t)$、$C_2 = cos(k z + omega t)$ と書くと、重ねた場は
    $ E_x = E_0 (C_1 - r C_2), quad B_y = E_0 / c (C_1 + r C_2) $
    です。$bold(e)_x times bold(e)_y = bold(e)_z$ と $1 \/ (mu_0 c) = c epsilon_0$ から
    $ S_z = (E_x B_y) / mu_0 = c epsilon_0 E_0^2 (C_1 - r C_2)(C_1 + r C_2) = c epsilon_0 E_0^2 (C_1^2 - r^2 C_2^2) $
    です。$C_1^2$ と $C_2^2$ の時間平均は、どの $z$ でも $1 \/ 2$ なので、平均は次のようになります。
    $ chevron.l S_z chevron.r = (c epsilon_0 E_0^2) / 2 (1 - r^2) = (1 - r^2) I $

    エネルギー密度は、$B_y^2 \/ (2 mu_0) = (epsilon_0 E_0^2 \/ 2)(C_1 + r C_2)^2$ なので
    $ u = (epsilon_0 E_0^2) / 2 [(C_1 - r C_2)^2 + (C_1 + r C_2)^2] = epsilon_0 E_0^2 (C_1^2 + r^2 C_2^2) $
    です。かけ合わせた項 $C_1 C_2$ は、電場と磁場で符号が逆なので消えます。時間平均は次のとおりで、これも $z$ によりません。
    $ chevron.l u chevron.r = (epsilon_0 E_0^2) / 2 (1 + r^2) = (1 + r^2) I / c $

    比は $chevron.l S_z chevron.r \/ chevron.l u chevron.r = c (1 - r^2) \/ (1 + r^2)$ です。$r = 1 \/ 2$ では $(3 \/ 4) \/ (5 \/ 4) = 0.6$ なので、$0.6 c$ です。2つの光はどちらも速さ $c$ で進みますが、逆向きに戻るエネルギーがあるので、差し引きの流れは遅く見えます。
    #kotae[$chevron.l S_z chevron.r = (1 - r^2) I$、$chevron.l u chevron.r = (1 + r^2) I \/ c$（どちらも $z$ によらない）。$r = 1 \/ 2$ で $0.6$ 倍。]

    #strong[(2)]　面積 1 m² の面に、1秒に出入りする運動量を数えます。入ってくる光は、$+z$ の向きの運動量 $I \/ c$ を運びこみます。はね返る光は、振幅が $r$ 倍なので強度は $r^2 I$ で、$-z$ の向きの運動量 $r^2 I \/ c$ を持ち去ります。

    面が受けとるのは、（運びこまれた運動量）−（持ち去られた運動量）です。持ち去られた分は $z$ 成分が $-r^2 I \/ c$ なので
    $ I / c - (-r^2 I / c) = (1 + r^2) I / c $
    です。これが圧力です。

    (1) の $chevron.l u chevron.r$ と、同じ式になりました。向こう側へ通りぬける光がないとき、面は、すぐ外のエネルギー密度の平均と同じ大きさの圧力で押されます。どれだけはね返すか（$r$）によらず成り立ちます。
    #kotae[圧力は $(1 + r^2) I \/ c$。どの $r$ でも、面のすぐ外の $chevron.l u chevron.r$ に等しい。]

    #strong[(3)]　$r = 1$ のとき、面のすぐ外（$z = 0$）の場は、$C_1 = C_2 = cos omega t$ から
    $ E_x = 0, quad B_y = (2 E_0) / c cos omega t $
    です。中の場は0です。

    面をまたいで、$y$ の向きに長さ $L$、$z$ の向きにごく薄い長方形をとります。$+x$ の側から見て反時計回りにたどると、外の辺を $+y$ の向きに、中の辺を $-y$ の向きに進みます。磁場の循環は $L B_y$（外）$- L times 0$（中）です。長方形を $+x$ の向きに通りぬける電流は $K L$ です。長方形を薄くすると面積が0に近づくので、変位電流の分は残りません。
    $ L times (2 E_0) / c cos omega t = mu_0 K L, quad "したがって" quad bold(K) = (2 E_0) / (mu_0 c) cos omega t thin bold(e)_x $

    次に、力を求めます。両側の磁場の平均は、外の値と0の平均なので、$macron(bold(B)) = (E_0 \/ c) cos omega t thin bold(e)_y$ です。$bold(e)_x times bold(e)_y = bold(e)_z$ なので、単位面積あたりの力は
    $ bold(K) times macron(bold(B)) = (2 E_0^2) / (mu_0 c^2) cos^2 omega t thin bold(e)_z = 2 epsilon_0 E_0^2 cos^2 omega t thin bold(e)_z $
    です。向きは $+z$、つまり鏡を押す向きです。時間平均は $epsilon_0 E_0^2$ で、$I = c epsilon_0 E_0^2 \/ 2$ から $2 I \/ c$ です。(2) で $r = 1$ とした値と一致します。
    #kotae[$bold(K) = (2 E_0 \/ (mu_0 c)) cos omega t thin bold(e)_x$。力の時間平均は $+z$ の向きに $epsilon_0 E_0^2 = 2 I \/ c$ で、(2) の $r = 1$ と一致する。]

    #strong[(4)]　面の小さな部分は、自分がつくる場からは力を受けません。力を決めるのは、「ほかの源」がつくる場だけです。そこで、面のすぐ近くの場を、その部分がつくる場と、ほかの源がつくる場に分けます（図1）。

    #zu([1], fig-half, [面のすぐ外と中の場。磁場では $mu_0 K$、帯電した導体の電場では $sigma \/ epsilon_0$ を1として描いた。その部分がつくる場（緑）は両側で逆向き、ほかの源がつくる場（青の破線）は両側で同じ。足すと、外で1、中で0になる。])

    帯電した導体では、面の小さな部分の電荷がつくる電場は、外で外向きに $sigma \/ (2 epsilon_0)$、中で内向きに $sigma \/ (2 epsilon_0)$ です。足して外で $sigma \/ epsilon_0$、中で0になるには、ほかの電荷がつくる電場は、両側とも外向きに $sigma \/ (2 epsilon_0)$ でなければなりません。力は、この電場に $sigma$ をかけた $sigma^2 \/ (2 epsilon_0)$ です。

    鏡でも同じです。面電流の小さな部分がつくる磁場は、外で $+mu_0 K \/ 2$、中で $-mu_0 K \/ 2$ です（$y$ 成分）。足して外で $mu_0 K$、中で0になるには、ほかの源がつくる磁場は、両側とも $+mu_0 K \/ 2$ です。

    どちらの場合も、その部分がつくる場は両側で逆向きなので、両側の平均をとると消え、ほかの源がつくる場だけが残ります。「両側の平均を使う」とは、自分がつくる場を除くことです。

    鏡では、ほかの源がつくる磁場 $mu_0 K \/ 2 = (E_0 \/ c) cos omega t$ は、入ってくる光の磁場 $bold(B)_1$ そのものです。鏡の電流を押しているのは、入ってくる光の磁場だったのです。
    #kotae[面の小さな部分は、自分がつくる場からは力を受けない。その場は両側で逆向きなので、平均をとると消え、ほかの源がつくる場（外の値の半分）だけが残る。電荷でも電流でも同じ。]
  ]
  #verify(
    unit: [$I \/ c$ は（W/m²）÷（m/s）で J/m³、つまり N/m² です。圧力とエネルギー密度は、同じ単位の量です。$K B$ は（A/m）×（N/(A·m)）で N/m² です。],
    limit: [$r = 0$（すべて吸収）では $chevron.l S_z chevron.r = I$、圧力は $I \/ c$ です。$r = 1$（すべてはね返る）では $chevron.l S_z chevron.r = 0$、圧力は $2 I \/ c$ です。どちらも、よく知っている値に戻ります。],
    number: [$I = 1.0 times 10^3 space "W/m"^2$ なら $E_0 approx 8.7 times 10^2$~V/m です。面電流の振幅は $2 c epsilon_0 E_0 approx 4.6$~A/m、磁場の平均の振幅は $E_0 \/ c approx 2.9 times 10^(-6)$~T で、積の半分は $6.7 times 10^(-6) space "N/m"^2$ です。$2 I \/ c$ と合います。],
  )
  #pitfall[
    #slip([面に残るエネルギー $(1 - r^2) I$ から、圧力を $(1 - r^2) I \/ c$ とする], [はね返る光は、エネルギーでは引き算ですが、運動量では、逆向きに持ち去るので足し算になります。], [$r = 1$ を入れると圧力が0になり、鏡は光に押されないことになります。(3) の $2 I \/ c$ と合いません。])
    #slip([(3) で、すぐ外の磁場 $(2 E_0 \/ c) cos omega t$ をそのまま使う], [面電流が自分でつくる磁場 $mu_0 K \/ 2$ まで、力に数えてしまっています。], [力の時間平均が $4 I \/ c$ となり、(2) の2倍になります。運びこまれた運動量より多く受けとることになって、保存則に合いません。])
    #slip([$z = 0$ の電場の振幅 $(1 - r) E_0$ から、強度を $(1 - r)^2 I$ とする], [強度が振幅の2乗で決まるのは、1つの向きに進む波だけです。逆向きの波が重なった場には使えません。], [$r = 1 \/ 2$ で $0.25 I$ となり、(1) の $chevron.l S_z chevron.r = 0.75 I$ と違います。])
  ]
  #further[
    面電流がつくる磁場は、外では $bold(B)_2$ と同じ、中では入ってくる光を打ち消す形になっています。はね返る光とは、鏡の電流が出した波なのです。はね返る割合が、物質の性質からどう決まるかは、第24巻第2節「フレネルの式」で扱います。
  ]
]
