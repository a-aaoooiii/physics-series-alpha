#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：プラズマ中の電磁波の分散関係 ω = √(ω_p² + c²k²)（青）と、真空の光 ω = ck（灰の破線）。
// 縦軸 ω/ω_p、横軸 ck/ω_p。ω < ω_p では進む波がない（灰の帯）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 1.1
  rect((0, 0), (3.0 * sx, 1.0 * sy), fill: rgb("#ececec"), stroke: none)
  xy-axes(x0: 0, x1: 3.0, y0: 0, y1: 3.2, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 2, 3), xl: [$c k slash omega_"p"$], yl: [$omega slash omega_"p"$])
  fplot(x => x, 0, 3.0, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(x => calc.sqrt(1 + x * x), 0, 3.0, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  content((3.0 * sx + 0.08, calc.sqrt(10) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[プラズマの中])
  content((3.0 * sx + 0.08, 3.0 * sy - 0.15), anchor: "west", lab(size: 8pt, fill: c.sub)[真空$omega = c k$])
  content((2.0 * sx, 0.5 * sy), lab(size: 8pt, fill: c.ink)[$omega < omega_"p"$では進めない])
})

// 図3.2：電離層と電波。振動数の低い電波（橙）は電離層で反射され、高い電波（青）は通りぬけて人工衛星に届く。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 地面
  line((0, 0), (8.0, 0), stroke: (paint: c.ink, thickness: 1pt))
  content((0.1, -0.12), anchor: "north-west", lab(size: 8pt)[地面])
  // 電離層（帯）
  rect((0, 1.9), (8.0, 2.6), fill: rgb("#e3ecf7"), stroke: none)
  content((0.15, 2.32), anchor: "west", lab(size: 8pt, fill: c.blue)[電離層（いちばん高い$f_"p"$は約 9 MHz）])
  // 低い振動数：反射
  line((0.6, 0), (2.0, 2.0), (3.4, 0), stroke: (paint: c.orange, thickness: 1.1pt))
  line((3.4, 0), (4.8, 2.0), (6.2, 0), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  content((2.0, 0.6), lab(size: 8pt, fill: c.orange)[短波])
  // 高い振動数：通過
  line((6.4, 0), (7.2, 3.3), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((7.25, 3.35), anchor: "west", lab(size: 8pt, fill: c.blue)[人工衛星へ（高い$f$）])
})

#opener(no: 3, title: [プラズマ中の電磁波], subtitle: [プラズマ角振動数より低い電磁波は、プラズマの中を進めない])

#goals(time: [70〜90分],
  [束縛されていない電子の応答から複素誘電率を求め、#strong[プラズマ中の電磁波の分散]の関係$omega^2 = omega_"p"^2 + c^2 k^2$を導ける],
  [位相速度と群速度を求め、プラズマ角振動数より低い電磁波が奥へ進めずに反射され、高い電磁波は通りぬけることを説明できる],
  [電離層での電波の反射を判断し、パルサーの電波の到着の遅れから、途中の電子の数を見積もれる],
)

#prereq[#box[第2節]（プラズマ角振動数）、#box[第23巻第5〜7節]（屈折率、ローレンツ模型と複素誘電率、光の群速度）、#box[第20巻第3節]（ファラデーの法則の微分形）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

短波の電波は、地平線の向こうの遠くまで届きます。上空の電離層で反射されて、地面との間をはねながら進むからです。

一方、FM放送や人工衛星の電波は、電離層を通りぬけます。この違いは、電波の振動数と、#box[第2節]のプラズマ振動数の大小で決まります。

この節では、プラズマの電子が電磁波の電場にどう応答するかを誘電率に入れ、プラズマの中の電磁波の分散関係を求めます。

#box[第23巻]では、物質の中の電子を「ばねにつながれた電子」として扱い、確認問題6.3と到達テスト7で、ばねのない電子が電波をはね返すことを少しだけ見ました。

この節では、ばねがないという違いから分散関係を導き、反射と通りぬけ、パルスの遅れまでを調べます。

#recall(src: [#box[第2節]、#box[第23巻第5〜7節]、#box[第20巻第3節]])[
  - プラズマ角振動数（#box[第2節]）：電子の数の密度が$n_0$のプラズマの電子は、角振動数$omega_"p" = sqrt(n_0 e^2 slash (epsilon_0 m_e))$で集団で振動します。その振動数は、$n_0$を$"m"^(-3)$で測った数値を入れて$f_"p" approx 8.98 sqrt(n_0)$~Hzです。
  - ローレンツ模型と複素誘電率（#box[第23巻第6節]）：ばね（角振動数$omega_0$）と抵抗（係数$gamma$）を受ける電子の運動方程式
    $ dot.double(x) + gamma dot(x) + omega_0^2 x = -e / m E(t) $
    で、場を$ee^(-ii omega t)$に比例させると、数の密度$N$の電子をふくむ物質の複素誘電率は
    $ epsilon_"r" (omega) = 1 + (N e^2 slash (epsilon_0 m)) / (omega_0^2 - omega^2 - ii gamma omega) $
    です。
  - 屈折率と光の群速度（#box[第23巻第5・7節]）：屈折率は$n = sqrt(epsilon_"r")$（$mu_"r" approx 1$）で、物質の中の平面波$ee^(ii (k z - omega t))$の波数は$k = n omega slash c$です。パルスが進む群速度は$v_"g" = c slash n_"g"$、群屈折率は$n_"g" = n + omega thin upright(d) n slash upright(d) omega$です。
  - ファラデーの法則の微分形（#box[第20巻第3節]）：$nabla times bold(E) = -partial bold(B) slash partial t$。
]

