#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 板の断面と、z = 0 について対称な箱。右 g_z のグラフ（|z| < h で −z、外で ∓h。単位 4πGρ）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 0.85
  rect((-2.3, -h), (2.3, h), fill: c.gray-l, stroke: none)
  line((-2.3, h), (2.3, h), stroke: (paint: c.sub, thickness: 0.7pt))
  line((-2.3, -h), (2.3, -h), stroke: (paint: c.sub, thickness: 0.7pt))
  line((-2.45, 0), (2.45, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-1.95, -1.75), (-1.95, 1.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.95, 1.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((2.52, h), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  content((2.52, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$0$])
  content((2.52, -h), anchor: "west", lab(size: 8pt, fill: c.sub)[$-h$])
  // 箱
  rect((-0.6, -0.5), (0.6, 0.5), stroke: (paint: c.blue, thickness: 1.2pt))
  arr((0.0, 0.5), (0.0, 0.14), color: c.orange, w: 1.2pt)
  arr((0.0, -0.5), (0.0, -0.14), color: c.orange, w: 1.2pt)
  arr((0.38, 0.5), (0.38, 1.15), color: c.blue, w: 0.9pt)
  arr((0.38, -0.5), (0.38, -1.15), color: c.blue, w: 0.9pt)
  content((0.46, 1.15), anchor: "west", lab(size: 8pt, fill: c.blue)[$hat(bold(n))$])
  content((0.46, -1.15), anchor: "west", lab(size: 8pt, fill: c.blue)[$hat(bold(n))$])
  content((-0.08, 0.27), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(g)$])
  content((-0.08, -0.27), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(g)$])
  content((-0.68, 0.36), anchor: "east", lab(size: 8pt, fill: c.blue)[箱])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let u = 0.85
  let k = 1.1
  line((-2.6, 0), (2.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.6), (0, 1.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 1.71), anchor: "south", lab(size: 8pt, fill: c.sub)[$g_z$])
  line((-2.5, k), (-u, k), (u, -k), (2.5, -k), stroke: (paint: c.blue, thickness: 1.4pt))
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((u, 0), (u, -k), (0, -k), stroke: dot)
  line((-u, 0), (-u, k), (0, k), stroke: dot)
  content((u, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$h$])
  content((-u, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-h$])
  content((-0.1, -k), anchor: "east", lab(size: 8pt, fill: c.sub)[$-4 pi G rho h$])
  content((0.1, k), anchor: "west", lab(size: 8pt, fill: c.sub)[$4 pi G rho h$])
})

