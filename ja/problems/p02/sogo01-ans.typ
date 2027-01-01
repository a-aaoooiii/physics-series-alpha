#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：z(t) = θ₀ e^((−1/τ + iω)t) の道。見やすいように、1往復で 0.8 倍に縮む場合（問題の振り子は 0.9977 倍）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let kk = -calc.ln(0.8) / (2 * calc.pi)
  let f(a) = (R * calc.exp(-kk * a) * calc.cos(a * 1rad), R * calc.exp(-kk * a) * calc.sin(a * 1rad))
  line((-R - 0.2, 0), (R + 0.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R + 0.05), (0, R + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.81, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, R + 0.26), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  curve(f, 0, 6 * calc.pi, n: 420, stroke: (paint: c.blue, thickness: 1.2pt))
  circle(f(0), radius: 0.06, fill: c.blue, stroke: none)
  content((R + 0.06, -0.1), anchor: "north", lab(size: 8pt)[$theta_0$])
  // 途中の点と、実軸への影
  let a = 1.2
  let p = f(a)
  line((0, 0), p, stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line(p, (p.at(0), 0), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  circle((p.at(0), 0), radius: 0.06, fill: c.orange, stroke: none)
  content((p.at(0) + 0.08, p.at(1) + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$z(t)$])
  content((p.at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$theta(t)$])
})

#let hd(body) = text(size: 8.5pt, weight: "bold", body)

#solution([1], level: "sogo", title: [振り子時計は、1日に何秒ずれるか], aim: [1つの装置に生じるいくつもの小さな影響を、1次の近似、テイラー展開と積分、等比級数、複素指数関数で1つずつ数にし、大きさの順と、何次で現れるかで比べること。], fuda: "2", back: [第1節の相対的な変化、第4節の $cos$ の展開、第3節の「時刻を位置の関数と見る」積分、第5節の等比級数、第2節の「同じ割合で減る量」、第7節の複素指数関数の微分、第8節の小角近似])[
  #plan[
    どの原因も、1往復の時間がどれだけの割合 $Delta T \/ T_0$ で長くなるかに直せば、同じものさしで比べられます。1日の遅れは、この割合に 86400 s をかけるだけです。

    (1) は、$T_0 = 2 pi sqrt(ell \/ g)$ の1次の近似です。(2)(3) は、小角近似で捨てていた次の項を拾い、かかる時間を角の積分で求めます。(4)(5) は、減っていく振れ角を等比数列として足し上げます。(6) は、実部をとる前の $z$ で計算します。(7) で全部を並べ、時計の作り方の意味を読みます。
  ]
  #solve[
    #strong[(1)]　揺れがとても小さいとき、$T_0 = 2 pi sqrt(ell \/ g)$ なので、$T_0$ は $ell^(1 \/ 2)$ と $g^(-1 \/ 2)$ に比例します。$y = C x^r$ の相対的な変化は $Delta y \/ y approx r Delta x \/ x$ です。変わる量は1つずつなので、それぞれの割合をそのまま使えます。

    (a) $r = 1 \/ 2$、$Delta ell \/ ell = 1.2 times 10^(-4)$ なので
    $ (Delta T) / T_0 approx 1 / 2 times 1.2 times 10^(-4) = 6.0 times 10^(-5), quad 86400 times 6.0 times 10^(-5) approx 5.2 "s" $
    で、1日に 5.2 s 遅れます。

    (b) 地球の中心からの距離は、$R = 6.4 times 10^6$~m から $R + h$ に変わります。$g$ は距離の $-2$ 乗に比例するので、$Delta g \/ g approx -2 h \/ R$ です。$T_0$ は $g$ の $-1 \/ 2$ 乗に比例するので
    $ (Delta T) / T_0 approx - 1 / 2 times (-(2 h) / R) = h / R = 1000 / (6.4 times 10^6) approx 1.56 times 10^(-4) $
    です。1日の遅れは $86400 times 1000 \/ (6.4 times 10^6) = 13.5$~s です。

    #kotae[(a) 5.2 s。(b) 13.5 s。]

    #strong[(2)]　$(theta')^2 \/ 2 - omega_0^2 cos theta$ を時刻で微分します。合成関数の微分から
    $ (dif) / (dif t) ((theta')^2 / 2 - omega_0^2 cos theta) = theta' theta'' + omega_0^2 sin theta dot theta' = theta' (theta'' + omega_0^2 sin theta) = 0 $
    です。最後に、振り子の式 $theta'' = -omega_0^2 sin theta$ を使いました。導関数がいつも0なので、この量は時刻によりません（力学的エネルギーを、おもりの質量と $ell^2$ で割ったものです）。

    揺れの端では $theta = theta_0$、$theta' = 0$ なので、この量の値は $-omega_0^2 cos theta_0$ です。したがって
    $ (theta')^2 = 2 omega_0^2 (cos theta - cos theta_0) $
    です。$cos x approx 1 - x^2 \/ 2 + x^4 \/ 24$ を両方に使い、差をとると、1が消えます。
    $ cos theta - cos theta_0 approx (theta_0^2 - theta^2) / 2 - (theta_0^4 - theta^4) / 24 $
    $theta_0^4 - theta^4 = (theta_0^2 - theta^2)(theta_0^2 + theta^2)$ なので、$(theta_0^2 - theta^2) \/ 2$ をくくり出せます。
    $ cos theta - cos theta_0 approx (theta_0^2 - theta^2) / 2 (1 - (theta_0^2 + theta^2) / 12) $
    これを $2 omega_0^2$ 倍すると、示したい式になります。

    #kotae[$(theta')^2 \/ 2 - omega_0^2 cos theta$ の時刻での微分は0。端での値と比べて $(theta')^2 = 2 omega_0^2 (cos theta - cos theta_0)$ とし、4次まで展開すると、与えられた式になる。]

    #strong[(3)]　$theta$ が0から $theta_0$ まで増える時間は、1往復の4分の1です。$theta'$ は $theta^2$ だけで決まるので、残りの3つの区間にも同じ時間がかかるからです。時刻を $theta$ の関数と見ると、$dif t \/ upright(d) theta = 1 \/ theta'$ なので
    $ T / 4 = integral_0^(theta_0) (dif theta) / theta' approx 1 / omega_0 integral_0^(theta_0) 1 / sqrt(theta_0^2 - theta^2) (1 - (theta_0^2 + theta^2) / 12)^(-1 \/ 2) dif theta $
    です。かっこの中は1に近いので、$(1 + x)^(-1 \/ 2) approx 1 - x \/ 2$ を使って
    $ (1 - (theta_0^2 + theta^2) / 12)^(-1 \/ 2) approx 1 + (theta_0^2 + theta^2) / 24 $
    とします。

    $theta = theta_0 sin phi$ と置換すると、$dif theta = theta_0 cos phi dif phi$、$sqrt(theta_0^2 - theta^2) = theta_0 cos phi$ で、約分できます。被積分関数は上の端 $theta = theta_0$ で限りなく大きくなりますが、端の少し手前まで積分してから端に近づけると、$phi$ は $pi \/ 2$ に近づき、積分は有限の値に近づきます。
    $ T / 4 approx 1 / omega_0 integral_0^(pi \/ 2) (1 + theta_0^2 / 24 (1 + sin^2 phi)) dif phi $
    $sin^2 phi = (1 - cos 2 phi) \/ 2$ の、0から $pi \/ 2$ までの積分は $pi \/ 4$ です。だから
    $ T / 4 approx 1 / omega_0 (pi / 2 + theta_0^2 / 24 (pi / 2 + pi / 4)) = pi / (2 omega_0) (1 + theta_0^2 / 24 times 3 / 2) = pi / (2 omega_0) (1 + theta_0^2 / 16) $
    です。4倍し、$T_0 = 2 pi \/ omega_0$ を使うと、$T approx T_0 (1 + theta_0^2 \/ 16)$ になります。

    $theta_0 = 0.10$ なら、長くなる割合は $theta_0^2 \/ 16 = 6.25 times 10^(-4)$ です。86400 s にかけると、1日の遅れは 54 s になります。

    1次の項が現れないのは、左右が対称だからです。右の端から始めた揺れと、左の端から始めた揺れでは、1往復の時間は同じです。もし $T$ の式に $theta_0$ の1次の項があれば、$theta_0$ を $-theta_0$ にかえたとき、その項の符号が変わって、$T$ も変わってしまいます。だから、偶数次の項しか残れません。

    #kotae[$T approx T_0 (1 + theta_0^2 \/ 16)$。$theta_0 = 0.10$ で、1日に 54 s 遅れる。$theta_0$ と $-theta_0$ は同じ揺れなので、奇数次の項はない。]

    #strong[(4)]　300 往復で半分になるので $beta^300 = 1 \/ 2$ です。両辺の自然対数をとると
    $ 300 ln beta = - ln 2 quad "より" quad ln beta = - 0.693 / 300 = -0.00231 $
    です。$ee^x approx 1 + x$ から $beta = ee^(-0.00231) approx 1 - 0.00231 = 0.99769$ です。

    #kotae[$beta = ee^(-(ln 2) \/ 300) approx 0.9977$。1往復で、およそ 0.23% 小さくなる。]

    #strong[(5)]　押すのをやめたあとの往復を、はじめから0、1、2、…と番号をつけます。$k$ 番目の往復のはじめの振れ角は $theta_0 beta^k$ です。(3) から、この往復は、$T_0$ より $T_0 (theta_0 beta^k)^2 \/ 16$ だけ長くかかります。同じ割合の減り方がいつまでも続くとすると、合計は、限りなく続く級数になります。
    $ sum_(k=0)^infinity (T_0 theta_0^2) / 16 beta^(2 k) = (T_0 theta_0^2) / 16 (1 + beta^2 + beta^4 + dots.c) = (T_0 theta_0^2) / (16 (1 - beta^2)) $
    公比 $beta^2$ は1より小さいので、等比級数は収束します。

    $beta^2 = ee^(-0.00462) approx 1 - 0.00462$ なので、分母の $1 - beta^2$ は、およそ 0.00462 です。数を入れると
    $ (2.0 times 0.10^2) / (16 times 0.00462) approx 0.27 "s" $
    です。押すのをやめてから止まるまでの遅れは、合わせても1秒に届きません。

    #kotae[公比 $beta^2$ の等比級数の和で、$T_0 theta_0^2 \/ (16 (1 - beta^2)) approx 0.27$~s。]

    #strong[(6)]　$lambda = -1 \/ tau + ii omega$ とおくと、$z = theta_0 ee^(lambda t)$ で、$z' = lambda z$、$z'' = lambda^2 z$ です。式の左辺に入れると
    $ z'' + 2 / tau z' + omega_0^2 z = (lambda^2 + 2 / tau lambda + omega_0^2) z $
    です。かっこの中を計算します。
    $ lambda^2 + 2 / tau lambda + omega_0^2 &= (1 / tau^2 - (2 ii omega) / tau - omega^2) + (- 2 / tau^2 + (2 ii omega) / tau) + omega_0^2 \
      &= omega_0^2 - omega^2 - 1 / tau^2 $
    $ii$ を含む項は打ち消し合って、実数だけが残りました。これが0になるように、正の数 $omega$ を定めます（$1 \/ tau < omega_0$ なので、平方根の中は正です）。
    $ omega^2 = omega_0^2 - 1 / tau^2 quad "より" quad omega = sqrt(omega_0^2 - 1 / tau^2) $

    このとき $z$ が式を満たします。式の係数 $2 \/ tau$ と $omega_0^2$ は実数なので、左辺の実部は、$theta = op("Re") z$ を入れた $theta'' + (2 \/ tau) theta' + omega_0^2 theta$ です。左辺全体が0なので、実部も0です。だから、$theta(t) = theta_0 ee^(-t \/ tau) cos omega t$ が式を満たします。

    $z(t)$ の絶対値は $theta_0 ee^(-t \/ tau)$、偏角は $omega t$ です。点は、1 s あたり角 $omega$ ずつ反時計回りに回りながら、1回りごとに同じ割合で原点に近づく、らせんをえがきます（図1）。振り子の角 $theta$ は、その実軸への影です。

    #zu([1], fig1, [$z(t)$ の道と、実軸への影 $theta(t)$。見やすいように、1往復で 0.8 倍に縮む場合を描いた。問題の振り子は 0.9977 倍なので、ほとんど円に見えるほど、ゆっくり縮む。])

    (4) の振り子では、1往復（およそ $T_0 = 2.0$~s）で絶対値が $ee^(-T_0 \/ tau) = beta = ee^(-0.00231)$ 倍になります。指数を比べて、$tau = 2.0 \/ 0.00231 approx 866$~s です。

    さまたげる力があると、1 s あたりに回る角が $omega_0$ から $omega$ に減ります。$1 \/ (omega_0 tau)$ は小さいので、$(1 + x)^(1 \/ 2) approx 1 + x \/ 2$ から
    $ omega = omega_0 (1 - 1 / (omega_0^2 tau^2))^(1 \/ 2) approx omega_0 (1 - 1 / (2 omega_0^2 tau^2)) $
    です。1往復の時間 $2 pi \/ omega$ は $omega$ に反比例するので、$omega$ が減るのと同じ割合だけ長くなります。$omega_0 = 2 pi \/ 2.0 = pi$ (1/s) と $pi^2 = 9.87$ を入れると
    $ (Delta T) / T_0 approx 1 / (2 omega_0^2 tau^2) = 1 / (2 times 9.87 times 866^2) approx 6.8 times 10^(-8) $
    です。1日の遅れは $86400 times 6.8 times 10^(-8) approx 0.006$~s しかありません。

    #kotae[$omega = sqrt(omega_0^2 - 1 \/ tau^2)$。道は、原点に巻きつくらせん（図1）。$tau approx 866$~s で、さまたげる力そのものによる遅れは1日に約 0.006 s。]

    #strong[(7)]　大きい順に並べます。

    #align(center, table(
      columns: 4, stroke: none, inset: (x: 7pt, y: 4.5pt), align: (left + horizon, center + horizon, right + horizon, left + horizon),
      table.hline(stroke: 0.7pt + c.sub),
      hd[原因], hd[$Delta T \/ T_0$], hd[1日の遅れ], hd[何次で現れるか],
      table.hline(stroke: 0.4pt + c.line),
      [振れ角 0.10], [$theta_0^2 \/ 16$], [54 s], [振れ角 $theta_0$ の2次],
      [高さ 1000 m], [$h \/ R$], [13.5 s], [高さの割合 $h \/ R$ の1次],
      [気温 $+10$~K], [$(1 \/ 2) Delta ell \/ ell$], [5.2 s], [のびの割合 $Delta ell \/ ell$ の1次],
      [さまたげる力], [$1 \/ (2 omega_0^2 tau^2)$], [0.006 s], [$1 \/ (omega_0 tau)$ の2次],
      table.hline(stroke: 0.7pt + c.sub),
    ))

    振れ角の 0.10 は、のびの割合 $1.2 times 10^(-4)$ にくらべて、けた違いに大きな量です。2次でしか現れないのに、いちばん大きな遅れになりました。逆に、さまたげる力の $1 \/ (omega_0 tau) approx 3.7 times 10^(-4)$ は、高さの割合より大きいのに、2次なので、遅れはごくわずかです。

    (3) の遅れを打ち消すには、$T_0$ を $6.25 times 10^(-4)$ の割合だけ短くします。長さの割合にすると2倍の $1.25 times 10^(-3)$ です。棒の長さは、$T_0 = 2 pi sqrt(ell \/ g)$ から
    $ ell = (g T_0^2) / (4 pi^2) = (9.8 times 2.0^2) / (4 times 9.87) approx 0.993 "m" $
    なので、短くする長さは $0.993 times 1.25 times 10^(-3) approx 1.2 times 10^(-3)$~m、つまり 1.2 mm です。

    振れ角が1%大きくなると、$Delta theta_0 = 0.0010$ です。$theta_0^2 \/ 16$ の増え方を1次の近似で求めると、$2 theta_0 Delta theta_0 \/ 16 = theta_0 Delta theta_0 \/ 8$ なので、割合と1日のずれは次のとおりです。
    $ (theta_0 Delta theta_0) / 8 = (0.10 times 0.0010) / 8 = 1.25 times 10^(-5), quad 86400 times 1.25 times 10^(-5) approx 1.1 "s" $

    つまり、振れ角がいつも同じなら、54 s という大きな遅れも、棒の長さで1回直せば消えます。直せないのは、振れ角がゆらいだときの変化です。その大きさは $theta_0 Delta theta_0 \/ 8$ で、$theta_0$ にも $Delta theta_0$ にも比例します。だから、振れ角を小さくすれば、同じゆらぎでもずれは小さくなり、押し方をそろえて振れ角を一定に保てば、ゆらぎそのものが小さくなります。振り子時計の振れ角が小さく、一定に保たれるのは、このためです。

    #kotae[大きい順に、振れ角（2次）、高さ（1次）、気温（1次）、さまたげる力（2次）。短くする長さは 1.2 mm、振れ角が1%大きくなると 1.1 s。ゆらぎのずれは $theta_0 Delta theta_0$ に比例するので、振れ角を小さく、一定に保つ。]
  ]
  #verify(
    unit: [$theta_0^2 \/ 16$、$h \/ R$、$1 \/ (omega_0^2 tau^2)$ は、どれも単位のない数です（$omega_0$ は 1/s、$tau$ は s）。だから、$T_0$ や1日の長さに、そのままかけられます。],
    limit: [$theta_0 -> 0$ で $T -> T_0$ に戻ります。$tau -> infinity$（さまたげる力がない）とすると $omega -> omega_0$、$beta -> 1$ になります。このとき (5) の合計は限りなく大きくなりますが、いつまでも止まらないので、そのとおりです。],
    number: [(5) を別の見方で確かめます。振れ角の2乗は、時刻 $t$ に $ee^(-2 t \/ tau)$ 倍になり、これを0から先へずっと積分すると $tau \/ 2 = 433$~s です。つまり、はじめの振れ角のまま 433 s 揺れたのと同じだけ遅れます。$433 times 6.25 times 10^(-4) approx 0.27$~s で、級数の和と合います。],
  )
  #pitfall[
    - (2) で $cos$ を2次までしか展開しない誤り：$(theta')^2 = omega_0^2 (theta_0^2 - theta^2)$ となって、$T = T_0$ のままです。振れ角による遅れが0になります。振れ角が大きいと $sin theta < theta$ で、もとへ戻すはたらきが弱くなり、時間は延びるはずだと考えると、次の項が要ると気づけます。
    - (3) で、角のずれの割合 $theta_0^2 \/ 6$（$sin theta approx theta$ のずれ）を、そのまま周期のずれだと思う誤り：$theta_0 = 0.10$ で1日 144 s となり、正しい 54 s の約 2.7 倍になります。$theta_0^2 \/ 6$ は揺れの端でだけのずれで、まん中ではずれがないことを思い出すと、大きすぎると気づけます。
    - (5) で、公比を $beta^2$ ではなく $beta$ とする誤り：合計が約 0.54 s と、2倍になります。1往復ごとの遅れは振れ角の2乗に比例するので、振れ角が半分になれば遅れは4分の1です。300 往復後の項が、はじめの何倍になっているかを調べると気づけます。
  ]
  #further[
    さまたげる力があるときの揺れは、第3巻第8節「減衰振動」で、力が強い場合も含めて調べます。1往復ごとに押して振れ角を保つしくみは、第3巻第9節「強制振動と共鳴」につながります。
  ]
]