#part[ばねのない電子と、電磁波の分散関係]

#step(1, [プラズマの電子の誘電率])[
  プラズマの電子は原子に束縛されていないので、引きもどすばねがなく、$omega_0 = 0$です。電子が電磁波の1~周期のあいだにほとんど衝突しないなら、抵抗も無視でき、$gamma = 0$です。

  電子の数の密度を$n_0$とし、イオンは重いので動かないとすると、#box[第23巻]の式は
  $ epsilon_"r" (omega) = 1 + (n_0 e^2 slash (epsilon_0 m_e)) / (-omega^2) = 1 - omega_"p"^2 / omega^2 $
  になります。ばねのない電子は、電場$E ee^(-ii omega t)$を受けて$x = (e slash (m_e omega^2)) E ee^(-ii omega t)$だけずれます。ばねがないので、ずれは力より半周期おくれ、力（電場と逆向き）とは反対の向き、つまり電場と同じ向きになります。

  電子の電荷は負なので、分極$P = -n_0 e x$は電場と逆向きで、$epsilon_"r"$は1より小さくなります。
]

#step(2, [分散関係])[
  プラズマの中の平面波の波数は$k = n omega slash c = sqrt(epsilon_"r") omega slash c$なので、2#sym.wj;乗して
  $ c^2 k^2 = epsilon_"r" omega^2 = omega^2 - omega_"p"^2 $
  です。$omega$について書くと、次の分散関係になります（図3.1）。
]

#definition(title: [定義　プラズマ中の電磁波の分散])[
  磁場も衝突もないプラズマの中を進む電磁波の、角振動数$omega$と波数$k$の関係
  $ omega^2 = omega_"p"^2 + c^2 k^2 $
  を、#strong[プラズマ中の電磁波の分散]の関係と呼びます。$omega < omega_"p"$の電磁波は、プラズマの中を進む波になれません。
]

#zu("3.1", fig31, [プラズマ中の電磁波の分散関係（青）。$k$が大きいと真空の光（破線）に近づき、$k -> 0$で$omega -> omega_"p"$になる。灰の帯$omega < omega_"p"$には、進む波がない。])

#readeq[
  - #strong[意味]：電磁波の振動に、電子の集団の振動（#box[第2節]）の「かたさ」が加わった形です。$k = 0$では、空間の全体で電子がいっせいに振動する、#box[第2節]のプラズマ振動になります。
  - #strong[符号]：$omega^2 - omega_"p"^2$が負なら$k^2 < 0$で、$k$は虚数です（ステップ4）。
  - #strong[単位]：$omega_"p"^2$と$c^2 k^2$は、どちらも$"s"^(-2)$です。
  - #strong[確かめ]：$omega >> omega_"p"$では$omega approx c k$で、電子がついていけない速い振動では真空と同じです。$n_0 -> 0$でも真空に戻ります。
]

#pagebreak(weak:true)
#step(3, [位相速度と群速度])[
  位相速度は
  $ v_"p" = omega / k = c / sqrt(1 - omega_"p"^2 slash omega^2) > c $
  です。群速度は、分散関係を$k$で微分して、$2 omega thin dif omega = 2 c^2 k thin dif k$から
  $ v_"g" = (dif omega) / (dif k) = (c^2 k) / omega = c sqrt(1 - omega_"p"^2 / omega^2) < c $
  です。2~つをかけると$v_"p" v_"g" = c^2$です。位相速度は光速をこえますが、山が進む速さは信号を運ばないので、相対論とは食いちがいません。

  信号やエネルギーを運ぶのは群速度で、光速より小さくなります（#box[第23巻]の$n_"g" = n + omega thin upright(d) n slash upright(d) omega$を計算しても、$n = sqrt(1 - omega_"p"^2 slash omega^2)$から$n_"g" = 1 slash n$となり、同じ$v_"g" = c n$が出ます）。
]