#solution([2], level: "hatten", title: [銀河の円盤をくぐる星], aim: [逆2乗の力の足し合わせを「流束は中の質量で決まる」という1つの関係にまとめ、対称な形の重力を箱1つで求めること。力の式が変わる運動を、区間ごとの時間に分けて足すこと。], fuda: "15-4, 15-7, 6-1", back: [第7節の逆2乗の場の流束、第4節のガウスの定理、第6巻第1節の万有引力の法則])[
  #plan[
    (1) は、1つの質点の $bold(g)$ が逆2乗の場の定数倍であることに注目します。流束は足し合わせができるので、質点ごとに、面の中にあるか外にあるかで数えて足します。

    (2) は、板の対称性から $bold(g)$ の向きと、何で決まるかをしぼり、$z = 0$ について対称な箱に (1) を使います。

    (3) は、板の中では単振動、外では一定の力の運動です。エネルギー保存則で、$z = 0$ と $z = h$ を通るときの速さを求め、区間ごとの時間を足します。
  ]
  #solve[
    #strong[(1)]　はじめに、1つの質点 $m$ だけがあるとします。質点の位置を原点にとると、$bold(g) = -G m hat(bold(r)) \/ r^2$ で、逆2乗の場 $hat(bold(r)) \/ r^2$ の $-G m$ 倍です。逆2乗の場が閉じた面から出ていく流束は、面が原点を囲めば $4 pi$、囲まなければ0です。だから $bold(g)$ の流束は、質点が $S$ の中にあれば $-4 pi G m$、外にあれば0です。質点が $S$ の中のどこにあるかも、$S$ の形も、関係しません。

    質点がいくつもあるとき、$bold(g)$ は1つ1つの質点の分の和で、面積分も和に分けられます。中の質点の分だけを足すと
    $ integral.surf_S (bold(g) dot hat(bold(n))) dif S = -4 pi G M $
    です。外の質点の流束は、入る分と出る分が打ち消し合って0です。広がった質量でも、小さなかけらに分け、かけらの1つ1つを質点とみなして足せば、同じ式になります。面が質量の中を通っていても、面にかかるかけらの質量の合計は、かけらを小さくすると0に近づくので、式は変わりません。

    次に、各点の式に直します。$S$ の中の領域を $V$ とすると、質量は $M = integral_V rho dif V$ です。左辺は、ガウスの定理で発散の体積積分に直せます。右辺を左へ移すと
    $ integral_V (op("div") bold(g) + 4 pi G rho) dif V = 0 $
    です。これは、どんな領域 $V$ でも成り立ちます。もし、ある点でかっこの中が正なら、そのまわりの小さな領域でも正のままで、そこを $V$ に選ぶと積分が0になりません。負でも同じです。だから、かっこの中はどの点でも0です。
    $ op("div") bold(g) = -4 pi G rho $

    #kotae[$integral.surf_S (bold(g) dot hat(bold(n))) dif S = -4 pi G M$。各点では $op("div") bold(g) = -4 pi G rho$。]

    #strong[(2)]　#strong[向きと、何で決まるか。] 板は横に限りなく広がり、どこも一様です。$z$ 軸に平行な軸なら、どれのまわりに回しても同じ形なので、$bold(g)$ に横向きの成分があると、回したときに向きが変わってしまい、合いません。だから $bold(g)$ は $z$ 成分 $g_z$ だけです。横にずらしても同じ形なので、$g_z$ は $z$ だけで決まります。

    さらに、$z = 0$ の平面で上下を入れかえても板は同じ形なので、$z$ と $-z$ で、大きさが同じで向きが逆です。
    $ g_z (-z) = -g_z (z) $

    #strong[箱の流束。] 上下の面が高さ $z$ と $-z$（$z > 0$）にある、底面積 $B$ の箱を考えます（図1の左）。側面では $bold(g)$ が面に平行なので、流束は0です。上の面では、外向きの法線が上向きなので $g_z (z) B$ です。下の面では、法線が下向きなので $-g_z (-z) B = g_z (z) B$ です。合計は $2 g_z (z) B$ です。

    箱の中の質量は、$z <= h$ なら、箱の体積 $2 z B$ がすべて板の中なので $2 rho z B$ です。$z >= h$ なら、板の中にあるのは厚さ $2 h$ の部分だけなので $2 rho h B$ です。(1) の式に入れて $2 B$ で割ると、$z > 0$ の側は次のとおりです。
    $ g_z = -4 pi G rho z quad (0 <= z <= h), quad g_z = -4 pi G rho h quad (z >= h) $
    $z < 0$ の側は、$g_z (-z) = -g_z (z)$ から決まります。板の中では同じ式 $-4 pi G rho z$ で、板の下の外では $+4 pi G rho h$ です（図1の右）。どこでも、$z = 0$ の平面のほうへ引かれます。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [板の断面と、上下対称な箱], [$g_z$ と $z$],
      )
    }, [左：灰色が円盤（板）の断面。箱（青）の上の面と下の面では、どちらも $bold(g)$（橙）が箱の内側を向く。右：$g_z$ は、板の中では $z$ に比例し、外では一定。])

    #strong[星の運動。] 質量 $m$ の星が受ける力は $m g_z$ です。運動方程式を $m$ で割ると、円盤の中では
    $ (dif^2 z) / (dif t^2) = -4 pi G rho z = -omega^2 z, quad omega = sqrt(4 pi G rho) $
    です。加速度が、$z = 0$ からのずれに比例し、いつも $z = 0$ を向くので、単振動です。周期は
    $ T_0 = (2 pi) / omega = sqrt((4 pi^2) / (4 pi G rho)) = sqrt(pi / (G rho)) $
    です。振れ幅にも、円盤の厚さにもよりません。数値を入れると
    $ T_0 = sqrt(3.14 / (6.67 times 10^(-11) times 7.0 times 10^(-21))) = sqrt(6.7 times 10^30) approx 2.6 times 10^15 "s" $
    で、$3.16 times 10^7$ で割ると、およそ $8.2 times 10^7$ 年です。

    #kotae[$abs(z) <= h$ で $g_z = -4 pi G rho z$、$z > h$ で $-4 pi G rho h$、$z < -h$ で $+4 pi G rho h$（$z$ 成分だけ）。\ 円盤の中では角振動数 $sqrt(4 pi G rho)$ の単振動で、$T_0 approx 8.2 times 10^7$ 年。]

    #strong[(3)]　星の運動を、$z = 0$ から $h$ まで（円盤の中）と、$h$ から $z_m$ まで（円盤の外）に分けます。かかる時間を、それぞれ $t_1$、$t_2$ とします。上りと下りは、同じ場所を同じ速さで通るので、同じ時間がかかります。$z < 0$ の側も同じ形なので、$T = 4 (t_1 + t_2)$ です。以下、$4 pi G rho = omega^2$ と書きます。

    #strong[通るときの速さ。] $z = h$、$z = 0$ を通る速さを $v_h$、$v_0$ とします。円盤の外では、加速度は下向きに一定の $omega^2 h$ です。高さ $z_m$ で速さが0なので
    $ v_h^2 = 2 omega^2 h (z_m - h) $
    です。円盤の中では単振動なので、質量 1 kg あたりのエネルギー $v^2 \/ 2 + omega^2 z^2 \/ 2$ が一定です。$z = 0$ と $z = h$ での値を等しいとおき、両辺を2倍すると、次のようになります。
    $ v_0^2 = v_h^2 + omega^2 h^2 = 2 omega^2 h (z_m - h) + omega^2 h^2 = omega^2 h (2 z_m - h) $

    #strong[円盤の中の時間 $t_1$。] 星が $z = 0$ を上向きに通る時刻を $t = 0$ とすると、円盤の中では $z = (v_0 \/ omega) sin omega t$ です。$z = h$ にはじめて届くのが $t_1$ なので
    $ sin omega t_1 = (omega h) / v_0 = h / sqrt(h (2 z_m - h)) = sqrt(h / (2 z_m - h)) $
    です。$z_m > h$ なので右辺は1より小さく、$omega t_1$ は0と $pi \/ 2$ のあいだにあります。

    #strong[円盤の外の時間 $t_2$。] 速さが、$v_h$ から0まで、1秒に $omega^2 h$ ずつ減っていくので
    $ t_2 = v_h / (omega^2 h) = 1 / omega sqrt((2 (z_m - h)) / h) $
    です。2つを足して4倍すると、1往復の時間になります。
    $ T = 4 / omega [arcsin sqrt(h / (2 z_m - h)) + sqrt((2 (z_m - h)) / h)] $

    $T_0 = 2 pi \/ omega$ で割ると、係数は $2 \/ pi$ です。$z_m = 2 h$ では、$h \/ (2 z_m - h) = 1 \/ 3$、$2 (z_m - h) \/ h = 2$ なので
    $ T / T_0 = 2 / pi (arcsin 1 / sqrt(3) + sqrt(2)) = 2 / 3.14 times (0.615 + 1.41) approx 1.29 $
    です。円盤の外では、離れても引く力が強くならないので、単振動より戻るのに時間がかかります。

    #kotae[$T = (4 \/ omega) [arcsin sqrt(h \/ (2 z_m - h)) + sqrt(2 (z_m - h) \/ h)]$、$omega = sqrt(4 pi G rho)$。\ $z_m = 2 h$ では $T_0$ の約 1.29 倍。]
  ]
  #verify(
    unit: [$G rho$ の単位は $("N" dot "m"^2"/kg"^2) times ("kg/m"^3)$ です。N $=$ kg·m/s² を入れると 1/s² になり、$sqrt(pi \/ (G rho))$ は s です。],
    limit: [$z_m -> h$ では $arcsin 1 = pi \/ 2$、2つ目の項は0で、$T -> 2 pi \/ omega = T_0$ に戻ります。$z_m$ が $h$ よりずっと大きいと $T approx (4 \/ omega) sqrt(2 z_m \/ h)$ です。これは、一定の加速度 $omega^2 h$ で高さ $z_m$ から落ちる時間 $sqrt(2 z_m \/ (omega^2 h))$ の4倍で、薄い板の外を動く運動になっています。],
    number: [$z_m = 2 h$ のとき、$omega t_1 = 0.615$、$omega t_2 = 1.41$ です。円盤の外にいる時間が、中にいる時間の2倍をこえています。円盤の外では $z_m$ の近くでゆっくりになるので、もっともらしい割合です。],
    other: [$g_z = -4 pi G rho z$ を $z$ で微分すると $-4 pi G rho$ で、(1) の各点の式と合います。円盤の外では $g_z$ が一定なので発散は0で、質量がないことと合います。],
  )
  #pitfall[
    #slip([箱の上の面だけを数えて、$g_z B = -4 pi G rho dot 2 z B$ とする], [下の面からも、同じだけ入ってきます。重力が2倍になり、周期は $T_0 \/ sqrt(2)$（約 $5.8 times 10^7$ 年）と短くなります。], [下の面を $z = 0$ に置いた箱でも計算してみます。そこでは $g_z = 0$ なので、上の面だけで $g_z B = -4 pi G rho dot z B$ となり、合わないことに気づけます。])
    #slip([円盤の外でも $g_z = -4 pi G rho z$ を使う], [外へ出ると、箱の中の質量はもう増えません。この式では、どこまで上がっても周期が $T_0$ のままになります。], [$z > h$ で発散を計算すると $-4 pi G rho$ で、質量のないところに吸い込みがあることになります。])
    #slip([$sin omega t_1 = omega h \/ v_h$ とする], [$z = (v_0 \/ omega) sin omega t$ の $v_0$ は、$z = 0$ での速さです。$z_m = 2 h$ では $T_0$ の 1.40 倍になってしまいます。], [$z_m$ を $h$ に近づけると $v_h -> 0$ で、右辺が1をこえます。])
  ]
  #further[
    (2) の式を逆に使うと、$rho = pi \/ (G T_0^2)$ です。星が上下する周期がわかれば、光らないものも合わせた、円盤の密度がわかります。同じ考えで電場を求めるのが、第17巻第4節「ガウスの法則」です。質量とちがって電荷には正と負があるので、流束も正と負の両方になります。
  ]
]
