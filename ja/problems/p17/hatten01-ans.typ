#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 球面（半径 R）の中の点 P（中心から r = 0.5R）と、P から等しい距離 ℓ にある細い円輪（中心から見た角 125°）。右 ε = 0.1 のときの φ(r)/φ(0) − 1（近似なし）と、1次の近似 0.307ε
#let fig1a = cetz.canvas(length: 1.55cm, {
  import cetz.draw: *
  let tp = 125deg
  let rr = 0.5
  line((0, -1.2), (0, 1.35), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  circle((0, 0), radius: 1, stroke: (paint: c.red, thickness: 1pt))
  let (rx, rz) = (calc.sin(tp), calc.cos(tp))
  circle((0, rz), radius: (rx, 0.1), stroke: (paint: c.red, thickness: 1.8pt))
  line((0, 0), (rx, rz), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, rr), (rx, rz), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  arc((0, 0), start: 90deg - tp, stop: 90deg, radius: 0.1, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.19, 0.03), anchor: "center", lab(size: 8pt)[$theta'$])
  content((0.27, -0.36), anchor: "center", lab[$R$])
  content((0.42, 0.02), anchor: "south-west", lab(fill: c.blue)[$ell$])
  content((-0.07, 0.25), anchor: "east", lab[$r$])
  circle((0, rr), radius: 0.035, fill: c.ink, stroke: none)
  content((-0.07, rr + 0.03), anchor: "south-east", lab[P])
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  content((-0.07, -0.02), anchor: "east", lab[O])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.0
  let sy = 60
  let e = 0.1
  let f(x) = if x < 0.02 { 0 } else { (calc.pow(1 + x, 1 - e) - calc.pow(1 - x, 1 - e)) / (2 * x * (1 - e)) - 1 }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 0.042 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r \/ R$])
  content((0, 0.042 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi(r) \/ phi(0) - 1$])
  for (k, tx) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((0.01, [$0.01$]), (0.02, [$0.02$]), (0.03, [$0.03$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((sx, 0), (sx, 0.0367 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(x => (x * sx, f(x) * sy), 0, 1, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  circle((sx, 0.0367 * sy), radius: 0.05, fill: c.blue, stroke: none)
  content((sx - 0.12, 0.0367 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$0.037$])
})

#solution([1], level: "hatten", title: [もし「2乗」から少しずれていたら], aim: [力の法則を決めないまま足し算を進め、「球面の中はどこでも同じ」という条件から法則のほうを決めること。小さなずれは1次の近似で追い、測った値からずれの上限を出すこと。], fuda: "17-5, 17-7, 17-8, 2-1", back: [第8節の球殻のポテンシャルの積分（円輪に分け、変数を距離に変える）、第7節のポテンシャルとエネルギー、第5節の球殻の中の電場、第2巻第1節の1次の近似])[
  #plan[
    ポテンシャルは数なので、力の法則がわからなくても、円輪に分けて足せます。積分の変数を、円輪までの距離 $ell$ に変えると、$r$ は積分の範囲の両端 $R - r$ と $R + r$ にだけ残ります。

    「$r$ を変えても一定」を式にするには、$r$ で微分します。積分の端が $r$ で動くので、微分すると積分が消え、$u$ だけの条件が残ります。(2)(3) は、同じ積分に、べきの $u$ を入れて計算します。
  ]
  #solve[
    #strong[(1)]　調べる点 P が $z$ 軸の上にくるように座標をとります。球面を、中心 O から見て $z$ 軸からの角が $theta'$ と $theta' + dif theta'$ のあいだにある細い円輪に分けます（図1の左）。円輪の上の点は、どれも P から同じ距離 $ell$ にあります。

    円輪の面積は $2 pi R sin theta' times R dif theta'$ で、球面全体の面積は $4 pi R^2$ です。電荷は一様なので、円輪の電荷は、$Q$ に面積の比をかけた $(Q \/ 2) sin theta' dif theta'$ です。ポテンシャルは数として足せるので、P のポテンシャルは次の積分になります。
    $ phi(r) = Q / 2 integral_0^pi u(ell) sin theta' dif theta' $

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [球面の中の点 P と円輪], [中のポテンシャル（$epsilon = 0.1$）],
      )
    }, [左：球面（赤）を細い円輪に分ける。円輪のどの点も、P から同じ距離 $ell$ にある。右：$epsilon = 0.1$ としたとき、(2) のポテンシャルが中心の値より大きい割合。外側ほど高く、球面のすぐ内側で約 0.037（近似なしの値）。])

    角 $theta'$ のかわりに、距離 $ell$ を積分の変数にします。余弦定理 $ell^2 = R^2 + r^2 - 2 R r cos theta'$ の両辺を微分すると、$2 ell dif ell = 2 R r sin theta' dif theta'$ なので
    $ sin theta' dif theta' = (ell dif ell) / (R r) $
    です。P は球面の中にあるので、$theta' = 0$ で $ell = R - r$、$theta' = pi$ で $ell = R + r$ です。したがって
    $ phi(r) = Q / (2 R r) integral_(R - r)^(R + r) ell u(ell) dif ell $
    です。これが、$u$ の積分で表したポテンシャルです。

    次に、これが $r$ によらず一定の値 $phi_0$ になる条件を調べます。$w(ell) = ell u(ell)$ とおき、両辺に $2 R r \/ Q$ をかけると
    $ integral_(R - r)^(R + r) w(ell) dif ell = (2 R phi_0) / Q r $
    です。$r$ が増えると、左辺の積分の範囲は、上の端が外へ、下の端が内へ動いて、両側へ広がります。両辺を $r$ で微分すると
    $ w(R + r) + w(R - r) = (2 R phi_0) / Q $
    です。下の端 $R - r$ を $r$ で微分すると $-1$ で、下の端から出る項にはもともとマイナスがつくので、2つ目の項の符号は正になります。

    右辺は $r$ によらない数です。そこで、もう2回 $r$ で微分すると
    $ w''(R + r) + w''(R - r) = 0 $
    です。$r -> 0$ とすると $2 w''(R) = 0$、つまり $w''(R) = 0$ です。

    中のポテンシャルが一定になるのは、球面の半径 $R$ がいくらのときでも、という条件でした。だから $w''(ell) = 0$ は、すべての $ell > 0$ で成り立ちます。2回微分して0になる関数は1次式なので、$A$、$B$ を定数として $w(ell) = A ell + B$、つまり
    $ u(ell) = A + B / ell $
    でなければなりません。

    逆に、この $u$ なら本当に一定になることも確かめます。
    $ phi(r) = Q / (2 R r) integral_(R - r)^(R + r) (A ell + B) dif ell = Q / (2 R r) (2 A R r + 2 B r) = Q (A + B / R) $
    $A ell$ の積分は、$(R + r)^2 - (R - r)^2 = 4 R r$ を使いました。$r$ が消えて、確かに一定です。

    2つの点電荷のあいだの力は、ポテンシャルエネルギーを距離で微分して符号を変えたものです。
    $ -(dif) / (dif ell) (q q' (A + B / ell)) = (q q' B) / ell^2 $
    定数 $A$ は力に残りません。どんな大きさの球面でも中のポテンシャルが一定になるのは、力が距離の2乗に反比例するとき（$B = 0$ なら、力がまったくないとき）だけです。

    #kotae[$phi(r) = (Q \/ (2 R r)) integral_(R - r)^(R + r) ell u(ell) dif ell$。\
    一定になるのは $u(ell) = A + B \/ ell$（$A$、$B$ は定数）のときだけで、力は距離の2乗に反比例する。]

    #strong[(2)]　(1) の積分に $u = K \/ ell^(1 + epsilon)$ を入れます。$ell u(ell) = K ell^(-epsilon)$ なので
    $ phi(r) = (Q K) / (2 R r) integral_(R - r)^(R + r) ell^(-epsilon) dif ell = (Q K) / (2 R r) dot ((R + r)^(1 - epsilon) - (R - r)^(1 - epsilon)) / (1 - epsilon) $
    です。球面のすぐ内側の値は、$r -> R$ とした値です。$1 - epsilon > 0$ なので $(R - r)^(1 - epsilon) -> 0$ となり、次の値が残ります。
    $ phi(R) = (Q K) / (2 R^2) dot (2 R)^(1 - epsilon) / (1 - epsilon) = (Q K) / R^(1 + epsilon) dot 2^(-epsilon) / (1 - epsilon) $

    中心からは、球面のどの部分も同じ距離 $R$ にあるので、足し算をするまでもなく
    $ phi(0) = Q u(R) = (Q K) / R^(1 + epsilon) $
    です。2つの比をとると、$Q$、$K$、$R$ がすべて消えます。
    $ phi(R) / phi(0) = 2^(-epsilon) / (1 - epsilon) $

    $epsilon$ の1次まで近似します。$2^(-epsilon) = ee^(-epsilon ln 2) approx 1 - epsilon ln 2$、$1 \/ (1 - epsilon) approx 1 + epsilon$ です。2つをかけ、$epsilon^2$ の項を落とすと
    $ phi(R) / phi(0) approx (1 - epsilon ln 2)(1 + epsilon) approx 1 + (1 - ln 2) epsilon $
    です。$1 - ln 2 = 0.307$ なので、すぐ内側は中心より、割合で約 $0.31 epsilon$ だけ大きくなります。

    押される向きを調べます。中心の近くだけでなく、途中のどこでも $phi$ が外側ほど高いかを見るために、$x = r \/ R$ とおいて、$phi(r) \/ phi(0)$ を $x$ のべきで展開します。$(1 + x)^(1 - epsilon) - (1 - x)^(1 - epsilon)$ では $x$ の偶数乗の項が消え、奇数乗の項が2倍で残るので
    $ phi(r) / phi(0) = ((1 + x)^(1 - epsilon) - (1 - x)^(1 - epsilon)) / (2 (1 - epsilon) x) = 1 + (epsilon (1 + epsilon)) / 6 x^2 + (epsilon (1 + epsilon) (2 + epsilon) (3 + epsilon)) / 120 x^4 + dots $
    です。$epsilon > 0$ なら、$x^2$ から先の係数はどれも正です（係数は、$-epsilon$、$-1 - epsilon$、$-2 - epsilon$、$dots$ という負の数を、偶数個かけたものになるからです）。

    したがって、$phi$ は中心でいちばん低く、外側ほど高くなります（図1の右）。正の電荷は、$phi$ の低いほうへ押されるので、中心へ向かって押されます。

    言葉でも確かめます。P を頂点とする細い円錐を、反対向きの2つに開くと、それぞれが球面から小さな面を切りとります。面積は距離の2乗に比例するので、力が2乗に反比例すれば、両側の力はちょうど打ち消し合います。$epsilon > 0$ では、力は $1 \/ ell^(2 + epsilon)$ に比例し、2乗より速く弱まります。すると近い側の面が勝ち、近い壁から遠ざかる向き、つまり中心へ押されます。

    #kotae[すぐ内側は中心より、割合で $(1 - ln 2) epsilon approx 0.31 epsilon$ だけ大きい。$epsilon > 0$ なら、正の電荷は中心へ押される。]

    #strong[(3)]　(2) から、差の大きさは $0.307 abs(epsilon) times 3.0 times 10^3$~V です。これが $1.0 times 10^(-6)$~V より小さいので
    $ abs(epsilon) < (1.0 times 10^(-6)) / (0.307 times 3.0 times 10^3) = 1.09 times 10^(-9) $
    です。力のべき $2 + epsilon$ は、$2$ から $1.1 times 10^(-9)$ より大きくはずれていない、と言えます。

    力を直接測るやり方と比べます。力は $1 \/ ell^(2 + epsilon)$ に比例するので、距離を2倍にすると、力の大きさは、もとの
    $ 1 / 2^(2 + epsilon) = 2^(-epsilon) / 4 approx 1 / 4 (1 - 0.693 epsilon) $
    倍になります。$abs(epsilon)$ が $10^(-9)$ くらいのずれを見つけるには、2つの力の比と、2つの距離の比を、どちらも9桁以上の正確さで測らなければなりません。大きな量どうしのわずかな違いを探すので、とても難しい測定です。

    球面の中を測るやり方では、2乗に反比例するなら、差がちょうど0になります。0でない差があるかどうかだけを調べればよく、差そのものを9桁の正確さで測る必要はありません。10% くらいの粗い測り方でも、$1.0 times 10^(-6)$~V が見分けられれば足ります。しかも、球面のポテンシャルを高くするほど、同じ $epsilon$ でも差は大きくなり、見つけやすくなります。

    #kotae[$abs(epsilon)$ は $1.1 times 10^(-9)$ より小さい。2乗に反比例すればちょうど0になる量を測るので、力の比を9桁の正確さで測らずに済む。]
  ]
  #verify(
    unit: [(1) で $w = ell u$ とすると、$integral w dif ell$ は $u$ の単位に $"m"^2$ をかけたものです。$2 R r$ で割ると $u$ の単位に戻り、$Q$ をかけてポテンシャルになります。(2) の比 $2^(-epsilon) \/ (1 - epsilon)$ には、単位がありません。],
    limit: [$epsilon -> 0$ では、比は1になり、中のポテンシャルは一定に戻ります。$epsilon -> 1$ では比が限りなく大きくなります。力が $1 \/ ell^3$ に比例する世界では、球面のすぐそばのポテンシャルが限りなく大きくなるからです。],
    number: [$epsilon = 0.1$ のとき、近似なしの比は $2^(-0.1) \/ 0.9 = 1.0367$、1次の近似は $1 + 0.0307$ です。$epsilon = 0.01$ では $1.00312$ と $1.00307$ で、$epsilon$ が小さいほど、近似がよく合います。],
  )
  #pitfall[
    #slip([(1) で、「一定になるのは $u = B \/ ell$ のときだけ」とする], [$ell u$ が1次式なので、定数 $A$ が残ります。$A$ は力には現れませんが、ポテンシャルには $Q A$ が加わります。], [$u = A$（どこでも同じ値）を元の積分に入れると、$phi = Q A$ で、確かに一定になります。「すべて求めなさい」に答えたかを、こうして確かめます。])
    #slip([(2) で、$2^(-epsilon)$ を1とみなして、割合を $epsilon$ とする], [$2^(-epsilon)$ も、1から $epsilon$ の1次だけずれます。片方のずれだけを残すことはできません。], [$abs(epsilon)$ の上限が $3.4 times 10^(-10)$ になり、約3分の1にきびしく出ます。$epsilon = 0.1$ を入れると、近似なしの比 $1.037$ に対して $1.1$ となり、合わないことで気づけます。])
    #slip([(2) で、力が速く弱まるなら「遠い壁の力が弱いので、近い壁に引かれる」と考える], [正の電荷どうしなので、近い壁は電荷を引くのではなく、押し返します。], [$phi$ の外側ほど高い形と、押される向きが食いちがうことで気づけます。])
  ]
  #further[
    実際の測定では、金属でできた球殻がよく使われます。金属の中では電荷が自由に動けるので、球殻に与えた電荷は、ひとりでに一様に広がります（第18巻第1節「導体」）。電荷が止まれば、金属の中のポテンシャルは、力がどんな法則でも一定です。2乗からのずれが現れるのは、球殻に囲まれた空洞のほうです。
    また、(1) で「半径がいくらでも」を外して1つの $R$ だけで考えると、ほかの $u$ も見つかります。$ell u$ に $(ell - R)^3$ を足しても、$ell = R$ の両側で打ち消し合い、その球面の中では一定のままです。
  ]
]