#part[反射と、通りぬけ]

#step(4, [プラズマ角振動数より低い電磁波])[
  $omega < omega_"p"$では、$k^2 = (omega^2 - omega_"p"^2) slash c^2 < 0$なので、$k = ii slash delta$と書けます。ここで
  $ delta = c / sqrt(omega_"p"^2 - omega^2) $
  です。$k = -ii slash delta$は奥ほど場が大きくなるので除きます。場は$ee^(ii k z) = ee^(-z slash delta)$のように、プラズマに入ると距離$delta$ほどで弱まり、奥へ進む波になりません。

  エネルギーが奥へ運ばれないことも確かめます。$x$の向きの電場$E_x = E ee^(-z slash delta) ee^(-ii omega t)$に、ファラデーの法則$partial E_x slash partial z = -partial B_y slash partial t$を使うと、#h(1.2pt)$-(1 slash delta) E_x = ii omega B_y$から
  $ B_y = ii / (omega delta) E_x $
  です。$B_y$は$E_x$と位相が$90 degree$ずれているので、実部どうしをかけたポインティングベクトル（#box[第21巻第4節]）$E_x B_y slash mu_0$の1~周期の平均は0です（$cos omega t$と$sin omega t$の積の平均は0）。

  プラズマが十分厚く、中で損失がなければ、入ってきた電磁波のエネルギーは奥へ進めず、すべて反射されます。
]

#stuck[
  - Q：$omega < omega_"p"$の電磁波を当てると、電子は振動しないのですか。
  - A：振動します。電子は電場について動き、その動きがつくる電流の場が、入ってきた電場を打ち消すように重なります。電子の応答が十分速い（$omega < omega_"p"$）ので、打ち消しが表面の厚さ$delta$の層で完成し、奥には場が届きません。金属が光を反射するのと同じしくみです。
]

#step(5, [電離層で反射する電波])[
  角振動数$omega$の電波が反射される電子の数の密度は、$omega_"p" = omega$から
  $ n_"c" = (epsilon_0 m_e omega^2) / e^2 approx 1.24 times 10^(-2) (f slash "Hz")^2 space "m"^(-3) $
  です。10~MHzの電波では$n_"c" approx 1.2 times 10^12 space "m"^(-3)$、100~MHzでは$1.2 times 10^14 space "m"^(-3)$です。電離層の電子の数の密度は、いちばん大きいところで$10^12 space "m"^(-3)$ほど（プラズマ振動数で約9~MHz）なので、それより低い振動数の電波をまっすぐ上に向けると反射され、FM放送（80~MHzほど）や人工衛星の電波（GHz）は通りぬけます（図3.2）。
]

#zu("3.2", fig32, [電離層と電波。電離層のプラズマ振動数より低い電波は反射され、地面との間をはねて遠くへ届く。高い振動数の電波は通りぬける。])

#part[パルサーの電波の遅れ]

#step(6, [振動数によって届く時刻がずれる])[
  パルサーは、規則正しいパルスの電波を出す星です。パルスは群速度で進むので、星と地球の間の薄いプラズマ（星間ガス）の中では、振動数の低い電波ほど遅れて届きます。

  星間ガスの電子の数の密度$n_e$は場所によって変わりますが、電波の振動数$f$は$f_"p"$よりずっと高い（星間ガスでは$f_"p"$はkHzほど）ので、$x = omega_"p"^2 slash omega^2 << 1$として$1 slash sqrt(1 - x) approx 1 + x slash 2$を使って
  $ 1 / v_"g" = 1 / (c sqrt(1 - omega_"p"^2 slash omega^2)) approx 1 / c (1 + omega_"p"^2 / (2 omega^2)) $
  です。道のりに沿って積分すると、届くまでの時間は
  $ t = integral (dif l) / v_"g" approx L / c + 1 / (2 c omega^2) integral omega_"p"^2 dif l = L / c + e^2 / (8 pi^2 epsilon_0 m_e c f^2) integral n_e dif l $
  です（$L$は道のりの長さ。$omega = 2 pi f$、$omega_"p"^2 = n_e e^2 slash (epsilon_0 m_e)$を入れました）。遅れは$1 slash f^2$に比例し、係数は$e^2 slash (8 pi^2 epsilon_0 m_e c) approx 1.34 times 10^(-7)$~s·Hz²·m²です。
]

