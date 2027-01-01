#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横軸に温度、縦軸に高さ。まわり（一様 290 K、6.5 K/km）と、持ち上げたかたまり（9.8 K/km）
#let fig-lapse = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X(t) = (t - 278) * 0.62
  let sy = 3.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (X(293), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(293) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[温度（K）])
  content((0, 1.15 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ（km）])
  for k in (280, 285, 290) {
    line((X(k), -0.06), (X(k), 0.06), stroke: st)
    content((X(k), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (0.5, 1) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((X(290), 0), (X(290), 1.05 * sy), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line((X(290), 0), (X(290 - 6.5 * 1.05), 1.05 * sy), stroke: (paint: c.green, thickness: 1.3pt, dash: "dash-dotted"))
  line((X(290), 0), (X(290 - 9.77 * 1.05), 1.05 * sy), stroke: (paint: c.red, thickness: 1.5pt))
  content((X(290) + 0.12, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[(2) のまわり])
  content((X(290 - 6.5 * 0.86) + 0.12, 0.88 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[(3) のまわり])
  content((X(290 - 9.77 * 0.52) - 0.3, 0.5 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[かたまり])
})

#solution([1], level: "hyojun", title: [持ち上げた空気は、戻ってくるか], aim: [断熱でふくらむ空気の冷え方を、高さの式に直すこと。まわりとの温度の差から力の向きを読み、小さな振動の周期を見積もること。], fuda: "32-2, 32-4, 3-11", back: [第2節の理想気体の状態方程式、第4節の断熱過程とマイヤーの関係式、第3巻第11節の平衡点のまわりの小さな振動])[
  #plan[
    持ち上げると圧力が下がり、断熱でふくらんで冷えます。まず、小さな高さ $dif z$ についての圧力の変化を、温度の変化に直します。

    次に、かたまりにはたらく力を考えます。重力と浮力の差は、かたまりとまわりの密度の差で決まります。圧力が同じなら、密度の差は温度の差で決まるので、かたまりの温度とまわりの温度のどちらが低いかを調べれば、力の向きがわかります。
  ]
  #solve[
    #strong[(1)]　$T^gamma P^(1 - gamma)$ が一定なので、その対数 $gamma ln T + (1 - gamma) ln P$ も一定です。小さな変化をとると
    $ gamma (dif T) / T + (1 - gamma) (dif P) / P = 0 quad "つまり" quad (dif T) / T = (gamma - 1) / gamma (dif P) / P $
    です。圧力の変化を高さで表します。1 mol の空気の体積は $V = R T \/ P$ なので、密度は $rho = M \/ V = M P \/ (R T)$ です。かたまりとまわりの温度の違いは小さいので、どちらの温度も $T$ と書きました。すると
    $ (dif P) / P = -(rho g) / P dif z = -(M g) / (R T) dif z $
    です。これを1つ目の式に入れると、両辺の $T$ が消えます。
    $ dif T = -(gamma - 1) / gamma (M g) / R dif z $

    係数を $C_P$ で書き直します。1 mol の熱容量のあいだには、マイヤーの関係式 $C_P - C_V = R$ があります。両辺を $C_P$ で割ると、$C_V \/ C_P = 1 \/ gamma$ なので、$1 - 1 \/ gamma = R \/ C_P$ です。左辺は $(gamma - 1) \/ gamma$ と同じなので、次の式になります。
    $ (dif T) / (dif z) = -(M g) / C_P = -(0.029 times 9.8) / 29.1 approx -9.8 times 10^(-3) "K/m" $
    100 m では、その100倍で約 1 K です。
    #kotae[1 m あたり $M g \/ C_P approx 9.8 times 10^(-3)$~K 下がる。100 m ではおよそ 1 K。]

    #strong[(2)]　かたまりの下がり方を $alpha = M g \/ C_P$ と書き、はじめの高さからの高さを $z$ とします。かたまりの温度は $T = T_0 - alpha z$ で、まわりは $T_0$ のままです。$z > 0$ では、かたまりのほうが冷たくなります。

    かたまりの質量を $m$、密度を $rho_"in"$、まわりの密度を $rho$ とします。かたまりの体積は $m \/ rho_"in"$ なので、押しのけた空気の重さ、つまり浮力の大きさは $rho (m \/ rho_"in") g$ です。上向きを正とすると、運動方程式は
    $ m (dif^2 z) / (dif t^2) = rho m / rho_"in" g - m g $
    です。密度 $M P \/ (R T)$ は、圧力が同じなら温度に反比例します。そこで $rho \/ rho_"in"$ は、かたまりの温度を、まわりの温度で割ったものです。両辺を $m$ で割ると
    $ (dif^2 z) / (dif t^2) = g ((T_0 - alpha z) / T_0 - 1) = -(g alpha) / T_0 z $
    です。ずれ $z$ に比例した、はじめの高さへ戻す向きの加速度なので、単振動です。冷えて重くなったかたまりは沈み、行きすぎると今度は押し縮められて、まわりより熱く軽くなり、上へ戻されます。

    角振動数を $omega$ とすると、$omega^2 = g alpha \/ T_0$ です。
    $ omega = sqrt((9.8 times 9.77 times 10^(-3)) / 290) = sqrt(3.30 times 10^(-4)) approx 0.0182 "rad/s" $
    周期は $2 pi \/ omega approx 6.28 \/ 0.0182 approx 3.5 times 10^2$~s で、約6分です。
    #kotae[はじめの高さを中心に、上下に単振動する。周期は約 $3.5 times 10^2$~s、およそ6分。]

    #strong[(3)]　まわりの温度の下がり方を $beta = 6.5 times 10^(-3)$~K/m とします。高さ $z$ でのまわりの温度は $T_0 - beta z$ なので、かたまりとの温度の差は
    $ (T_0 - alpha z) - (T_0 - beta z) = -(alpha - beta) z $
    です。運動方程式の右辺は、$g$ に、温度の差をまわりの温度で割ったものをかけたものでした。割るほうのまわりの温度は、$z$ が小さいので $T_0$ とみなせます。(2) の $alpha$ が $alpha - beta$ に変わり
    $ omega^2 = (g (alpha - beta)) / T_0 = (9.8 times 3.27 times 10^(-3)) / 290 approx 1.10 times 10^(-4) $
    です（単位は 1/s²）。$omega approx 0.0105$~rad/s なので、周期は $6.28 \/ 0.0105 approx 6.0 times 10^2$~s です。まわりも上ほど冷たいので温度の差が小さくなり、戻す力が弱まって、周期がのびました。
    #kotae[約 $6.0 times 10^2$~s、およそ10分。]

    #strong[(4)]　(3) の運動方程式は
    $ (dif^2 z) / (dif t^2) = -(g (alpha - beta)) / T_0 z $
    です。$beta$ が $alpha$ より小さければ、右辺は $z$ と逆の符号で、戻す力になります。$beta$ が $alpha$ をこえると、右辺は $z$ と同じ符号になり、上へずれたかたまりは、さらに上へ押されます。境目は $beta = alpha$、つまり 1 m あたり $9.8 times 10^(-3)$~K で、1 km につき 9.8 K です。

    言葉で言うと、高さとともに、かたまりとまわりのどちらが速く冷えるかで決まります（図1）。かたまりのほうが速く冷えれば、持ち上げた先でまわりより冷たく重いので、沈んで戻ります。まわりのほうが速く冷えていれば、かたまりは、冷えてもまだまわりより暖かく軽いので、戻ってきません。気温 $T_0$ は、周期の長さには影響しますが、戻るかどうかには影響しません。
    #kotae[1 km につき 9.8 K。かたまりがまわりより速く冷えれば戻り、まわりのほうが速く冷えていれば戻らない。]
  ]
  #zu([1], fig-lapse, [高さと温度。持ち上げたかたまり（赤の実線）は、1 km につき 9.8 K ずつ冷える。(2) のまわり（青の破線）でも、(3) のまわり（緑の一点鎖線）でも、かたまりのほうが冷たい。])
  #verify(
    unit: [$M g \/ C_P$ は、kg/mol と m/s² をかけると J/(mol·m)、それを J/(mol·K) で割って K/m です。$g alpha \/ T_0$ は m/s² に 1/m をかけた 1/s² で、$omega^2$ と合います。],
    limit: [$C_P$ をとても大きくすると $alpha -> 0$ です。温めにくく冷えにくい気体は、ふくらんでも温度が変わらず、(2) のまわりと同じ温度のままなので、戻す力もなくなります。],
    number: [空気 1 kg あたりの定圧熱容量は $29.1 \/ 0.029 approx 1.0 times 10^3$~J/(kg·K) です。1 kg の空気を 1 m 持ち上げるのに要る仕事は 9.8 J なので、その分だけ冷えるとすると、約 0.0098 K で (1) と合います。],
    other: [(1) を、第一法則から直接出してみます。1 mol のかたまりでは $C_V dif T = -P dif V$ です。$P V = R T$ の小さな変化 $P dif V + V dif P = R dif T$ を使って $P dif V$ を消すと、$C_P dif T = V dif P$ です。$V dif P = -V rho g dif z = -M g dif z$ なので、同じ式になります。],
  )
  #pitfall[
    #slip([(1) で $C_P$ のかわりに $C_V$ を使う], [「断熱だから、減るのは内部エネルギーだけ」と考え、$C_V dif T = -M g dif z$ としたものです。かたまりはふくらむとき、まわりを押しのける仕事もします。], [1 m あたり $1.4 times 10^(-2)$~K と、1.4倍になります。$T^gamma P^(1 - gamma)$ の式から出した値と合わないので気づけます。])
    #slip([(3) で、まわりの下がり方 $beta$ をそのまま $alpha$ のかわりに入れる], [力を決めるのは、まわりの温度の変化ではなく、かたまりとまわりの差です。], [周期は約7分と出ます。この式だと、(2) のまわりの温度が一様な場合（$beta = 0$）に、ゆれないことになってしまい、合いません。])
  ]
  #further[
    冬の夜明けのように、高いところほど気温が高いときは $beta < 0$ です。1 km につき 10 K ずつ上がっていれば、周期は約4分に縮みます。戻す力が強いので、空気は上下に混ざりにくく、煙突の煙は横にたなびきます。
  ]
]
