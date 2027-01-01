#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：V = 0（高さ 5.0 cm、10 m）と V = 80 m/s（8.33 cm、6.0 m）の形
#let fig-shape = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.1
  let sy = 0.27
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.7, 0), (3.8, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.85, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x - V t$（m）])
  content((0, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$（cm）])
  for k in (-30, -20, -10, 10, 20, 30) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (h, w, col, dash) in ((5.0, 10.0, c.sub, "dashed"), (25 / 3, 6.0, c.blue, "solid")) {
    for sg in (-1, 1) {
      curve(q => (sg * q * sx, h * calc.exp(-q / w) * sy), 0, 35, n: 80, stroke: (paint: col, thickness: 1.5pt, dash: dash))
    }
    circle((0, h * sy), radius: 0.055, fill: col, stroke: none)
    line((w * sx, 0), (w * sx, h / calc.e * sy), stroke: (paint: col, thickness: 0.7pt, dash: "dotted"))
    circle((w * sx, h / calc.e * sy), radius: 0.05, fill: white, stroke: 0.9pt + col)
  }
  content((-0.16, 25 / 3 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[8.3])
  content((-0.4, 5.0 * sy + 0.02), anchor: "east", lab(size: 8pt, fill: c.sub)[5.0])
  line((-0.38, 5.0 * sy), (-0.06, 5.0 * sy), stroke: 0.4pt + c.sub)
  content((0.75, 1.55), anchor: "west", lab(size: 8pt, fill: c.blue)[$V = 80$~m/s（$1 \/ ee$ まで 6.0 m）])
  content((1.55, 0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[$V = 0$（$1 \/ ee$ まで 10 m）])
})
// 図3：V = 125 m/s。前は 0、後ろに波長 47 m の波
#let fig-wake = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.045
  let sy = 0.05
  let k = 2 / 15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-6.4, 0), (1.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.95, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x - V t$])
  curve(q => (-q * sx, 13.33 * calc.sin(k * q) * sy), 0, 140, n: 240, stroke: 1.5pt + c.blue)
  line((0, 0), (1.6, 0), stroke: 1.5pt + c.blue)
  arr((0, -0.55), (0, -0.06), color: c.red, w: 1.3pt)
  content((0.1, -0.42), anchor: "west", lab(size: 8.5pt, fill: c.red)[$F_0$])
  arr((0.3, 0.45), (1.1, 0.45), color: c.orange, w: 1.1pt)
  content((0.7, 0.52), anchor: "south", lab(size: 8pt, fill: c.orange)[力 125 m/s])
  let lam = 47.12
  line((-0.25 * lam * sx, 0.85), (-1.25 * lam * sx, 0.85), stroke: 0.5pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.75 * lam * sx, 0.92), anchor: "south", lab(size: 8pt)[波長 47 m])
  arr((-4.9, -0.95), (-4.39, -0.95), color: c.blue, w: 1.1pt)
  content((-4.3, -0.95), anchor: "west", lab(size: 8pt, fill: c.blue)[波の集まり 80 m/s])
})