#example("read-3",split:false,title: [パルサーの2~つの振動数の到着の差])[
  パルサーまでの道のりに沿って電子の数の密度を積分した値が
  $ integral n_e dif l = 1.5 times 10^24 space "m"^(-2) $
  のパルサーを、400~MHzと800~MHzで観測します。遅れは
  $ 400 "MHz" colon (1.34 times 10^(-7) times 1.5 times 10^24) / (4.0 times 10^8)^2 "s" med approx 1.256 "s", quad 800 "MHz" colon approx 0.314 "s" $
  なので、400~MHzのパルスは約0.94~s遅れて届きます。逆に、到着の差を測ると、途中の電子の数がわかります。

  星間ガスの平均の電子の数の密度を$3 times 10^4 space "m"^(-3)$ほどとすると、距離は$1.5 times 10^24 slash (3 times 10^4)$~m $= 5 times 10^19$~m（約5000光年）と見積もれます。
]

#misread[
  「位相速度が光速をこえるので、プラズマの中では光より速く信号を送れる」というのは誤りです。正弦波の山の位置は、はじめも終わりもない波の模様で、情報を運びません。

  パルスや信号は群速度$v_"g" = c sqrt(1 - omega_"p"^2 slash omega^2)$で進み、いつも光速より遅れます。パルサーの観測は、まさにこの遅れを測っています。
]

#summary[プラズマの誘電率は$1 - omega_"p"^2 slash omega^2$で、電磁波は$omega^2 = omega_"p"^2 + c^2 k^2$に従います。\ $omega < omega_"p"$の電磁波は奥へ進めずに反射され、高い電磁波は群速度$v_"g" < c$で進みます。]

#exercise("E3-0", [電波の山と包みの速さ],kind:[例題])[
磁場も衝突もない一様な冷たいプラズマの中で、振動数の幅が狭い電波の包みが240~mを1.0~μsで進みました。

中心の振動数での位相速度は光速の何倍ですか。光速は$3.0 times 10^8$~#box[m/s]です。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  プラズマの誘電率と、電磁波の速さを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　イオンも電場を受けて動くとして、誘電率と分散関係を求めなさい。イオンの電荷は$+e$、質量は$m_p$、数密度は$n_0$です。分極のうち、イオンによる分は電子による分の何倍ですか。],
    [(2)　振動数がプラズマ振動数の2~倍の電磁波の、位相速度と群速度は、それぞれ光速の何倍ですか。],
  )
]

#exercise("s3.2", [3.2])[
  電子の数の密度が$1.0 times 10^18 space "m"^(-3)$の実験室のプラズマに、振動数2.45~GHzのマイクロ波を当てます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　このプラズマのプラズマ振動数を求め、マイクロ波がプラズマの中を進めるか答えなさい。],
    [(2)　マイクロ波の場が、プラズマに入ってから弱まる距離$delta$を求めなさい。],
    [(3)　マイクロ波を通すには、電子の数の密度をいくらより小さくすればよいですか。],
  )
]

#exercise("s3.3", [3.3])[
  あるパルサーのパルスは、600~MHzでは1200~MHzより0.50~s遅れて届きました。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　道のりに沿った電子の数$integral n_e dif l$を求めなさい。],
    [(2)　星間ガスの平均の電子の数の密度を$3.0 times 10^4 space "m"^(-3)$として、パルサーまでの距離を求めなさい。],
  )
]

#deepdive[
  プラズマに磁場がかかっていると、電子は磁力線のまわりを回るので、電磁波の偏光の向きによって誘電率が変わります。

  円偏光の向きで速さが変わり、直線偏光の向きが進むにつれて回る現象（ファラデー回転）は、パルサーの電波で、星間空間の磁場を測るのに使われます。

  このシリーズでは、磁場のある場合の電磁波は扱いません。荷電粒子が磁場の中でどう動くかは、次の#box[第4節]で調べます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ばねのない電子の複素誘電率から、プラズマ中の電磁波の分散関係を導ける], [ステップ1・2、定義（プラズマ中の電磁波の分散）、図3.1、式を読む、確認問題3.1]),
  ([位相速度と群速度を求め、プラズマ角振動数より低い電磁波が反射されることを説明できる], [ステップ3・4、手が止まりやすいところ、よくある誤解、確認問題3.1・3.2]),
  ([電離層での電波の反射を判断し、パルサーの電波の遅れから途中の電子の数を見積もれる], [ステップ5・6、図3.2、#study-ref("read-3")[解説例「パルサーの2~つの振動数の到着の差」]、確認問題3.2・3.3]),
)

#nextsec([第4節　荷電粒子のドリフト])[
  ここまでは、電子の集団が電場にどう応答するかを見てきました。プラズマには、しばしば磁場がかかっています。

  次の節では、1~つの荷電粒子が電場と磁場の中で、磁力線のまわりを回りながら、ゆっくりと横に流れていく運動を調べます。
]
]
