#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：D = 400 km のときの、いちばん早いトンネル（青）とまっすぐなトンネル（橙）。縦と横は同じ縮尺（1 cm = 46 km）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sc = 1 / 46
  let R = 6400
  let D = 400
  let a = D / (2 * calc.pi)
  let span = D / R
  let th = (paint: c.sub, thickness: 0.5pt)
  let P(u) = {
    let X = (R - a) * calc.cos(u) + a * calc.cos((R - a) / a * u)
    let Y = (R - a) * calc.sin(u) - a * calc.sin((R - a) / a * u)
    let t0 = span / 2
    // はじめの向き（A）を、鉛直から左へ span/2 の向きに置く
    ((-calc.sin(t0) * X + calc.cos(t0) * Y) * sc, (calc.cos(t0) * X + calc.sin(t0) * Y - R) * sc)
  }
  let G(u) = (R * calc.sin(u) * sc, R * (calc.cos(u) - 1) * sc)
  curve(G, -span * 0.62, span * 0.62, n: 40, stroke: (paint: c.sub.darken(30%), thickness: 0.9pt))
  curve(P, 0, span, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  line(G(-span / 2), G(span / 2), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (u, nm, an) in ((-span / 2, [A], "south-east"), (span / 2, [B], "south-west")) {
    circle(G(u), radius: 0.07, fill: c.ink, stroke: 0.6pt + white)
    content((G(u).at(0), G(u).at(1) + 0.1), anchor: an, lab(size: 8.5pt, nm))
  }
  let yb = (R - 2 * a - R) * sc
  line((0, -0.14), (0, yb + 0.04), stroke: th, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0.12, yb * 0.55), anchor: "west", lab(size: 8.5pt, fill: c.sub)[127 km])
  content((0, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.sub)[地表に沿って 400 km])
  content((-0.25, -0.2), anchor: "north-east", lab(size: 8pt, fill: c.orange)[まっすぐ（深さ 3.1 km）])
  content((-3.3, -1.75), anchor: "north-east", lab(size: 8pt, fill: c.blue)[いちばん早いトンネル])
})