#solution([8], level: "hyojun", title: [弦の上を走る力：弦の速さで縮む形], aim: [ラグランジアン密度に外からの力を足して運動方程式を作り、力と一緒に進む形を解くこと。式が似ていても意味が違うところを、言葉で分けること。], fuda: "31-2, 31-8, 10-8", back: [第8節の場のオイラー-ラグランジュ方程式とばねの床の弦、第2節の動く点電荷のポテンシャル、第10巻第8節のデルタ関数])[
  #plan[
    デルタ関数の力は、力の点のほかでは0です。そこで、力の点の左右で別々に解き、力の点で「弦はつながる」「傾きは決まった分だけ跳ぶ」という2つの条件でつなぎます。

    (2) と (3) では、$X = x - V t$ だけの関数とおくと、偏微分方程式が、$X$ についての常微分方程式になります。
  ]
  #solve[
    #strong[(1)]　$partial cal(L) \/ partial u_t = rho u_t$、$partial cal(L) \/ partial u_x = -S u_x$、$partial cal(L) \/ partial u = -kappa u + F_0 delta(x - V t)$ です。これらを場のオイラー-ラグランジュ方程式に入れて移項すると、運動方程式になります。
    $ rho u_(t t) = S u_(x x) - kappa u + F_0 delta(x - V t) $

    $V = 0$ で時間によらない形では、$S u_(x x) - kappa u + F_0 delta(x) = 0$ です。$x != 0$ では $u_(x x) = mu^2 u$（$mu = sqrt(kappa \/ S)$）で、解は $ee^(mu x)$ と $ee^(-mu x)$ です。遠くで0になるほうを選び、$x = 0$ で弦がつながるようにすると、$u = u_0 ee^(-mu abs(x))$ です。

    $u_0$ は、力の点での傾きの跳びから決まります。方程式を、$x = 0$ をはさむごく短い区間で積分します。$kappa u$ の項は区間を縮めると0になるので
    $ S (u_x (+0) - u_x (-0)) + F_0 = 0 $
    です。傾きは、右側で $-mu u_0$、左側で $mu u_0$ なので、$-2 S mu u_0 + F_0 = 0$ です。$S mu = sqrt(S kappa)$ なので、弦の形は次のとおりです。
    $ u = F_0 / (2 sqrt(S kappa)) ee^(-mu abs(x)), quad mu = sqrt(kappa / S) $
    #kotae[$rho u_(t t) = S u_(x x) - kappa u + F_0 delta(x - V t)$。\ $V = 0$ では $u = F_0 \/ (2 sqrt(S kappa)) thin ee^(-mu abs(x))$、$mu = sqrt(kappa \/ S)$。]

    #strong[(2)]　$u = U(X)$、$X = x - V t$ では、$u_(x x) = U''$、$u_(t t) = V^2 U''$ です（$t$ で1回微分するごとに $-V$ がかかります）。運動方程式は
    $ (S - rho V^2) U'' - kappa U + F_0 delta(X) = 0 $
    です。$rho V^2 = S V^2 \/ v^2$ なので、$S - rho V^2 = S \/ Gamma^2$ です。$V = 0$ の式と比べると、$S$ が $S \/ Gamma^2$ に置きかわっただけです。(1) の答えでも、$S$ を $S \/ Gamma^2$ に置きかえれば
    $ U = Gamma F_0 / (2 sqrt(S kappa)) ee^(-Gamma mu abs(X)) $
    です。高さは $Gamma$ 倍、$1 \/ ee$ に下がるまでの距離 $1 \/ (Gamma mu)$ は $1 \/ Gamma$ 倍です。

    数を入れます。$sqrt(S kappa) = 1.0 times 10^3$~N/m、$1 \/ mu = sqrt(S \/ kappa) = 10$~m、$v = 1.0 times 10^2$~m/s です。
    - $V = 0$：高さは $100 \/ (2 times 1.0 times 10^3) = 0.050$~m で 5.0 cm、距離は 10 m です。
    - $V = 80$~m/s：$Gamma = 1 \/ sqrt(1 - 0.80^2) = 5 \/ 3$ なので、高さは約 8.3 cm、距離は 6.0 m です。
    #zu([2], fig-shape, [弦の形。灰色の破線が止まった力、青が 80 m/s で走る力。走ると、高さが $5 \/ 3$ 倍、幅が $3 \/ 5$ 倍になる。])
    #kotae[$u = Gamma F_0 \/ (2 sqrt(S kappa)) thin ee^(-Gamma mu abs(x - V t))$。\ $V = 0$ で 5.0 cm と 10 m、80 m/s で 8.3 cm と 6.0 m。図2。]

    #strong[(3)]　$V > v$ では $S - rho V^2 = -rho (V^2 - v^2)$ が負です。力の点のほかでは
    $ U'' = -k^2 U, quad k = sqrt(kappa / (rho (V^2 - v^2))) $
    となり、解は $sin k X$ と $cos k X$ です。指数関数のように小さくなる解はありません。数を入れます。$V^2 - v^2 = 125^2 - 100^2 = 75^2$（m²/s²）で、$kappa \/ rho = 100 space "s"^(-2)$ です。
    $ k = sqrt(100 / 75^2) space "m"^(-1) = 10 / 75 space "m"^(-1) approx 0.13 space "m"^(-1), quad (2 pi) / k approx 47 "m" $

    波が前と後ろのどちらに残るかは、波の集まりの進む速さ、つまり群速度で決まります。$omega^2 = v^2 k^2 + kappa \/ rho$ の両辺を $k$ で微分すると、$2 omega thin upright(d) omega \/ upright(d) k = 2 v^2 k$ です。波の山は力と一緒に進むので、位相速度は $omega \/ k = V$ です。したがって
    $ (dif omega) / (dif k) = v^2 / (omega \/ k) = v^2 / V = 100^2 / 125 "m/s" = 80 "m/s" $
    です。力は 125 m/s で走るので、作られた波の集まりは追いつけず、後ろに残ります。力の前では、弦は動きません（図3）。
    #zu([3], fig-wake, [$V = 125$~m/s のとき、力の後ろに残る波。山と谷は、力と同じ 125 m/s で進むが、波の集まりは 80 m/s でしか進まない。波の振幅は、力の点での傾きの跳びから約 13 cm。])
    #kotae[波数は約 0.13 /m、波長は約 47 m。群速度 80 m/s が力の速さより小さいので、力の後ろに残る。]

    #strong[(4)]　似ているのは、止まったときの形に、同じ2つの変化が起きるところです。
    - 進む向きの距離が $x$ から $Gamma (x - V t)$（電荷では $gamma (x - V t)$）に置きかわり、前後が縮みます。
    - 全体が $Gamma$ 倍（電荷では $gamma$ 倍）になります。
    ばねの床に乗った弦の方程式も、ポテンシャルの波動方程式も、「波の速さを使ったローレンツ変換」の形の置きかえで、形が変わりません。だから、同じ形のつぶれ方になります。

    違いは、縮みを決める速さと、見る人を変えたときの結果にあります。弦で縮みを決めるのは $v = 100$~m/s です。$v$ は「弦が止まって見える系」で測った速さで、弦に対して動く人が測れば、別の値になります。光の速さ $c$ のように、だれが測っても同じ値ではありません。

    力と一緒に 80 m/s で走る人から見ても、弦の形は、高さ 8.3 cm、距離 6.0 m のままです。止まったときの形には戻りません。電荷では、一緒に動く系へ移ると、もとの丸いポテンシャルに戻りました。また、縮むのは弦のずれの形だけで、そばの物差しや時計には、何も起きません。
    #kotae[似ているのは、前後が縮み、全体が大きくなること（どちらも波動方程式の形を保つ置きかえ）。\ 弦の $v$ は弦に対する速さで、だれが測っても同じではない。力と一緒に走っても形は元に戻らない。]
  ]
  #verify(
    unit: [$sqrt(S kappa)$ は $sqrt("N" dot "N/m"^2)$ = N/m なので、$F_0 \/ sqrt(S kappa)$ は m です。$1 \/ mu = sqrt(S \/ kappa)$ も m です。],
    limit: [$V -> 0$ で $Gamma -> 1$ となり、(2) は (1) に戻ります。$V$ が $v$ に近づくと、$Gamma$ が限りなく大きくなり、弦は高く、鋭くとがります。(3) から $v$ に近づけると、波長 $2 pi \/ k$ が0に近づきます。],
    number: [床のばねが弦を押し返す力の合計は、力 $F_0$ とつり合うはずです。$kappa$ に、形の面積（高さ×距離の2倍）をかけると、$V = 0$ では $100 times 0.050 times 2 times 10 = 100$~N、80 m/s では $100 times 0.0833 times 2 times 6.0 approx 100$~N で、どちらも $F_0$ です。],
  )
  #pitfall[
    #slip([(2) で、傾きの跳びを (1) と同じ $F_0 \/ S$ のままにする], [$X$ の方程式では、$U''$ の係数が $S \/ Gamma^2$ に変わっています。跳びは $Gamma^2 F_0 \/ S$ です。], [高さが 5.0 cm の $1 \/ Gamma$ 倍の 3.0 cm に下がります。ばねが押し返す力の合計は $100 times 0.030 times 2 times 6.0 = 36$~N で、100 N の $F_0$ とつり合いません。])
    #slip([(3) で、波の山が力と同じ速さで進むから、波は前にも後ろにも広がると考える], [山の速さ（位相速度）と、波の集まりが進む速さ（群速度）は違います。波がどこまで届くかを決めるのは、群速度です。], [力が走り始めたときを考えます。$t$ 秒後に、力は $125 t$、波の集まりは $80 t$ のところにいるので、前には届いていません。])
    #slip([(4) で、弦が縮んだのは相対論の効果だと考える], [80 m/s での $gamma$ と1の差は、$V^2 \/ (2 c^2) approx 4 times 10^(-14)$ しかありません。], [(2) の $Gamma = 5 \/ 3$ と、大きさがまったく違います。])
  ]
  #further[
    波より速く走ると、波が後ろに取り残されます。音の速さをこえて飛ぶ飛行機が、後ろに強い音の波を残すのと、似たしくみです。電線を張る力を強くすると $v$ が大きくなるので、電車はその分だけ、波を立てずに速く走れます。
  ]
]