#solution([1], level: "hatten", title: [地球の中を通る、いちばん早いトンネル], aim: [速さが場所で変わる問題を、自分で選んだ座標で汎関数に直し、第一積分で解くこと。形の名前を知らなくても、方程式の積分だけから深さと時間を引き出すこと。], fuda: "12-2, 12-4, 6-1", back: [第2節の「すべり下りる時間の汎関数」、第4節の第一積分、第6巻第1節の球殻の定理（球の中の重力）])[
  #plan[
    かかる時間は「小さな部分の長さ÷速さ」を足したものです。速さは、力学的エネルギー保存則から、O からの距離 $r$ だけで決まります。長さも、極座標で書くと $r$ と $dif r \/ upright(d) phi$ で書けます。

    すると、積分する関数は $phi$ を含まないので、第一積分が使えます。定数は、いちばん深いところで $dif r \/ upright(d) phi = 0$ になることから、$b$ で決まります。

    そのあとの時間と角の広がりは、どちらも、変数を $phi$ から $r$ に取りかえた積分で求めます。
  ]
  #solve[
    #strong[(1)]　はじめに、速さを求めます。物体の質量を $m$ とすると、重力は O を向き、大きさは $r$ に比例して、$r = R$ で $m g$ です。つまり、大きさは $m g r \/ R$ です。

    トンネルはなめらかなので、壁の力は進む向きと垂直で、仕事をしません。地表の A で速さが0だったので、$r$ のところでの運動エネルギーは、$r$ から $R$ までに重力がする仕事に等しくなります。
    $ 1 / 2 m v^2 = integral_r^R (m g w) / R dif w = (m g) / (2 R) (R^2 - r^2) $
    （$w$ は積分の変数です。）これを $v$ について解くと、次のとおりです。
    $ v = sqrt((g (R^2 - r^2)) / R) $

    次に、長さです。角が $dif phi$ だけ変わるあいだに、物体は、中心から遠ざかる向きに $dif r$、それと垂直な向きに $r dif phi$ だけ動きます。ここからは「′」を $phi$ での微分とし、$r' = upright(d) r \/ upright(d) phi$ と書くと、小さな部分の長さは
    $ dif s = sqrt((dif r)^2 + r^2 (dif phi)^2) = sqrt(r'^2 + r^2) dif phi $
    です。かかる時間は $dif s \/ v$ を足したもので、$phi$ の両端を $phi_upright(A)$、$phi_upright(B)$ とすると、次の汎関数になります。
    $ t[r] = integral_(phi_upright(A))^(phi_upright(B)) f(r, r') dif phi, quad f = sqrt(r'^2 + r^2) / v(r) = sqrt(R / g) sqrt((r'^2 + r^2) / (R^2 - r^2)) $

    $f$ は $phi$ を含みません。そこで、2階の方程式を解くかわりに、$r' (partial f \/ partial r') - f$ が一定であることを使います。$v$ は $r'$ を含まないので
    $ r' (partial f) / (partial r') - f = r'^2 / (v sqrt(r'^2 + r^2)) - sqrt(r'^2 + r^2) / v = -r^2 / (v sqrt(r'^2 + r^2)) $
    です。最後の等号では、2つ目の項の分母を $v sqrt(r'^2 + r^2)$ にそろえて、$r'^2$ を打ち消しました。

    この量は、トンネルのどこでも同じ値です。値は、いちばん深いところで決めます。そこでは $r = b$、$r' = 0$ なので、$sqrt(r'^2 + r^2) = b$ です。そこでの速さを $v_b = sqrt(g (R^2 - b^2) \/ R)$ と書くと
    $ r^2 / (v sqrt(r'^2 + r^2)) = b / v_b $
    となります。これを①とします。

    両辺を2乗し、$v^2$ と $v_b^2$ を入れます。両辺にある $R \/ g$ は約されて
    $ r^4 / ((R^2 - r^2)(r'^2 + r^2)) = b^2 / (R^2 - b^2) $
    です。$r'^2 + r^2$ について解き、$r^2$ を右辺に移して通分します。
    $ r'^2 = (r^4 (R^2 - b^2)) / (b^2 (R^2 - r^2)) - r^2 = r^2 dot (r^2 (R^2 - b^2) - b^2 (R^2 - r^2)) / (b^2 (R^2 - r^2)) $
    分子では $-r^2 b^2$ と $+b^2 r^2$ が打ち消し合い、$R^2 (r^2 - b^2)$ が残ります。
    $ ((dif r) / (dif phi))^2 = (R^2 r^2 (r^2 - b^2)) / (b^2 (R^2 - r^2)) $

    右辺が0以上なので、$r$ は $b$ から $R$ までの範囲にあり、$r = b$ がいちばん深いところであることと合っています。なお、$r = b$ のままの円も第一積分を一定にしますが、地表の2点を結ばないので、ここでは考えません。

    #kotae[時間は $t[r] = sqrt(R \/ g) integral sqrt((r'^2 + r^2) \/ (R^2 - r^2)) dif phi$（$r' = upright(d) r \/ upright(d) phi$）。\ 停留させる形では $(dif r \/ upright(d) phi)^2 = R^2 r^2 (r^2 - b^2) \/ (b^2 (R^2 - r^2))$。]

    #strong[(2)]　(1) の式は $phi$ を $-phi$ にかえても変わらないので、トンネルは、いちばん深いところの左右で対称です。そこで、いちばん深いところ（$r = b$）から B（$r = R$）までの時間を求めて、2倍します。

    この区間では、$r$ が $b$ から $R$ まで増え続けます。①から $sqrt(r'^2 + r^2) = r^2 v_b \/ (b v)$ なので、時間の小さな部分は
    $ dif t = sqrt(r'^2 + r^2) / v dif phi = (r^2 v_b) / (b v^2) dif phi $
    です。変数を $r$ に取りかえます。$r' > 0$ なので、(1) の式の平方根から
    $ dif phi = (dif r) / r' = (b sqrt(R^2 - r^2)) / (R r sqrt(r^2 - b^2)) dif r $
    です。これと $v^2 = g (R^2 - r^2) \/ R$ を入れて、約分します。
    $ dif t = (r^2 v_b) / b dot R / (g (R^2 - r^2)) dot (b sqrt(R^2 - r^2)) / (R r sqrt(r^2 - b^2)) dif r = v_b / g dot (r dif r) / sqrt((R^2 - r^2)(r^2 - b^2)) $

    根号の中も分子も、$r^2$ で書ける形です。そこで $r^2 = b^2 cos^2 alpha + R^2 sin^2 alpha$ とおきます。$r$ が $b$ から $R$ まで変わると、$alpha$ は0から $pi \/ 2$ まで変わります。このとき
    $ R^2 - r^2 = (R^2 - b^2) cos^2 alpha, quad r^2 - b^2 = (R^2 - b^2) sin^2 alpha $
    で、$r^2$ の式の両辺を微分して2で割ると、$r dif r = (R^2 - b^2) sin alpha cos alpha dif alpha$ です。したがって
    $ (r dif r) / sqrt((R^2 - r^2)(r^2 - b^2)) = ((R^2 - b^2) sin alpha cos alpha dif alpha) / ((R^2 - b^2) sin alpha cos alpha) = upright(d) alpha $
    となり、積分は $pi \/ 2$ です。もとの積分は両端で分母が0になりますが、端を少しずらしても値は $alpha$ の幅なので、ずらす量を0に近づけると $pi \/ 2$ になります。

    2倍すると、全体の時間は $2 times (v_b \/ g) times (pi \/ 2) = pi v_b \/ g$ です。$v_b$ をもとに戻します。
    $ t = pi / g sqrt((g (R^2 - b^2)) / R) = pi sqrt((R^2 - b^2) / (g R)) $

    #kotae[かかる時間は $pi sqrt((R^2 - b^2) \/ (g R))$。]

    #strong[(3)]　$D$ は、O から見た A と B の角の開きに $R$ をかけたものです。いちばん深いところから B までの角を $phi_upright(B)$ とすると、$D = 2 R phi_upright(B)$ です。$phi_upright(B)$ は、(2) の $dif phi$ の式を $r = b$ から $R$ まで積分したもので、与えられた積分がそのまま使えます。
    $ phi_upright(B) = b / R integral_b^R sqrt((R^2 - r^2) / (r^2 - b^2)) (dif r) / r = b / R dot pi / 2 (R / b - 1) = pi / 2 (1 - b / R) $

    したがって $D = pi (R - b)$ で、深さは $R - b = D \/ pi$ です。$R$ によらず、地表に沿った距離のおよそ3分の1だけもぐります。

    時間の式では、$R^2 - b^2 = (R - b)(R + b)$ と因数分解し、$R - b = D \/ pi$ と $R + b = 2 R - D \/ pi$ を入れます。
    $ t = pi sqrt(1 / (g R) dot D / pi (2 R - D / pi)) = sqrt((D (2 pi R - D)) / (g R)) $
    $pi$ を根号の中に入れて $pi^2$ とし、2つのかっこに $pi$ を1つずつ配りました。

    #strong[数値]を入れます。深さは $400 \/ 3.14 approx 127$~km です。$2 pi R approx 4.02 times 10^7$~m なので
    $ t^2 = (4.00 times 10^5 times 3.98 times 10^7) / (9.8 times 6.4 times 10^6) approx 25.4 times 10^4 space "s"^2, quad t approx 504 "s" $
    で、約 8.4 分です。

    まっすぐなトンネルの時間は $2.54 times 10^3$~s、約 42 分なので、いちばん早いトンネルは、その約 $1 \/ 5$ の時間で着きます。まっすぐなトンネルのいちばん深いところは、弦のまん中です。O からの距離が $R cos (D \/ (2 R))$ なので、$cos x approx 1 - x^2 \/ 2$ から、深さは次のとおりです。
    $ R - R cos D / (2 R) approx D^2 / (8 R) = (4.00 times 10^5)^2 / (8 times 6.4 times 10^6) approx 3.1 times 10^3 "m" $

    #zu([2], fig2, [$D = 400$~km のときの2つのトンネル（縦と横は同じ縮尺）。青はいちばん早いトンネル、橙の破線はまっすぐなトンネル。上の灰色の線が地表。])

    #strong[早く着く理由]は、速さが深さで決まるからです。まっすぐなトンネルは 3.1 km しかもぐらないので、いちばん速いまん中でも、$sqrt(2 times 9.8 times 3.1 times 10^3) approx 2.5 times 10^2$~m/s、つまり約 0.25 km/s です（この深さでは、重力の大きさを $m g$ のままとしました）。

    いちばん早いトンネルは、はじめに真下へ下り、すぐに大きな速さになります。いちばん深いところでは
    $ v_b = (g t) / pi approx (9.8 times 504) / 3.14 approx 1.6 times 10^3 "m/s" $
    で、約6倍の速さです。道は長くなりますが、その道のほとんどを、ずっと大きな速さで進むので、早く着きます。

    #kotae[深さは $R - b = D \/ pi$、時間は $sqrt(D (2 pi R - D) \/ (g R))$。\ $D = 400$~km では、深さ約 127 km、時間約 504 s（8.4 分）。まっすぐなら、深さ約 3.1 km、約 42 分。\ 深くもぐって早くから大きな速さになるので、道が長くても早い。]
  ]
  #verify(
    unit: [$D (2 pi R - D) \/ (g R)$ の単位は $"m"^2 \/ ("m/s"^2 dot "m") = "s"^2$ で、平方根は s です。(1) の右辺は $"m"^6\/"m"^4 = "m"^2$ で、左辺の $(dif r \/ upright(d) phi)^2$（角には単位がない）と同じです。],
    limit: [$D$ が $R$ よりずっと小さいと、地面は平らとみなせて、$t approx sqrt(2 pi D \/ g)$、深さは $D \/ pi$ です。これは、$2 pi a = D$ となる円（半径 $a$）が転がって描くサイクロイドの、端から端までの時間 $2 pi sqrt(a \/ g)$、深さ $2 a$ と同じです。$D -> pi R$（地球の反対側）では $b -> 0$ で、中心を通るまっすぐなトンネルになり、時間も $pi sqrt(R \/ g)$ に戻ります。],
    number: [①を使うと、$dif s = v dif t = sqrt(R^2 - b^2) \/ R times r dif r \/ sqrt(r^2 - b^2)$ と書けて、これを積分すると、トンネルの長さは $2 (R^2 - b^2) \/ R approx 504$~km です。平均の速さは約 1.0 km/s で、いちばん大きな速さ 1.6 km/s より小さく、もっともらしい値です。まっすぐなトンネルの平均は、$400 \/ 2540 approx 0.16$~km/s しかありません。],
  )
  #pitfall[
    #slip([長さを $sqrt(1 + r'^2) dif phi$ と書く], [これは、横軸が長さ $x$ のときの式です。角 $dif phi$ に対する横の動きは $r dif phi$ です。], [$r'$ は長さの単位をもつので、$1 + r'^2$ は、単位の違うものの足し算になっています。])
    #slip([重力の大きさをどこでも $m g$ とし、$v = sqrt(2 g (R - r))$ とする], [球の中では、中心に近づくほど重力が弱くなります。], [$D = 400$~km では、いちばん大きな速さが 1.57 km/s から 1.58 km/s になるだけで、気づけません。中心まで行く場合を考えると、$sqrt(2 g R) approx 11$~km/s と、正しい $sqrt(g R) approx 7.9$~km/s の約 1.4 倍になり、違いがはっきりします。])
    #slip([(3) で、$phi_upright(B)$ をそのまま A と B の角の開きとし、$D = R phi_upright(B)$ とする], [積分は、いちばん深いところから出口までの、半分の角です。], [深さが $2 D \/ pi approx 255$~km になります。反対側まで行く $D = pi R$ では深さが $2 R$ となり、中心を通りこしてしまうことで気づけます。])
  ]
  #further[
    この形は、周の長さが $D$ の円を、地表の内側ですべらずに転がしたとき、円周の1点が描く曲線です。平らな地面のサイクロイドを、丸い地面の内側に曲げたものになっています。では、はじめに速さをつけて物体を投げ入れたら、いちばん早い形は変わるでしょうか。答えは「変わる」です。はじめから速さがあるので、深くもぐって速さをかせぐ必要が小さくなり、いちばん早いトンネルは浅くなります。
  ]
]
